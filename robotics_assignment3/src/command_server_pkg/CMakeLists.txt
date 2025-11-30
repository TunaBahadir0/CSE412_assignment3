cmake_minimum_required(VERSION 3.8)
project(command_server_pkg)

if(NOT CMAKE_CXX_STANDARD)
  set(CMAKE_CXX_STANDARD 14)
endif()

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "srv/ComputeCommand.srv"
)

ament_export_dependencies(rosidl_default_runtime)
ament_package()

install(PROGRAMS
  command_server_pkg/command_server.py
  DESTINATION lib/${PROJECT_NAME}
  RENAME command_server
)
