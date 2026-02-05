FROM ubuntu:22.04

# 1. Install dependencies
# Added 'file', 'net-tools' for debugging.
# Added 'libglib2.0-0', 'libssl-dev' which modern IDA servers often need.
RUN apt-get update && apt-get install -y \
    libstdc++6 \
    libgcc1 \
    libc6 \
    libglib2.0-0 \
    openssl \
    gdb \
    gdbserver \
    wget \
    curl \
    nano \
    file \
    net-tools \
    && rm -rf /var/lib/apt/lists/*

# 2. Setup work directory
WORKDIR /debugger

# 3. Copy the IDA Server binary
COPY linux_server .

# 4. Make it executable
RUN chmod +x linux_server

# 5. Create a folder for your target binaries
WORKDIR /app

# 6. Expose the standard IDA port
EXPOSE 23946

# 7. Start the server
# Using unbuffered output to ensure logs show up in Coolify immediately
ENV PYTHONUNBUFFERED=1
CMD ["/debugger/linux_server", "-PJ4rvisT0longplzbenerin"]
