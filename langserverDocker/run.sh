docker build -t debian-lsp .
docker run --rm -i \
  -v $(pwd):/workspace \
  debian-lsp \
  pyright-langserver --stdio
