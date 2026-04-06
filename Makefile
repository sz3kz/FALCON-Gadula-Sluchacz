VENV = .venv

.PHONY: setup


setup:
	@python3 --version
	@echo "Creating Virtual Environment..."
	@python3 -m venv .venv
	@echo "Python Virtual Environment Setup: Complete."
	@echo "Execute: \`source $(VENV)/bin/activate \` to enter environment"
	@echo "Execute: \`source /opt/ros/kilted/setup.bash \` to enter environment"
