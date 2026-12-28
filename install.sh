set -e

REPO="ogibajoseph0311/GetLargestFiles"
BINARY_NAME="glf"
INSTALL_DIR="/usr/local/bin"

OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
case "$OS" in
	linux) OS="linux" ;;
	darwin) OS="macos" ;;
	*)	echo "Unsupported OS: $OS --> Please leave an issue and we'll fix!"; exit 1 ;;
esac

ARCH="$(uname -m)"
case "$ARCH" in
	x86_64|amd64) ARCH="x86_64" ;;
	arm64|aarch64) ARCH="arm64" ;;
	*)	echo "Unsupported architecture: $ARCH --> Please leave an issue!"; exit 1;;
esac

ASSET_NAME="${BINARY_NAME}-${OS}-${ARCH}"
DOWNLOAD_URL="https://github.com/ogibajoseph0311/GetLargestFiles/releases/latest/download/${ASSET_NAME}"

echo "Downloading ${ASSET_NAME}..."
curl -fsSL "$DOWNLOAD_URL" -o "/tmp/$BINARY_NAME"
chmod +x "/tmp/$BINARY_NAME"

if [ ! -d "$INSTALL_DIR" ]; then
	echo "Creating $INSTALL_DIR..."
	sudo mkdir -p "$INSTALL_DIR"
fi

echo "Installing to $INSTALL_DIR (may require sudo)..."
sudo mv "/tmp/$BINARY_NAME" "$INSTALL_DIR/$BINARY_NAME"

echo "Done! Run '$BINARY_NAME' to get started."
