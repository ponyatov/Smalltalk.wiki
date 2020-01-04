IMG  = graph.png object.png gcc.png

pull:
	git pull -v
push: dots
	git push -v
sync:
	$(MAKE) pull && $(MAKE) push

dots: $(IMG)
%.png: %.dot
	dot -Tpng -o $@ $<
