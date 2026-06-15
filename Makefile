.PHONY: install clean

install:
	@bash bootstrap.sh

doctor:
	@cypher doctor 2>/dev/null || hermes doctor

clean:
	@echo "Remove: rm -rf ~/.hermes/profiles/cypher"
	@echo "Remove: rm -f ~/.hermes/skins/cypher.yaml"
