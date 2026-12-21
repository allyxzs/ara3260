CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3260-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3260 demo
grafico:
	./bin/ara3260 grafico assets/grafico.svg
serve:
	./bin/ara3260 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3260 demo
	./bin/ara3260 grafico /tmp/ara3260-grafico.svg
	diff assets/grafico.svg /tmp/ara3260-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3260-bin
clean:
	rm -f bin/ara3260-bin
