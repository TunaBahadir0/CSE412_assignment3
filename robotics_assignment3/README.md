# ROS 2 Mini Project with Docker (Assignment 3)

This project implements a ROS 2 Humble application with three nodes running inside a Docker container.

## Project Structure
- **sensor_publisher_pkg**: Publishes synthetic sensor data.
- **data_processor_pkg**: Processes sensor data.
- **command_server_pkg**: Provides a custom service for threshold checking.

## How to Run
1. Build the Docker image:
   ```bash
   docker build -t myrosapp .
   ```

2. Run the container:
   ```bash
   docker run --rm -it myrosapp
   ```

## Verification
Inside the container, you can verify the nodes:
```bash
ros2 topic list
ros2 topic echo /processed_value
ros2 service call /compute_command command_server_pkg/srv/ComputeCommand "input: 12.5"
