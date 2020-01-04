IMG  = object.png

pull:
	git pull -v
push: $(IMG)
	git push -v
sync:
	$(MAKE) pull && $(MAKE) push

%.png: %.dot
	dot -Tpng -o $@ $<
