#!/bin/bash
# Get local IP
IP=$(ipconfig getifaddr en0)
if [ -z "$IP" ]; then
  IP=$(ipconfig getifaddr en1)
fi

echo "=================================================="
echo "Serving PWA at http://$IP:8080"
echo "=================================================="
echo "1. Connect your phone to the same Wi-Fi as this computer."
echo "2. Open http://$IP:8080 in Chrome (Android) or Safari (iOS)."
echo "3. Tap 'Add to Home Screen' to install the App."
echo "4. Enjoy your new 'Libro' PWA!"
echo "=================================================="

# Run flutter web server
# using web-server device to allow external connections
/Users/izwanhamdan/flutter/bin/flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080
