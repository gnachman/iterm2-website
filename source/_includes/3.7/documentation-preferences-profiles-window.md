## Profiles
### Window

#### Transparency
This sets the transparency of the window background. It can be temporarily disabled with **View > Use Transparency**.

#### Keep background colors opaque
If selected, non-default background colors will be opaque. This is only available when transparency is greater than zero.

#### Blur
If selected, the window background is blurred provided the background has some transparency. Selecting a large radius will blur the background more, but (especially on Retina displays on older machines) comes with a performance penalty.

#### Rows/Columns
When creating a new window with this profile, it will be created with this many rows and columns. For the *Normal*, *No Title Bar*, *Centered*, *Centered, No Title Bar*, and *Bottom/Top/Left/Right of Screen* styles, each field has its own unit menu: choose *Columns* or *% of screen width* for the width, and *Rows* or *% of screen height* for the height. The two are independent, so, for example, a window can be 80 columns wide and 50% of the screen tall. With the *Full Screen* and *Maximized* styles the size fields are disabled, since the screen determines the window’s size.

#### Lock window size automatically
When enabled, the window created with this profile cannot be resized. This is the per-profile counterpart to the **Window > Lock Size** menu item.

#### Hide after opening
If enabled, a window created with this profile will immediately miniaturize after its creation.

#### Open Toolbelt
If enabled, a window created with this profile will feature an open toolbelt.

#### Custom window title
New windows created with this profile will use this title by default, overriding the default behavior of using the current tab's title as the window's title. This is an <a href="documentation-scripting-fundamentals.html">interpolated string</a>.

#### Always open in a new window, never in a tab
If you ask for a new tab with this profile, it will just open in a window instead. This is for people who hate tabs.

#### Use Transparency
Sets whether the transparency setting is respected for new windows created with this profile. It can then be toggled with *View > Use Transparency*.

#### Custom Tab Title
New tabs created with this profile will use this tab title by default. This is an <a href="documentation-scripting-fundamentals.html">interpolated string</a>.

#### Background Image
This allows you to select an image to display behind the terminal's text. Instead of a single file you can choose a folder of images: the profile then rotates through the images in that folder, changing at the rotation interval you specify.

#### Mode
This allows you to select how the image is scaled to fit the window:

  * *Stretch* - The image is distorted to exactly fill the window.
  * *Tile* - The image is not scaled. It is tessellated.
  * *Scale to Fill* - The image is scaled up or down preserving the aspect ratio so that it completely fills the window. Parts of the image may be cropped out.
  * *Scale to Fit* - The image is scaled to exactly fill the window either horizontally or vertically. Its aspect ratio is preserved. Letterboxes or pillarboxes may be added.

See also: *Settings > Appearance > Panes > Separate background images per pane*.

#### Blending
The blending slider determines how strongly the image dominates over the text's background color.

#### Style
This defines the window style.

  * *Normal* - A regular window with a title bar.
  * *Full Screen* - A full screen window. See **Settings > General > Window > Native full screen windows**.
  * *Maximized* - The window has a normal title bar but is forced to be as large as possible on the the screen it is on.
  * *No Title Bar* - A window without a title bar. It is hard to move but is as minimal as can be.
  * *Centered* - A window with a normal title bar that opens in the center of its screen and is re-centered when the screen configuration changes, keeping any size you gave it.
  * *Centered, No Title Bar* - Like *Centered*, but with no title bar or window controls.
  * *Bottom/Top/Left/Right of Screen* - A window that is stuck to one edge of the screen. Its width and height can each be given in cells or as a percentage of the screen, so, for example, a *Top of Screen* window 100% of the screen wide spans the top edge from corner to corner.

#### Screen
If you have more than one screen connected, this lets you select the screen on which a new window should open. It is particularly useful for fullscreen and top-of-screen window styles. The *Screen with Cursor* option affects the initial screen of the window, but it won't follow your cursor from screen to screen.

#### Space
If you have enabled Spaces (or your OS uses Desktops instead of spaces) and have set Spaces/Mission Control to use Control+Number to switch spaces/desktops, then you can use this setting to select the initial space/desktop to open a new window using this profile.

Current Space means the window opens on the visible Space at the time it was created. For hotkey windows, Current Space causes them to move to the current Space each time they are opened.

All Spaces means the window follows you around from Space to Space.
