CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4783-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4783 demo
grafico:
	./bin/ara4783 grafico assets/grafico.svg
serve:
	./bin/ara4783 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4783 demo
	./bin/ara4783 grafico /tmp/ara4783-grafico.svg
	diff assets/grafico.svg /tmp/ara4783-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4783-bin
clean:
	rm -f bin/ara4783-bin
