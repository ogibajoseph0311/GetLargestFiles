set -e

REPO='ogibajoseph0311/GetLargestFiles'
BINARY_NAME='glf'
INSTALL_DIR='/usr/local/bin'

DOWNLOAD_URL='https://github.com/ogibajoseph0311/GetLargestFiles/releases/download/v0.1.0/glf'

echo 'Downloading $BINARY_NAME...'
curl -fsSL '$DOWNLOAD_URL' -o '/tmp/$BINARY_NAME'
chmod +x '/tmp/$BINARY_NAME'

echo 'Installing to $INSTALL_DIR (may require sudo)...'
sudo mv '/tmp/$BINARY_NAME' '$INSTALL_DIR/$BINARY_NAME'

echo 'Done! Run "$BINARY_NAME" to get started.'
