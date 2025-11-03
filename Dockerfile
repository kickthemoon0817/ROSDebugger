# === ROS1: noetic ===
FROM ros:noetic AS ros-noetic

ARG DEBIAN_FRONTEND=noninteractive

# Use bash as the default shell
SHELL ["/bin/bash", "-c"]

# Install GUI tools with apt cache support
RUN --mount=type=cache,target=/var/cache/apt \
    --mount=type=cache,target=/var/lib/apt \
    apt-get update && apt-get install -y \
        ros-noetic-rqt \
        ros-noetic-rqt-common-plugins \
        ros-noetic-rviz && \
    rm -rf /var/lib/apt/lists/*

# Auto-source ROS setup in every shell
RUN echo "source /opt/ros/noetic/setup.bash" >> /root/.bashrc

# Default command
CMD ["bash"]


# === ROS2: humble ===
FROM ros:humble AS ros-humble

ARG DEBIAN_FRONTEND=noninteractive

# Use bash as the default shell
SHELL ["/bin/bash", "-c"]

# Install GUI tools with apt cache support
RUN --mount=type=cache,target=/var/cache/apt \
    --mount=type=cache,target=/var/lib/apt \
    apt-get update && apt-get install -y \
        ros-humble-rqt \
        ros-humble-rqt-common-plugins \
        ros-humble-rviz2 && \
    rm -rf /var/lib/apt/lists/*

# Auto-source ROS setup in every shell
RUN echo "source /opt/ros/humble/setup.bash" >> /root/.bashrc

# Default command
CMD ["bash"]
