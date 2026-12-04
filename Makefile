.PHONY: install update install-skills

install: install-skills
	bash install.sh

install-skills:
	bash install-skills.sh

update:
	git pull --ff-only
	$(MAKE) install
