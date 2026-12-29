CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6049-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6049 demo
grafico:
	./bin/ara6049 grafico assets/grafico.svg
serve:
	./bin/ara6049 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6049 demo
	./bin/ara6049 grafico /tmp/ara6049-grafico.svg
	diff assets/grafico.svg /tmp/ara6049-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6049-bin
clean:
	rm -f bin/ara6049-bin
