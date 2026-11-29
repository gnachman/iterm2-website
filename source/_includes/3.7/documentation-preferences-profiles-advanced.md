### Profiles > Advanced

#### Triggers
Triggers are actions that are performed when text matching a regular expression is received. Each trigger has a regular expression, which defines when it runs. It has an action, which defines what it performs, and it has an optional parameter, whose meaning depends on the action. When the parameter is textual, \0 is replaced with the entire match, and \1...\9 are replaced with match groups. Each trigger has a checkbox in the "Instant" column. Instant triggers run as soon as text matching the regular expression is matched; triggers that are not instant only match after the cursor moves off the current line (such as when a newline is received).

Full details can be found at <a href="documentation-triggers.html">Triggers</a>.

#### Enabled in interactive apps
When enabled (the default), triggers also run while an interactive app that uses the alternate screen, such as vim, is running. Turn it off to have triggers ignore output from such apps.

#### Smart Selection
[Smart Selection](/documentation-smart-selection.html) defines regular expressions that are used to select text on quad-click. 

#### Automatic Profile Switching
You can specify rules that, when satisfied, changes any session's profile to this one. See <a href="documentation-automatic-profile-switching.html">Automatic Profile Switching</a> for all the details. Shell Integration must be installed to use this feature.

#### Write Automatic Profile Switching debug logs to Script Console
When enabled, Automatic Profile Switching logs how it evaluates its rules to the Script Console (**Scripts > Manage > Console**, ⌥⌘J), which helps you figure out why a rule did or didn’t match. This setting applies to all profiles.

#### Snippets Filter
The Snippets feature lets you save a collection of strings to re-send later on. Each snippet may have one or more tags associated with it. If you would like to show only certain snippets when working in a particular profile, you can name tags in the Snippets Filter that are required for a snippet to be available in the context of a session with this profile.

#### Semantic History
Semantic history is used to open a file when you Cmd-Click on it. The current working directory for each line in the terminal is tracked to help find files. If Semantic History is set to *Open with default app*, then files are passed to the OS to be opened with whatever is associated. Alternatively, you can choose *Open URL…* to open a specific URL (with \1 replaced with the filename and \2 replaced with the line number, if applicable). If you choose *Open with editor…* then text files will be opened with the designated editor, while other files are opened with the default app for their file type. For more flexibility, choose *Run command…* and specify a command to execute. \1 will be replaced with the file name, \2 will be replaced with the line number (if applicable), \3 with text in the line prior to the click location, \4 with text in the line subsequent to the click location, and \5 for the working directory of the line clicked on. *Always run command…* is like *Run command…*, but takes effect even if the object clicked on is not an existing filename. *Run coprocess…* runs the command you enter as a <a href="documentation-coprocesses.html">coprocess</a>, and *Send text…* sends the text you enter to the session, with vim-style special characters supported; both use the same \1 through \5 substitutions as *Run command…* and, like it, take effect only when the clicked text is the path of an existing file or directory.

