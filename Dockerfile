FROM ubuntu:22.04

# 1. Install dependencies
# 'gdb' and 'gdbserver' are added as backups.
# 'libstdc++6' and 'libgcc1' are often required by the debug server.
# 'openssh-server' is useful if you need a raw shell later.
RUN apt-get update && apt-get install -y \
    libstdc++6 \
    libgcc1 \
    libc6 \
    gdb \
    gdbserver \
    wget \
    curl \
    nano \
    && rm -rf /var/lib/apt/lists/*

# 2. Setup work directory
WORKDIR /debugger

# 3. Copy the IDA Server binary from your repo to the container
# CHANGED: Using 'linux_server' instead of 'linux_server64'
COPY linux_server .

# 4. Make it executable
RUN chmod +x linux_server

# 5. Create a folder for your target binaries
WORKDIR /app

# 6. Expose the standard IDA port
EXPOSE 23946

# 7. Start the server
# -P sets the password. Change 'coolify_rocks' to your desired password.
CMD ["/debugger/linux_server", "-Pcoolify_rocks"]
