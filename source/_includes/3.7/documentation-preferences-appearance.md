## Appearance

<hr>
### General

#### Theme
Allows you to select the theme. The theme affects how the areas outside the main terminal view are drawn, including colors and fonts.

The options are:

  * *Regular* - The standard macOS theme. Switches between dark and light mode automatically based on the system setting.
  * *Minimal* - This is inspired by the appearance of Electron apps. It is modern and streamlined.
  * *Compact* - A combination of Regular and Minimal. The standard colors are used, but the title bar is eliminated to save space.
  * *Light* - Regular theme but ignores system light/dark mode.
  * *Dark* - Regular theme but ignores system light/dark mode.
  * *Light (High Contrast)* - High contrast version of Light
  * *Dark (High Contrast)* - High contrast version of Dark

In Minimal and Compact, tabs go in the title bar if the tabs are on top. The
area between the red, yellow, and green buttons and the first tab can be used
to drag the window. If tabs are on the bottom or the right, you can move the
mouse to the top left of the window to reveal the red, yellow, and green buttons.
The area around them, when revealed, can be used to drag the window. With the
tab bar on the left, the buttons are always shown at the top of the tab bar.

Because Minimal and Compact have no title bar, a window's name can be shown
beside the tabs instead. It appears once you name a window with **Window > Edit
Window Title**, so windows you haven't named look the same as before.
Double-click the name to rename the window. With the tab bar on the left, or on
the right while the window number or proxy icon is shown, the window's title is
shown at the top of the tab bar beside the window buttons, window number, or
proxy icon even if you haven't named the window, since it takes no room from
the tabs there. The advanced setting “Show the window name beside the tabs in
the Compact and Minimal themes” can change this to *Never* or *Always*.

#### Tab Bar Location
Defines whether tabs appear at the top, bottom, left, or right side of your windows.

#### Status Bar Location
Defines where the status bar appears, if enabled.

#### Auto-hide menu bar in non-native fullscreen
When native fullscreen mode is disabled (in **Settings > General > Window**), this option is available. When it is on, the menu bar is hidden while a non-native fullscreen window is on a screen with a menu bar, and appears when you move the pointer to the top of the screen. Turn it off if you'd like the menu bar to remain visible. Excluding iTerm2 from the Dock turns this off.

#### Exclude from Dock and ⌘-Tab Application Switcher
When this setting is enabled, iTerm2 will disappear from the dock and you won't be able to switch to it with Cmd-Tab. An icon will be added to the right side of the menu bar that lets you get back to iTerm2's Settings. This is useful if you only use hotkey windows and you want iTerm2 to keep a low profile. You should be warned that this is a buggy part of macOS and sometimes things misbehave in small ways when this is enabled.

When selected, you can also enable **…but only if all windows are hotkey windows** to bring back the dock icon when a non-hotkey window exists.

#### Show menu bar icon
Shows an iTerm2 icon in the menu bar. Click it for a menu with Settings, Bring All Windows to Front, Buried Sessions, Check For Updates, and a Main Menu submenu that mirrors iTerm2's menu bar. While iTerm2 is excluded from the Dock this is always on, since the icon is your way back to Settings.

#### Menu bar icon
An optional [interpolated string](documentation-scripting-fundamentals.html#interpolated-strings) shown beside the menu bar icon, evaluated in the global scope. For example, `\(iterm2.workingSessionCount)` shows how many sessions report that they are working (see [Session Status](documentation-session-status.html)), and `iterm2.waitingSessionCount` counts sessions that are waiting for you. If the string can't be evaluated, the icon shows that something is wrong and its menu has an item that shows the error.

#### Hide menu item icons
On macOS 26 and later, menu items show icons. Turn this on to hide them. On earlier versions of macOS the checkbox is disabled.

<hr>
### Windows

#### Show window number in title bar
If selected, window titles include the window number. You can navigate to a window by pressing cmd-opt-N where N is the window number. You can also change which modifiers are used in **Settings > Keys**.

#### Heavy border around windows in light mode
In light mode (or when there is a pane with transparency), window borders can be hard to see. Enabling this setting draws a thicker border around windows.

#### Hide scrollbars
If selected, scrollbars will be hidden in terminal windows.

#### Disable transparency for non-native fullscreen windows by default
If enabled, entering non-native fullscreen mode will automatically turn off transparency for that window. You can still turn transparency back on for a window with **View > Use Transparency**.

#### Show line under title bar when the tab bar is not visible
Turn this off for a sleek appearance with the dark theme.

#### Show proxy icon in window title bar
When enabled, an icon representing the current directory is added to the window's title bar. You can drag it. This also works in the Compact and Minimal themes, where the icon appears next to the window's stoplight buttons.

<hr>
### Tabs

#### Show tab bar even when there is only one tab
If selected, the tab bar will remain visible when a window contains exactly one tab.

#### Preserve window size when tab bar shows or hides
When enabled, the window will not change size as the tab bar is shown or hidden. Instead, the number of rows of text inside the window may change.

#### …but only if it would cause the window to go off-screen
Modifies the setting above so that the window keeps its size only when growing it to make room for the tab bar would push it off the screen. Otherwise, the window grows or shrinks.

#### Show tab numbers
If selected, tabs will indicate their keyboard shortcut.

#### Tabs have close buttons
If selected, tabs show close buttons. If not selected, the close buttons only appear when the mouse hovers over the tab.

#### Show activity indicator
If selected, the activity indicator in each tab will be displayed when new output is received and the tab is not selected.

#### Show new-output indicator
If selected, non-selected tabs will indicate they have unseen output with a blue circle in the tab.

#### Flash tab bar when switching tabs in fullscreen
If selected, the tab bar will show briefly when switching tabs in a fullscreen window. It will also show briefly when the number of tabs changes.

#### Show tab bar in fullscreen
If selected the tab bar will be visible in fullscreen windows.

#### Stretch tabs to fill bar
If selected, tabs will grow large enough to fill the entire tab bar, like system native tab bars. This is on by default.

#### Tab bar scrolls when tabs don't fit
When there are more tabs than fit in the tab bar, this option keeps the extra tabs in the bar and lets you scroll to reach them instead of moving them into an overflow menu. It works for tab bars on the top, bottom, left, or right. This is on by default.

#### New tabs open at end of tab bar
When enabled (the default), a new tab is added at the end of the tab bar. When disabled, it opens just after the current tab.

#### Show a list of tabs with a preview while cycling through tabs
This is the Control-Tab Switcher. When **Cycle Tabs Forward** or **Cycle Tabs Backward** is bound to a key with a modifier (Control-Tab and Control-Shift-Tab by default), holding the modifier shows the window's tabs, most recently used first. Each row shows the tab's icon, title, status (such as new output or a session status), where its session is, and when you last saw it, and a preview of the highlighted tab appears beside the list. Press the key again to move the highlight, or point at or click a row, and release the modifier to switch to the highlighted tab. Tapping the key quickly switches tabs without showing the list. This is off by default.

#### Support basic HTML tags in tab titles
When enabled the following HTML tags are supported in tab titles and in per-pane title bars, where they render as bold, italic, and underlined text: `<b>`, `<i>`, `<u>`. You can also use `&lt;` and `&amp;` for a literal `<` and `&`. The window title shows the text without the tags, including titles set by a program or by tmux.

<hr>
### Panes

#### Show per-pane title bars
When a tab has split panes, this option controls whether each split pane will have its own title bar.

#### …even if there is only one pane
Shows the per-pane title bar even in a tab that has no split panes.

#### Separate status bars per pane
When enabled, each pane gets its own status bar. When disabled, the window has a single status bar that shows information pertaining to the current pane.

#### Separate background images per pane
When disabled, the current pane's background image fills the window, spanning all panes.

#### Side/Top & Bottom margins
Margins are the area around terminal content that is usually empty. Note that the right and bottom margins may be larger than the value you specify here if the window size is not evenly divisible by the size of a single character. These values are in points.

<hr>
### Dimming

#### Dimming amount
This slider controls how much to dim inactive windows or panes.

#### Dim inactive split panes
If selected, split panes that do not have keyboard focus will be slightly dimmed.

#### Dim background windows
If enabled, windows in the background (that is, those not receiving keyboard input) are dimmed according to the above settings.

#### Dimming affects only text, not background
When a window or pane is dimmed, this option controls whether the background color is dimmed or only the text colors.


