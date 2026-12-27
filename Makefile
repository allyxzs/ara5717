CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5717-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5717 demo
grafico:
	./bin/ara5717 grafico assets/grafico.svg
serve:
	./bin/ara5717 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5717 demo
	./bin/ara5717 grafico /tmp/ara5717-grafico.svg
	diff assets/grafico.svg /tmp/ara5717-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5717-bin
clean:
	rm -f bin/ara5717-bin
