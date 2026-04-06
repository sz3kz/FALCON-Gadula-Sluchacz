# can I declare my workspace ID here?
PACKAGE = py_gadugadu
VENV = .venv
VENV_SETUP_SCRIPT = $(VENV)/bin/activate
ROS_ENVIRONMENT_SETUP_SCRIPT = /opt/ros/kilted/setup.sh
PACKAGE_ENVIRONMENT_SETUP_SCRIPT = ./install/setup.sh

.PHONY: setup build run-gadula run-sluchacz

setup:
	python3 --version
	python3 -m venv $(VENV)

build:
	. $(ROS_ENVIRONMENT_SETUP_SCRIPT); \
	. $(VENV_SETUP_SCRIPT); \
	rosdep install -i --from-path src --rosdistro kilted -y;\
	colcon build --packages-select $(PACKAGE)

run-gadula:
	. $(ROS_ENVIRONMENT_SETUP_SCRIPT); \
	. $(VENV_SETUP_SCRIPT); \
	. $(PACKAGE_ENVIRONMENT_SETUP_SCRIPT); \
	ros2 run $(PACKAGE) gadula

run-sluchacz:
	. $(ROS_ENVIRONMENT_SETUP_SCRIPT); \
	. $(VENV_SETUP_SCRIPT); \
	. $(PACKAGE_ENVIRONMENT_SETUP_SCRIPT); \
	ros2 run $(PACKAGE) sluchacz 
