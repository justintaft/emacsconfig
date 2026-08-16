FROM node:20-slim

# Install Node.js and npm from the Alpine repositories
RUN apt-get update && \
    apt-get install -y --no-install-recommends python3 && \
    rm -rf /var/lib/apt/lists/*


# Install both language servers and the TypeScript compiler globally
RUN npm install -g pyright typescript typescript-language-server

# Set up a working directory for your code
WORKDIR /workspace

# Default to a shell
CMD ["sh"]
