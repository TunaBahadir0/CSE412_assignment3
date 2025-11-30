FROM ros:humble-ros-base

WORKDIR /ws

COPY src/ /ws/src/
COPY launch/ /ws/launch/
COPY entrypoint.sh /entrypoint.sh
COPY SSF_HASH.txt /ws/SSF_HASH.txt

RUN . /opt/ros/humble/setup.sh && colcon build

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
