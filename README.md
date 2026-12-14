# ViewDex

Preview an Android project in the browser before you build it. Upload a source-project ZIP or folder and ViewDex shows the app icon on a phone home screen, opens it, and lets you move between screens and try switches, lists and fields.

Single static page, no dependencies. Arabic (RTL) and English, light and dark.

## Use
Open `index.html`, or publish the repo with GitHub Pages (Settings > Pages > Deploy from branch > `main` / root).

## Notes
- Reads `AndroidManifest.xml`, `res/layout`, `res/values`, `res/menu`, mipmap icons and Gradle files.
- The preview is an approximation, not running code.
- Kotlin (`.kt`) is read for real: comments are ignored, `binding.btn.setOnClickListener`, helper functions and `when (v.id)` give navigation, and ViewBinding classes map to their layout files.
- Jetpack Compose is read from source (Column, Row, Box, Card, Scaffold, TopAppBar, Text, Button, TextField, Switch, Checkbox, Slider, Icon, Image, NavigationBar, ListItem...), including your own `@Composable` functions, `setContent`, and `NavHost` routes as separate screens.
- A folder with only `.kt` / `.java` files (no `AndroidManifest.xml`) is accepted too; screens come from the Activity classes.
- Views built in code (no XML layout, e.g. `LinearLayout(this)`, helper functions like `tv()`, `sw()`, `item()`, and a `when (screen) { "x" -> xScreen() }` dispatcher) are read too: each screen function becomes a screen, with switches, sliders, buttons, lists and navigation between them.
- APK files are not supported yet; upload the source project.
- Edit files in `src/` (`core.js` parser, `kt.js` Kotlin/Compose reader, `ui.js` interface), then run `./build.sh` to regenerate `index.html`.
