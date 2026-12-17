#### Session > Edit Session
This opens a window that lets you change the settings of the current session without affecting any other sessions. Changes made in this panel will not be overridden by subsequent changes to the profile. Settings *not* changed in this panel will be affected by changes to the profile.

#### Session > Run/Stop Coprocess
Allows you to start and stop a coprocess linked to the current session. <a href="/documentation-coprocesses.html">Learn more about coprocesses</a>.

#### Session > Restart Session
After a session ends (e.g., because the shell exits) this menu item becomes enabled. It will re-run your profile's command in the same viewport as the terminated session.

#### Session > Duplicate Session
Creates a new session as similar as possible to the current session. The current directory is preserved and if you are using ssh integration it will connect to the same host. To bring the shell's exported variables and Python virtual environment as well, run <a href="documentation-utilities.html#it2-clone">`it2 clone`</a> in the session instead.

#### Session > Open Autocomplete...
Shows the autocomplete window, which offers to finish typing a word that you've begun. <a href="documentation-highlights.html">Learn more about autocomplete on highlights page</a>.

#### Session > Open Command History...
If you use <a href="documentation-shell-integration.html">Shell Integration</a> then Open Command History presents a list of recently used commands to select from.

#### Session > Open Recent Directories...
If you use <a href="documentation-shell-integration.html">Shell Integration</a> then Open Recent Directories presents a list of recently used directories to select from.

#### Session > Open Paste History...
"Open Paste History" opens a window showing up to the last 20 values that were copied or pasted in iTerm2. You can search its contents by typing a (non-necessarily-consecutive) subsequence of characters that appear in the value. You can use arrow keys and enter to make a selection, or you can click on an item to choose it, and it will be pasted. If you enable the Save copy/pate history to disk preference then these values will persist across sessions of iTerm2.

#### Session > Open AI Chat
Creates a new AI chat and offers to link the current session to it.

#### Session > Triggers
Controls the current session's triggers. For more information see [Triggers](/documentation-triggers.html).

  * **Add Trigger…**: Opens a panel to add a trigger, with the selected text (if any) as a starting point for its regular expression.
  * **Edit Triggers**: Opens the session's list of triggers for editing.
  * **Enable Triggers in Interactive Apps**: Toggles whether triggers run while an interactive app (one using the alternate screen) is in the foreground.
  * **Enable All** and **Disable All**: Turn every trigger in the session on or off.

Below these, the submenu lists the session's triggers. A check mark shows which are enabled; select one to enable or disable it.

#### Session > Reset
Resets the internal state of the emulator and clears the screen. Use this if you get wedged in a bad state, like the wrong character set or mouse reporting mode is stuck.

#### Session > Terminal State
Shows and changes modes that programs normally set with control sequences. This is useful when a program exits without restoring them, for example leaving mouse reporting on. A check mark shows which modes are on, and selecting an item toggles it.

  * **Alternate Screen**: Switches between the main screen and the alternate screen.
  * **Focus Reporting**: Whether the program is told when the session gains or loses keyboard focus.
  * **Mouse Reporting**: Whether mouse events are sent to the program. Turning it back on restores the reporting mode the program last used.
  * **Paste Bracketing**: Whether pasted text is wrapped in bracketed paste sequences.
  * **Application Cursor**: Whether the arrow keys send application-mode sequences.
  * **Application Keypad**: Whether the numeric keypad sends application-mode sequences.
  * **Standard Key Reporting Mode**, **modifyOtherKeys Mode 1**, **modifyOtherKeys Mode 2**, **CSI u Mode**, and **Raw Key Reporting Mode**: Choose how keys are encoded. **Standard Key Reporting Mode** returns to ordinary key reporting.
  * **Disambiguate Escape**, **Report All Event Types**, **Report Alternate Keys**, **Report All Keys as Escape Codes**, and **Report Associated Text**: The individual flags of the kitty keyboard protocol. These are unavailable in tmux integration panes.
  * **Literal Controls**: Shows control characters the program writes as visible caret notation (such as `^[`) in reverse video instead of acting on them. Useful for seeing exactly what a program sends.
  * **Emulation Level**: Sets the terminal's emulation level, from VT100 to VT500.
  * **Reset**: Resets the terminal's modes to their defaults and returns to the main screen, without clearing it.

The same submenu is in the session's context menu.

#### Session > Move Session > ...
Moves the current session somewhere else:

  * **Move Session to Window**: Moves the session into a new window of its own.
  * **Move Session to Tab**: Moves the session into a new tab of its own in the same window.
  * **Move Session to Split Pane**: Lets you pick a split pane to move the session next to, as when you drag a pane.
  * **Move Session to Floating Pane**: Lifts the session out of the tab’s split panes and makes it a <a href="documentation-floating-panes.html">floating pane</a> in the same tab. The tab must have another split pane to leave behind. In tmux integration this requires tmux 3.8 or later.

#### Session > Log > Log to File
Logging saves all input received in a session to a file on disk.

#### Session > Log > Import/Export Recording
Lets you save or view an instant replay recording.

#### Session > Make Screenshot...
Creates a screenshot of the current session, including any highlights and redactions.

#### Session > Bury Session/Buried Sessions
Buries or unburies a session. See <a href="documentation-buried-sessions.html">Buried Sessions</a> for details.
