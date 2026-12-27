CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5164-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5164 demo
grafico:
	./bin/ara5164 grafico assets/grafico.svg
serve:
	./bin/ara5164 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5164 demo
	./bin/ara5164 grafico /tmp/ara5164-grafico.svg
	diff assets/grafico.svg /tmp/ara5164-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5164-bin
clean:
	rm -f bin/ara5164-bin
