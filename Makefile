VENV = .venv

.PHONY: setup  run-gadula run-sluchacz


setup:
	@python3 --version
	@echo "Creating Virtual Environment..."
	@python3 -m venv .venv
	@echo "Python Virtual Environment Setup: Complete."

run-gadula:
	. /opt/ros/kilted/setup.sh; \
	. $(VENV)/bin/activate; \
	. ./install/setup.sh; \
	ros2 run py_gadugadu gadula

run-sluchacz:
	. /opt/ros/kilted/setup.sh; \
	. $(VENV)/bin/activate; \
	. ./install/setup.sh; \
	ros2 run py_gadugadu listener
