#### Window > Arrangements > Save Window Arrangement
Saves all of the window's positions, tabs, and split panes. You can opt to save them with contents to a file or to save them to the collection of window arrangements (without content) that can be restored later from **Window > Arrangements > Restore Window Arrangement (as Tabs) > (arrangement name)**.

#### Window > Arrangements > Load Arrangement From File...
Loads a saved arrangement file, which includes window contents.

#### Window > Arrangements > Change Profile in Arrangement…
Use this to edit an existing arrangement. First, restore the arrangement. Then activate one of the sessions from the restored arrangement. Select **Change Profile in Arrangement** and you'll be asked to choose a profile. The arrangement will then be updated to use the selected profile for the corresponding session.

#### Window > Edit Window Title
Opens a dialog that lets you specify a window title as an interpolated string.

#### Window > Tab > Edit Tab Title
Opens a dialog that lets you specify a tab title as an interpolated string.

#### Window > Tab > Select Tab > ...
Selects the next or previous tab. **Select Next Tab Group** and **Select Previous Tab Group** skip over the other tabs in the current tab’s group (including its sub-groups), so you can move from group to group. The submenu also lists the window’s tabs so you can pick one.

#### Window > Tab > Move Tab > ...
**Move Tab to New Window** moves the current tab into a window of its own. **Move Tab Left** and **Move Tab Right** move the current tab one position. In a <a href="documentation-tab-groups.html">tab group</a>, they move just the current tab, not the whole group: moving a tab past the edge of its group takes it out of the group, and moving an ungrouped tab into a neighboring group adds it to that group.

#### Window > Tab > Add Tab to New Group…
Asks for a name and creates a new <a href="documentation-tab-groups.html">tab group</a> containing the current tab.

#### Window > Tab > Move Tab to New Sub-group…
Available when the current tab is in a top-level tab group. Asks for a name and creates a new group nested inside the tab’s group, containing the current tab.

#### Window > Tab > Remove Tab from Group
Takes the current tab out of its tab group.

#### Window > Split Pane > Select Split Pane > ...
Selects the split pane above, below, left of, or right of the current one, or the next or previous pane. **Next Peer** and **Previous Peer** cycle among the peers of a <a href="documentation-workgroups.html">Workgroup</a>.

#### Window > Split Pane > Resize Split Pane > ...
Moves the dividers around the current split pane. If the current pane is a <a href="documentation-floating-panes.html">floating pane</a>, these change its size instead: left and right change its width, and up and down change its height.

#### Window > Split Pane > Floating Panes > ...
Commands for <a href="documentation-floating-panes.html">floating panes</a>, which float over a tab’s split panes:

  * **Bring to Front**: Puts the active floating pane in front of the tab’s other floating panes.
  * **Send to Back**: Puts the active floating pane behind the tab’s other floating panes.
  * **Select Next Floating Pane**: Activates the next floating pane in the tab and brings it to the front. Choosing it repeatedly cycles among them.
  * **Dock Floating Pane**: Moves the active floating pane into the tab’s split panes.
  * **Hide Floating Panes**: Hides all of the tab’s floating panes, or shows them again. Their sessions keep running while hidden.
  * **Move Floating Pane Up/Down/Left/Right**: Moves the active floating pane by one cell.

#### Window > Split Pane > Lock Split Pane Width
Toggles whether the active session's width is locked. A locked split pane does not change its width as the window is resized horizontally.

#### Window > Window Style > ...
Changes the style of the current window without changing its profile. The choices are the same as **Settings > Profiles > Window > Style**: **Normal**, **Full Screen**, **Maximized**, **No Title Bar**, **Centered**, **Centered, No Title Bar**, **Full-Width Bottom of Screen**, **Full-Width Top of Screen**, **Full-Height Left of Screen**, **Full-Height Right of Screen**, **Bottom of Screen**, **Top of Screen**, **Left of Screen**, and **Right of Screen**. **Centered** keeps the window centered on the screen with a title bar; **Centered, No Title Bar** does the same without a title bar or window buttons.

#### Window > Password Manager
Opens the <a href="documentation-password-manager.html">password manager</a>. In a browser session, it opens the browser’s password manager.

#### Window > AI Chats
Opens the AI Chat window.

#### Window > Lock Size
Prevents the window from being resized.

#### Window > Lock Layout
Freezes the window's layout. While enabled, you cannot split panes, add, close, or reorder tabs, close or drag panes, or move panes and tabs to other windows. Resizing panes, opening new windows, and closing the window itself still work.

#### Window > Lock Location
Pins the window to its current display and position. If anything else moves the window, it goes right back, and if its display is disconnected (as can happen while a laptop sleeps), the window returns to it when the display comes back. Dragging the window yourself turns the lock off. For styles that iTerm2 positions on the screen itself, such as Maximized, Centered, or the edge-of-screen styles, the lock keeps the window on its display and lets the style decide its frame there. The lock is not available for windows whose profile opens them on the screen with the cursor, and it has no effect while the window is full screen. It is saved with window arrangements.

#### Window > Notify on Status Change
Shows an alert the next time any session in the window changes its reported status, then turns itself off. See <a href="documentation-session-status.html">Session Status</a> for details.

#### Window > Cockpit
Opens the Cockpit window, which lets you browse the status each session reports across all your windows. See <a href="documentation-session-status.html">Session Status</a> for details.

#### Window > Arrange Windows > ...
**Merge All Windows** moves every tab into the current window. **Arrange Windows Horizontally** tiles the windows side by side. **Arrange Split Panes Evenly** makes the current tab’s split panes the same size.

#### Window > Pin Hotkey Window
Toggles whether the current <a href="documentation-hotkey.html">hotkey window</a> stays open when it loses keyboard focus.
