FROM --platform=linux/amd64 ubuntu:22.04

# Install git and other dependencies
RUN apt-get update && \
    apt-get install -y \
    git \
    xorriso \
    curl \
    gpg \
    grub-pc-bin \
    grub-efi-amd64-bin \
    mtools \
    && rm -rf /var/lib/apt/lists/*

# Copy the local ubuntu-autoinstall-generator directory
COPY ubuntu-autoinstall-generator /opt/ubuntu-autoinstall-generator

# Make the script executable
RUN chmod +x /opt/ubuntu-autoinstall-generator/ubuntu-autoinstall-generator.sh

# Create GPG directory with proper permissions
RUN mkdir -p /root/.gnupg && chmod 700 /root/.gnupg

# Set working directory
WORKDIR /opt/ubuntu-autoinstall-generator

# Set entrypoint to the ubuntu-autoinstall-generator script
ENTRYPOINT ["/opt/ubuntu-autoinstall-generator/ubuntu-autoinstall-generator.sh"]
