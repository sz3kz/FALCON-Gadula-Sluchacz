VENV = .venv

.PHONY: setup build run-gadula run-sluchacz


setup:
	@python3 --version
	@echo "Creating Virtual Environment..."
	@python3 -m venv .venv
	@echo "Python Virtual Environment Setup: Complete."

build:
	. /opt/ros/kilted/setup.sh; \
	. $(VENV)/bin/activate; \
	rosdep install -i --from-path src --rosdistro kilted -y;\
	colcon build --packages-select py_gadugadu

run-gadula:
	. /opt/ros/kilted/setup.sh; \
	. $(VENV)/bin/activate; \
	. ./install/setup.sh; \
	ros2 run py_gadugadu gadula

run-sluchacz:
	. /opt/ros/kilted/setup.sh; \
	. $(VENV)/bin/activate; \
	. ./install/setup.sh; \
	ros2 run py_gadugadu sluchacz 
