CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4160-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4160 demo
grafico:
	./bin/ara4160 grafico assets/grafico.svg
serve:
	./bin/ara4160 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4160 demo
	./bin/ara4160 grafico /tmp/ara4160-grafico.svg
	diff assets/grafico.svg /tmp/ara4160-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4160-bin
clean:
	rm -f bin/ara4160-bin
