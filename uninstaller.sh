APPNAME="$1"

if [ -z "$APPNAME" ]; then
  echo "Usage: $0 AppName"
  exit 1
fi

# Get bundle identifier
BUNDLE_ID=$(osascript -e "id of app \"$APPNAME\"" 2>/dev/null)

if [ -z "$BUNDLE_ID" ]; then
  echo "App '$APPNAME' not found."
  exit 1
fi

echo "Uninstalling $APPNAME ($BUNDLE_ID)..."

# Kill app if running
killall "$APPNAME" 2>/dev/null

# Remove app bundle
APP_PATH=$(mdfind "kMDItemKind==Application && kMDItemFSName==$APPNAME.app" | head -n 1)
if [ -n "$APP_PATH" ]; then
  echo "Removing $APP_PATH"
  rm -rf "$APP_PATH"
fi

# Remove related files in user Library
for DIR in \
  "~/Library/Application Support" \
  "~/Library/Preferences" \
  "~/Library/Caches" \
  "~/Library/Logs" \
  "~/Library/Containers"
do
  echo "Cleaning $DIR for $BUNDLE_ID..."
  rm -rf "$DIR/$BUNDLE_ID"* 2>/dev/null
done

echo "Done. You may also want to empty the Trash."
