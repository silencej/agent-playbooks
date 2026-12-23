import { createCipheriv, createDecipheriv, randomBytes, scryptSync } from 'node:crypto';
import { chmodSync, existsSync, mkdirSync, readFileSync, renameSync, writeFileSync } from 'node:fs';
import { homedir } from 'node:os';
import { join, resolve } from 'node:path';
import readline from 'node:readline/promises';
import { stdin, stdout } from 'node:process';

const CONFIG_DIR = resolve(process.env.ODOO_CONFIG_DIR || join(homedir(), '.config', 'odoo'));
const CONFIG_FILE = join(CONFIG_DIR, 'api-credentials.enc');
const command = process.argv[2] ?? 'help';

function ask(label) {
  const rl = readline.createInterface({ input: stdin, output: stdout });
  return rl.question(label).finally(() => rl.close());
}

function askSecret(label) {
  stdout.write(label);
  stdin.setRawMode(true);
  stdin.resume();

  return new Promise((resolve, reject) => {
    let value = '';
    const finish = (error) => {
      stdin.off('data', onData);
      stdin.setRawMode(false);
      stdin.pause();
      stdout.write('\n');
      if (error) reject(error);
      else resolve(value);
    };
    const onData = (chunk) => {
      for (const char of chunk.toString('utf8')) {
        if (char === '\u0003') return finish(new Error('Cancelled.'));
        if (char === '\r' || char === '\n') return finish();
        if (char === '\u007f' || char === '\b') value = Array.from(value).slice(0, -1).join('');
        else if (char >= ' ') value += char;
      }
    };
    stdin.on('data', onData);
  });
}

function encrypt(config, passphrase) {
  const salt = randomBytes(16);
  const iv = randomBytes(12);
  const key = scryptSync(passphrase, salt, 32, { N: 1 << 15, r: 8, p: 1, maxmem: 64 * 1024 * 1024 });
  const cipher = createCipheriv('aes-256-gcm', key, iv);
  const ciphertext = Buffer.concat([cipher.update(JSON.stringify(config), 'utf8'), cipher.final()]);
  return JSON.stringify({ version: 1, salt: salt.toString('base64'), iv: iv.toString('base64'), tag: cipher.getAuthTag().toString('base64'), ciphertext: ciphertext.toString('base64') });
}

function decrypt(passphrase) {
  const envelope = JSON.parse(readFileSync(CONFIG_FILE, 'utf8'));
  if (envelope.version !== 1) throw new Error('Unsupported Odoo credential format.');
  const salt = Buffer.from(envelope.salt, 'base64');
  const iv = Buffer.from(envelope.iv, 'base64');
  const key = scryptSync(passphrase, salt, 32, { N: 1 << 15, r: 8, p: 1, maxmem: 64 * 1024 * 1024 });
  const decipher = createDecipheriv('aes-256-gcm', key, iv);
  decipher.setAuthTag(Buffer.from(envelope.tag, 'base64'));
  return JSON.parse(Buffer.concat([decipher.update(Buffer.from(envelope.ciphertext, 'base64')), decipher.final()]).toString('utf8'));
}

async function save() {
  const rawUrl = (await ask('Odoo HTTPS URL (for example https://slazie.com): ')).trim();
  const url = new URL(rawUrl);
  if (url.protocol !== 'https:') throw new Error('The Odoo URL must use HTTPS.');
  url.pathname = url.pathname.replace(/\/$/, '');
  url.search = '';
  url.hash = '';
  const database = (await ask('Odoo database name (leave empty unless Odoo requires it): ')).trim();
  const apiKey = (await askSecret('Odoo API key (hidden): ')).trim();
  if (!apiKey) throw new Error('An API key is required.');
  const passphrase = await askSecret('Choose a local encryption passphrase (hidden): ');
  if (!passphrase) throw new Error('An encryption passphrase is required.');
  const confirmation = await askSecret('Confirm encryption passphrase (hidden): ');
  if (passphrase !== confirmation) throw new Error('Encryption passphrases did not match.');

  mkdirSync(CONFIG_DIR, { recursive: true, mode: 0o700 });
  chmodSync(CONFIG_DIR, 0o700);
  const temporaryFile = `${CONFIG_FILE}.${process.pid}.tmp`;
  writeFileSync(temporaryFile, encrypt({ url: url.toString().replace(/\/$/, ''), database, apiKey }, passphrase), { mode: 0o600 });
  chmodSync(temporaryFile, 0o600);
  renameSync(temporaryFile, CONFIG_FILE);
  console.log(`Encrypted Odoo connection saved outside the repository at ${CONFIG_FILE}.`);
}

async function check() {
  if (!existsSync(CONFIG_FILE)) throw new Error('No saved Odoo credentials. Run `make save-api` or `make odoo-save-api` first.');
  const passphrase = await askSecret('Odoo credential-store passphrase (hidden): ');
  let config;
  try { config = decrypt(passphrase); }
  catch { throw new Error('Could not decrypt the saved Odoo credentials. Check the passphrase.'); }

  const versionResponse = await fetch(`${config.url}/web/version`, {
    signal: AbortSignal.timeout(20_000),
  });
  if (!versionResponse.ok) {
    await versionResponse.body?.cancel();
    throw new Error(`Could not discover the Odoo endpoint: HTTP ${versionResponse.status} from ${new URL(versionResponse.url).origin}/web/version.`);
  }
  const serverInfo = await versionResponse.json();
  const apiBase = new URL(versionResponse.url).origin;
  if (serverInfo.version && !String(serverInfo.version).startsWith('19.0')) {
    throw new Error(`The configured server reports Odoo ${serverInfo.version}; this check expects Odoo 19 JSON-2.`);
  }

  const headers = {
    Authorization: `bearer ${config.apiKey}`,
    'Content-Type': 'application/json',
    'User-Agent': 'Slazie Tungee CRM integration setup',
  };
  if (config.database) headers['X-Odoo-Database'] = config.database;
  const response = await fetch(`${apiBase}/json/2/res.users/context_get`, {
    method: 'POST',
    headers,
    body: '{}',
    signal: AbortSignal.timeout(20_000),
  });
  if (!response.ok) {
    await response.body?.cancel();
    throw new Error(`Odoo JSON-2 check failed with HTTP ${response.status}. Check the URL, API key, Odoo 19 JSON-2 access, and the user's permissions.`);
  }
  await response.body?.cancel();
  console.log(`Odoo JSON-2 authentication succeeded for ${apiBase} (Odoo ${serverInfo.version || '19'}).`);
}

async function rekey() {
  if (!existsSync(CONFIG_FILE)) throw new Error('No saved Odoo credentials to re-encrypt.');
  const currentPassphrase = await askSecret('Current Odoo credential-store passphrase (hidden): ');
  let config;
  try { config = decrypt(currentPassphrase); }
  catch { throw new Error('Could not decrypt the saved Odoo credentials. Check the current passphrase.'); }
  const newPassphrase = await askSecret('New local encryption passphrase (hidden): ');
  if (!newPassphrase) throw new Error('A new encryption passphrase is required.');
  const confirmation = await askSecret('Confirm new encryption passphrase (hidden): ');
  if (newPassphrase !== confirmation) throw new Error('New encryption passphrases did not match.');

  const temporaryFile = `${CONFIG_FILE}.${process.pid}.tmp`;
  writeFileSync(temporaryFile, encrypt(config, newPassphrase), { mode: 0o600 });
  chmodSync(temporaryFile, 0o600);
  renameSync(temporaryFile, CONFIG_FILE);
  console.log('Odoo credentials were re-encrypted with the new local passphrase.');
}

if (!stdin.isTTY) throw new Error('Run this command in an interactive terminal so secrets can be entered without echo.');
if (command === 'save') await save();
else if (command === 'check') await check();
else if (command === 'rekey') await rekey();
else throw new Error('Usage: node odoo-config.mjs [save|check|rekey]');
