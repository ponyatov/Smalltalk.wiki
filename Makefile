pull:
	git pull -v
push:
	git push -v
sync:
	$(MAKE) pull && $(MAKE) push
