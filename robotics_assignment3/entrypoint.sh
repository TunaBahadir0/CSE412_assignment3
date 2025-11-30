#!/bin/bash
set -e

source /opt/ros/humble/setup.bash
source /ws/install/setup.bash

echo "Starting ROS 2 Launch..."
ros2 launch /ws/launch/my_project.launch.py
