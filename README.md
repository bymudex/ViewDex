# ViewDex

Preview an Android project in the browser before you build it. Upload a source-project ZIP or folder and ViewDex shows the app icon on a phone home screen, opens it, and lets you move between screens and try switches, lists and fields.

Single static page, no dependencies. Arabic (RTL) and English, light and dark.

## Use
Open `index.html`, or publish the repo with GitHub Pages (Settings > Pages > Deploy from branch > `main` / root).

## Notes
- Reads `AndroidManifest.xml`, `res/layout`, `res/values`, `res/menu`, mipmap icons and Gradle files.
- The preview is an approximation of the XML layouts, not running code. Compose projects show a rough outline.
- APK files are not supported yet; upload the source project.
- Edit files in `src/`, then run `./build.sh` to regenerate `index.html`.
