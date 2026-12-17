LEAN ?= lean
PYTHON ?= python3

.PHONY: lean test verify clean
lean:
	@for f in $$(find . -name '*.lean' | sort); do echo "== $$f"; $(LEAN) "$$f" || exit 1; done
test:
	$(PYTHON) tools/test_tools.py
verify: lean test
clean:
	rm -rf dist __pycache__ tools/__pycache__
