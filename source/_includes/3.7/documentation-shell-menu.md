#### Shell > New Window/Tab
This creates a new window or tab with the default profile. If the current session is a tmux integration session, then you will be prompted for whether to create a local or tmux session.

#### Shell > New Window/Tab with Current Profile
This creates a new tab using the same profile as the current session rather than the default profile.

#### Shell > New Floating Pane with Current Profile
Adds a <a href="documentation-floating-panes.html">floating pane</a> to the current tab, using the profile of the current session. A floating pane floats over the tab’s split panes.

#### Shell > Duplicate Tab/Window
Creates another tab or window with the same arrangement of split panes, profile, etc. A duplicated tab opens immediately to the right of the original tab.

#### Shell > Split Vertically/Horizontally
These menu items allow you to divide a tab into two or more split panes. The panes can be adjusted by dragging the line that divides them. They will use the default profile.

#### Shell > Split Vertically/Horizontally with Current Profile
These menu items allow you to divide a tab into two or more split panes. The panes can be adjusted by dragging the line that divides them. They will use the profile of the current session.

#### Shell > Save Contents
Save the entire contents of the current session to a file.

#### Shell > Save Selected Text
Saves the selected text to a file.

#### Shell > Close
Terminates the current session.

#### Shell > Close Terminal Window
Terminates all sessions in the current window.

#### Shell > Close All Panes in Tab
Terminates all sessions in the current tab.

#### Shell > Undo Close
Undoes closing a session, tab, or window (⌘⇧T). The closed session’s job keeps running in the background until the time limit expires, so Undo Close brings it back exactly as it was. You can set the limit under **Settings > Profiles > Session > “Undo” can revive a closed session for up to this many seconds**.

If the profile archives sessions when they close (**Settings > Profiles > Session > Archive sessions on closure**), Undo Close keeps working after the time limit runs out: the session’s job is gone, but its contents come back from its archive in its original split pane, tab, and window. The 20 most recent of these can be undone even after you restart iTerm2. See <a href="documentation-session-archives.html">Session Archives</a>.

Undo Close used to be bound to ⌘Z. Now ⌘Z is **Edit > Undo**, which undoes text editing. The first time you press ⌘Z while a closed session can still be restored, iTerm2 explains the change and lets you choose Undo Close or a regular undo.

#### Shell > Archives > ...
Lets you save and restore session archives. See <a href="documentation-session-archives.html">Session Archives</a> for details.

  * **Save Archive of Current Session...**: Writes an archive of the current session to a file.
  * **Restore Archive...**: Opens an archive file, recreating the saved session.
  * **[Recent archives]**: The most recently saved archives are listed for quick restoration.

#### Shell > Toggle Buffer Input
Starts or stops buffering typed input. While buffering, keystrokes are held rather than sent to the session; toggling it off sends the buffered input.

#### Shell > Broadcast Input > ...
These options allow you to send keyboard input to more than one session. Be careful.

  * **Send input to current session only**: The default setting.
  * **Broadcast to all panes in all tabs**: Anything you type on the keyboard goes to all sessions in this window.
  * **Broadcast to all panes in current tab**: Anything you type on the keyboard goes to all sessions in this tab.
  * **Toggle broadcast input to current session**: Toggles whether this session receives broadcasted keystrokes within this window.
  * **Show Background Pattern Indicator**: If selected, sessions receiving broadcast input get an obnoxious red-stripe background.

#### Shell > tmux > ...
These commands let you interact with the tmux integration

  * **Detach**: Detaches from the tmux session associated with the current pane. It remains running in the tmux server.
  * **Force Detach**: Leaves tmux integration mode without waiting for tmux, which is useful if it has stopped responding. The tmux client may still be running afterward.
  * **New tmux Window/Tab**: Creates a new tmux window, which appears in either a native window or tab, as requested.
  * **Dashboard**: The tmux dashboard is a view that lets you see all your tmux sessions and windows at a glance, adjust which are visible, rename them, and change the current tmux session.

#### Shell > ssh > Disconnect
Closes an SSH integration SSH connection.

#### Shell > ssh > Download files
Available when SSH Integration is in use. Opens a file picker showing files on currently connected remote hosts. Selecting one or more files downloads them.

#### Shell > ssh > Remote host can control iTerm2
A per-connection permission that lets the `it2` command-line tool running on the remote host drive your local iTerm2. A checkmark is shown while the permission is granted.

#### Shell > Workgroups > ...
A <a href="documentation-workgroups.html">Workgroup</a> builds a set of related sessions from the current one. This submenu lists your configured Workgroups along with a command to leave the current one:

  * **[Workgroup name]**: Enters that Workgroup, spawning its Peers, splits, and tabs from the current session.
  * **Exit Workgroup**: Leaves the current Workgroup, closing the sessions it created and leaving the main session running.

#### Shell > Print

[I'm thinking printers!](https://theonion.com/new-apple-ceo-tim-cook-im-thinking-printers-1819572893/)
