iTerm2 supports several non-standard escape codes. These may not work properly in tmux or screen, and may have unknown effects on other terminal emulators. Proceed with caution.

The control sequences use the following notation:

* `ESC` means "Escape" (hex code 0x1b) .
* `ST` means either `BEL` (hex code 0x07) or `ESC \\`.
* Spaces in control sequences are to be ignored.
* Values in [brackets] are variable parameters, not literals.
* `OSC` means `ESC ]`
* `CSI` means `ESC [`
* `SP` means a literal "space" character (not ignored!)

The OSC command `50` used to be used but it conflicts with xterm, so it is now `1337`.

#### Report Foreground/Background Colors (OSC 4)

The xterm-defined OSC 4 control sequence has a mode where it reports the RGB
value of a color. iTerm2 extends its reporting mode to add two additional color
indices representing the default foreground and background color.

To get the background color:

    OSC 4 ; -2; ? ST

And this gets the foreground color:

    OSC 4 ; -1 ; ? ST

For background and foreground respectively, the terminal will write back:

    OSC 4 ; -2 ; rgb : [red] / [green] / [blue] ST
    OSC 4 ; -1 ; rgb : [red] / [green] / [blue] ST

Where `[red]`, `[green]`, and `[blue]` are either 2 or 4-digit hex values like `14a7`
or `ff`. For 4-digit values, you can get an approximation of the 2-digit value
by taking the first two digits.

#### Anchor (OSC 8)

VTE and iTerm2 support OSC 8 for defining hyperlinks, much like HTML's anchor tag.

    OSC 8 ; [params] ; [url] ST

`[params]` consists of zero or more colon-delimited key-value pairs. A key-value pair is formatted as **key=value**. The only currently defined key is **id**. Two adjacent hyperlinks with the same URL but different **id**s will highlight separately when Command is pressed during hover.

If the **url** is absent then that ends the hyperlink. Typical usage would look like:

    OSC 8 ; ; https://example.com/ ST Link to example website OSC 8 ; ; ST

To open a link, hold Command and click the link.

Note: in iTerm2 version 3.4 and later, if the URL has the `file` scheme and
a `#` fragment is present then the semantic history rules will apply for
opening the file. It may optionally include a line number, like
`file:///tmp/file.txt#123` or line number and column number like
`file:///tmp/file.txt#123:45`.

#### Set cursor shape

    OSC 1337 ; CursorShape=[N] ST

where `[N]`=0, 1, or 2.
<ul>
        <li>0: Block</li>
        <li>1: Vertical bar</li>
        <li>2: Underline</li>
</ul>
Add this to your `.vimrc` to change cursor shape in insert mode:

    let &t_SI = "\<Esc>]1337;CursorShape=1\x7"
    let &t_EI = "\<Esc>]1337;CursorShape=0\x7"

This is derived from <a href="https://vim.wikia.com/wiki/Change_cursor_shape_in_different_modes">Konsole</a>.
#### Set pointer shape

To change the shape of the mouse pointer while it is over the session's text:

    OSC 22 ; [name] ST

`[name]` is an X11 cursor name. iTerm2 maps these names to the closest macOS pointer:

<table>
<tr><th>Name</th><th>Pointer</th></tr>
<tr><td>`xterm`</td><td>I-beam</td></tr>
<tr><td>`arrow`, `left_ptr`, `watch`</td><td>Arrow</td></tr>
<tr><td>`hand1`, `hand2`</td><td>Pointing hand</td></tr>
<tr><td>`fleur`</td><td>Open hand</td></tr>
<tr><td>`cross`, `cross_reverse`, `crosshair`, `tcross`</td><td>Crosshair</td></tr>
<tr><td>`X_cursor`</td><td>Operation not allowed</td></tr>
<tr><td>`left_side`, `sb_left_arrow`</td><td>Resize left</td></tr>
<tr><td>`right_side`, `sb_right_arrow`</td><td>Resize right</td></tr>
<tr><td>`based_arrow_up`, `sb_up_arrow`</td><td>Resize up</td></tr>
<tr><td>`based_arrow_down`</td><td>Resize down</td></tr>
<tr><td>`sb_h_double_arrow`</td><td>Resize left and right</td></tr>
<tr><td>`sb_v_double_arrow`</td><td>Resize up and down</td></tr>
<tr><td>`plus`, `minus`</td><td>Zoom in and zoom out on macOS 15 and later; crosshair on earlier versions</td></tr>
</table>

Any other name, including an empty one, restores the default pointer.

#### Set Mark
The "Set Mark" (cmd-shift-M) command allows you to record a location and then jump back to it later (with cmd-shift-J). The following escape code has the same effect as that command:

    OSC 1337 ; SetMark ST

#### Steal Focus
To bring iTerm2 to the foreground:

    OSC 1337 ; StealFocus ST

#### Clear Scrollback History
To erase the scrollback history:

    OSC 1337 ; ClearScrollback ST

#### Set current directory
To inform iTerm2 of the current directory to help semantic history:

    OSC 1337 ; CurrentDir=[current directory] ST

#### Post a notification
To post a notification:

    OSC 9 ; [Message content goes here] ST

#### Post a rich notification

To post a notification with a title, subtitle, or image:

    OSC 1337 ; Notification=[key]=[value] ; [key]=[value] ... ST

Every value is base64-encoded UTF-8. The keys are:

<table>
<tr><th>Key</th><th>Description</th></tr>
<tr><td>message</td><td>The body of the notification.</td></tr>
<tr><td>title</td><td>The notification's title.</td></tr>
<tr><td>subtitle</td><td>The notification's subtitle.</td></tr>
<tr><td>image</td><td>The path to an image file on the Mac running iTerm2, shown as an attachment to the notification.</td></tr>
</table>

All keys are optional. Like `OSC 9`, this is subject to the profile's notification settings, and it fires “Notification Posted” event triggers, which see the title, message, and subtitle.

Example in bash:

    printf '\e]1337;Notification=title=%s;message=%s\a' "$(printf 'Build' | base64)" "$(printf 'Finished' | base64)"

#### Progress Bar

The progress bar can be controlled using OSC 9 with a leading `4` parameter:

    OSC 9 ; 4 ; [st] ; [pr] ST

`[st]` specifies the state:
<ul>
    <li>0: Stop/clear the progress bar</li>
    <li>1: Set progress to `[pr]` percent (success state)</li>
    <li>2: Set error state, optionally with `[pr]` percent</li>
    <li>3: Set indeterminate state (a band that scrolls back and forth in the session's progress bar, and a spinner in the tab)</li>
    <li>4: Set paused state (the ConEmu "paused" state), optionally with `[pr]` percent</li>
</ul>

`[pr]` is the progress value as a number from 0 to 100. It is required for state 1. For state 2 it is optional; when omitted, the progress indicator shows an error state without a specific percentage. For state 4 it is also optional; when omitted, the current percentage is kept and simply recolored. Pausing an indeterminate indicator without a percentage shows a paused spinner: a still yellow band in the session and a pause symbol in the tab.

To stop the progress bar, you can also use the abbreviated form:

    OSC 9 ; 4 ST

A progress bar that goes 15 seconds without an update is hidden, so one left behind by a program that exited without clearing it doesn't stay up forever. A program that keeps a bar up for a long time should send it again at least that often. The timeout can be changed in **Settings > Advanced** (“Hide a progress bar reported with OSC 9;4 after this many seconds without an update”); 0 keeps the bar until the program clears it.

Examples in bash:

    # Show 50% progress
    echo -e "\033]9;4;1;50\a"

    # Show indeterminate progress
    echo -e "\033]9;4;3\a"

    # Show error state at 75%
    echo -e "\033]9;4;2;75\a"

    # Show indeterminate error state
    echo -e "\033]9;4;2\a"

    # Show paused state at 25%
    echo -e "\033]9;4;4;25\a"

    # Clear the progress bar
    echo -e "\033]9;4;0\a"

#### Change profile
To change the session's profile on the fly:

    OSC 1337 SetProfile=[new profile name] ST

#### Set profile property
To change one or more of the current session's profile properties at runtime:

    OSC 1337 ; SetProfileProperty=[Key]=[base64-JSON] [ ; [Key2]=[base64-JSON] ...] ST

Each `[Key]` is a profile property key and each `[base64-JSON]` is a base64-encoded JSON value for that key. Multiple key-value pairs may be separated by semicolons.

For example, to set the `Cursor Type` property to `2` (underline), base64-encode the JSON value `2` (which is `Mg==`) and send:

    echo -e "\033]1337;SetProfileProperty=Cursor Type=Mg==\a"

#### Copy to clipboard
To place text in the pasteboard:

    OSC 1337 ; CopyToClipboard=[clipboard name] ST

Where name is one of "rule", "find", "font", or empty to mean the general pasteboard (which is what you normally want). After this is sent, all text received is placed in the pasteboard until this code comes in:

    OSC 1337 ; EndCopy ST

#### Set window title and tab chrome background color
To set the window title and tab color use this escape sequence:

    OSC 6 ; 1 ; bg ; red ; brightness ; [N] ST
    OSC 6 ; 1 ; bg ; green ; brightness ; [N] ST
    OSC 6 ; 1 ; bg ; blue ; brightness ; [N] ST

Replace `[N]` with a decimal value in 0 to 255.

Example in bash that turns the background purple:

    echo -e "\033]6;1;bg;red;brightness;255\a"
    echo -e "\033]6;1;bg;green;brightness;0\a"
    echo -e "\033]6;1;bg;blue;brightness;255\a"

To reset the window title and tab color, use this code:

    OSC 6 ; 1 ; bg ; * ; default ST

For example:

    echo -e "\033]6;1;bg;*;default\a"

#### Session Status

To set the tab's dot indicator, subtitle text, and subtitle color:

    OSC 21337 ; indicator=[color] ; status=[text] ; status-color=[color] ; detail=[text] ST

`indicator` is the color of the tab's dot indicator, `status` is the subtitle text, `status-color` is the color of that text, and `detail` is extra text shown in the Session Status tool and the Cockpit. Colors are given as `#rrggbb` or `rgb:rr/gg/bb`. Any field may be omitted, and sending a field with an empty value clears it. Unknown keys are ignored. Within a value, write `\;` for a literal semicolon and `\\` for a literal backslash.

Two more keys let a status end by itself:

<ul>
<li>`expires-on=progress-end`: the status ends about three seconds after a progress bar (OSC 9;4) that was running in the session stops, unless a newer status is set first.</li>
<li>`then-status`, `then-indicator`, `then-status-color`, `then-detail`: the fields to show once the status expires. With none of them, the status is cleared when it expires.</li>
</ul>

See <a href="documentation-session-status.html">Session Status</a> for more about this feature.

<a name="program-status-protocol"></a>
#### Program Status Protocol

A program can report what it is doing, rather than choosing status text and colors itself, with:

    OSC 7501 ; [key]=[value] : [key]=[value] ... ST

Pairs are separated by colons. Keys are lowercase letters (at most 16 bytes), and values may contain only letters, digits, and `_ . , + / = -`. A pair without `=` or with invalid characters is skipped. The whole sequence may be at most 4096 bytes; a report that exceeds a length limit is discarded.

<table>
<tr><th>Key</th><th>Description</th></tr>
<tr><td>state</td><td>Required. One of `idle`, `working`, `blocked` (waiting on the user), `done`, `error`, or `clear`. A report without a valid state is ignored.</td></tr>
<tr><td>id</td><td>Optional. Names the task this report is about, as one to eight segments separated by `/` (at most 128 bytes). Each segment is 1 to 32 characters from `A-Z a-z 0-9 _ . + -`. A report with no id is about the program as a whole.</td></tr>
<tr><td>progress</td><td>Optional, for `working` and `blocked` only. An integer from 0 to 100.</td></tr>
<tr><td>kind</td><td>Optional, for `blocked` only. Why the program is waiting: `permission`, `question`, or `auth`.</td></tr>
<tr><td>app</td><td>Optional. The program's name, using the same characters as an id segment (at most 32 bytes). It labels the program's own row (the record with no id) in the Session Status tool. A task without one uses the nearest enclosing task's.</td></tr>
<tr><td>title</td><td>Optional. A name for the task, as base64-encoded UTF-8 (padding optional, at most 192 bytes decoded). A task's row in the Session Status tool is labeled with the titles along its id path (an id segment stands in for a missing title), and for a task with an id the detail text reads “title: message”.</td></tr>
<tr><td>msg</td><td>Optional. What the program is doing or waiting for, as base64-encoded UTF-8 (padding optional, at most 2048 bytes decoded).</td></tr>
</table>

Text that doesn't decode as UTF-8 or that contains control characters causes the report to be discarded.

iTerm2 keeps one record per id, up to 256 per session, and each report replaces its record completely. `state=clear` removes the record and any records whose ids are beneath it; `state=clear` with no id removes them all. The tab shows the most urgent record (`blocked`, then `error`, `done`, `working`, and `idle`; the most recent wins a tie) using the statuses “waiting”, “error”, “done”, “working”, and “idle”. A record's progress is drawn on the tab's progress indicator; a `blocked` record pauses it and an `error` record turns a bar it drew red.

Records in the `working`, `blocked`, and `idle` states are removed when the program exits or a new shell prompt begins. `done` and `error` records become idle when the user presses a key in the session. A full terminal reset removes every record.

For example, to report that the program is waiting for approval, with a message:

    printf '\e]7501;state=blocked:kind=permission:msg=%s\a' "$(printf 'Run tests?' | base64)"

To find out whether the terminal supports this protocol, send:

    OSC 7501 ; ? ST

iTerm2 answers with the same sequence, `ESC ] 7501 ; ? ESC \`. This works in tmux integration panes too.

See <a href="documentation-session-status.html#program-status-protocol">Session Status</a> for how reports are shown.

#### Change the color palette

To change the current session's colors use this code:

    OSC 1337 ; SetColors=[key]=[value] ST

`[key]` gives the color to change. The accepted values are: fg bg bold link match selbg selfg curbg curfg underline badge tab black red green yellow blue magenta cyan white br\_black br\_red br\_green br\_yellow br\_blue br\_magenta br\_cyan br\_white

`[value]` gives the new color. The following formats are accepted:

  * RGB (three hex digits, like `fff`)
  * RRGGBB (six hex digits, like `f0f0f0`)
  * cs:RGB (like RGB but `cs` gives a color space)
  * cs:RRGGBB (like RRGGBB but `cs` gives a color space)
  * i:N (a palette index; see below)

If a color space is given, it should be one of:

  * srgb (the standard sRGB color space)
  * rgb (the device-specific color space)
  * p3 (the standard P3 color space, whose gamut is supported on some newer hardware)

A value of `i:N`, where `N` is 0 to 255, makes the color follow palette index `N` instead of setting a fixed RGB value. Indices 0 to 15 are the ANSI colors, so they follow the loaded color preset and switch with light and dark mode; 16 to 255 are the fixed color cube and grayscale ramp. For example, `SetColors=badge=i:3` makes the badge ANSI yellow, and keeps it matching yellow if the preset changes. For the badge only, you can add an opacity from 0 to 1 after `@`, as in `badge=i:3@0.5`. Setting the color to a fixed value later replaces the binding.

The following alternate schemes are also supported:
  * If `key` is `preset` then `value` should be the name of a color preset.
  * If `key` is `tab` then a value of `default` removes the tab color and restores it to the system default.

A second escape sequence is also supported, but its use is not recommended:

    OSC P [n] [rr] [gg] [bb] ST

Replace `[n]` with:
<ul>
        <li>`0`-`f` (hex) = ansi color</li>
        <li>`g` = foreground</li>
        <li>`h` = background</li>
        <li>`i` = bold color</li>
        <li>`j` = selection color</li>
        <li>`k` = selected text color</li>
        <li>`l` = cursor</li>
        <li>`m` = cursor text</li>
</ul>
`[rr]`, `[gg]`, `[bb]` are 2-digit hex value (for example, "ff").
Example in bash that changes the foreground color blue:

    echo -e "\033]Pg4040ff\033\\"

#### Annotations

To add an annotation use one of these sequences:

    OSC 1337 ; AddAnnotation=[message] ST
    OSC 1337 ; AddAnnotation=[length] | [message] ST
    OSC 1337 ; AddAnnotation=[message] | [length] | [x-coord] | [y-coord] ST
    OSC 1337 ; AddHiddenAnnotation=[message] ST
    OSC 1337 ; AddHiddenAnnotation=[length] | [message] ST
    OSC 1337 ; AddHiddenAnnotation=[message] | [length] | [x-coord] | [y-coord] ST

<ul>
<li>`[message]`: The message to attach to the annotation.</li>
<li>`[length]`: The number of cells to annotate. Defaults to the rest of the line beginning at the start of the annotation.</li>
<li>`[x-coord]` and `[y-coord]`: The starting coordinate for the annotation. Defaults to the cursor's coordinate.</li>
</ul>

*AddHiddenAnnotation* does not reveal the annotation window at the time the escape sequence is received, while *AddAnnotation* opens it immediately.

#### Cursor Guide

    OSC 1337 ; HighlightCursorLine=[boolean] ST

The `[boolean]` should be `yes` or `no`. This shows or hides the cursor guide.

#### Attention

    OSC 1337 ; RequestAttention=[value] ST

The `[value]` should be `yes` to request attention by bouncing the dock icon indefinitely, `once` to bounce it a single time, or `no` to cancel a previous request. If it is `fireworks` then fireworks explode at the cursor's location. 


#### Background Image

    OSC 1337 ; SetBackgroundImageFile=[base64] ST

The value of `[base64]` is a base64-encoded filename to display as a background image. If it is an empty string then the background image will be removed. User confirmation is required as a security measure.

#### Report Cell Size

    OSC 1337 ; ReportCellSize ST

The terminal responds with either:

    OSC 1337 ; ReportCellSize=[height];[width] ST

Or, in newer versions:

    OSC 1337 ; ReportCellSize=[height];[width];[scale] ST

`[scale]` gives the number of pixels (physical units) to points (logical units). 1.0 means non-retina, 2.0 means retina. It could take other values in the future.

`[height]` and `[width]` are floating point values giving the size in points of a single character cell. For example:

    OSC 1337 ; ReportCellSize=17.50;8.00;2.0 ST

iTerm2 also answers the xterm sequence `CSI 16 t` with `CSI 6 ; [height] ; [width] t`. Unlike xterm, which reports pixels, iTerm2 gives the cell size in points rounded to whole numbers, consistent with its answer to `CSI 14 t`.

#### Window and Screen Frames

These sequences move and resize the window anywhere on any display, using macOS global coordinates in points: the origin is the bottom-left corner of the main display (the one with the menu bar), and y increases upward. Unlike `CSI 3 ; x ; y t`, they are not limited to the display the window is already on.

To set the window's frame:

    OSC 1337 ; SetWindowFrame=[x];[y];[width];[height] ST

`[x]` and `[y]` give the window's bottom-left corner. All four values are required and may be decimal numbers; otherwise the sequence is ignored. The window is kept at least as large as its minimum size and no larger than all displays together, and is moved if needed so its top edge and part of it remain on a display. It is ignored in full screen, and when the profile doesn't allow the session to resize the window (**Settings > Profiles > Terminal**).

To get the window's current frame:

    OSC 1337 ; ReportWindowFrame ST

iTerm2 responds with:

    OSC 1337 ; WindowFrame=[x];[y];[width];[height] ST

To get the layout of all displays:

    OSC 1337 ; ReportScreenFrames ST

iTerm2 responds with each display's usable frame (excluding the menu bar and Dock), main display first:

    OSC 1337 ; ScreenFrames=[x],[y],[width],[height];[x],[y],[width],[height]... ST

This report is not sent when potentially insecure escape sequences are disabled in **Settings > Advanced**.

#### Copy to Pasteboard

You can place a string in the system's pasteboard with this sequence:

    OSC 1337 ; Copy=:[base64] ST

Where `[base64]` is the base64-encoded string to copy to the pasteboard.


#### Report Variable

Each iTerm2 session has internal variables (as described in <a href="documentation-scripting-fundamentals.html">Scripting Fundamentals</a>). This escape sequence reports a variable's value:

    OSC 1337 ; ReportVariable=[base64] ST

Where `[base64]` is a base64-encoded variable name, like `session.name`. It responds with:

    OSC 1337 ; ReportVariable=[base64] ST

Where `[base64]` is a base64-encoded value.

#### Badge

The badge has custom escape sequences described <a href="documentation-badges.html">here</a>.

#### Downloads

For information on file downloads and inline images, see <a href="documentation-images.html">here</a>.

#### Uploads

To request the user select one or more files to upload, send:

    OSC 1337 ; RequestUpload=format=[type] ST

In the future the `[type]` may be configurable, but for now it must always be `tgz`, which is a tar and gzipped file.

When iTerm2 receives this it will respond with a status of `ok` or `abort` followed by a newline. If the status is `ok` then it will be followed by a base-64 encoded tar.gz file.

If the user selects multiple files they will be placed in a directory within the tar file.

#### Set Touch Bar Key Labels

You can configure touch bar key labels for function keys and for the "status" button. The code used is:

    OSC 1337 ; SetKeyLabel=[key]=[value] ST

Where `[key]` is one of `F1`, `F2`, ..., `F24`, to adjust a function key label; or it can be `status` to adjust the touch bar status button. You can also save and restore sets of key labels using a stack. To push the current key labels on the stack use:

    OSC 1337 ; PushKeyLabels ST

To pop them:

    OSC 1337 ; PopKeyLabels ST

You can optionally label the entry in the stack when you push so that pop will pop multiple sets of key labels if needed. This is useful if a program crashes or an ssh session exits unexpectedly. The corresponding codes with labels are:

    OSC 1337 ; PushKeyLabels=[label] ST
    OSC 1337 ; PopKeyLabels=[label] ST

Where `[label]` is an ASCII string that works best if it is unique in the stack.

#### Unicode Version

iTerm2 by default uses Unicode 9's width tables. The user can opt to use Unicode 8's tables with a preference (for backward compatibility with older locale databases). Since not all apps will be updated at the same time, you can tell iTerm2 to use a particular set of width tables with:

    OSC 1337 ; UnicodeVersion=[n] ST

Where `[n]` is 8 or 9

You can push the current value on a stack and pop it off to return to the previous value by setting `n` to `push` or `pop`. Optionally, you may affix a label after `push` by setting `n` to something like `push mylabel`. This attaches a label to that stack entry. When you pop the same label, entries will be popped until that one is found. Set `n` to `pop mylabel` to effect this. This is useful if a program crashes or an ssh session ends unexpectedly.

#### File Transfer

   OSC 1337 ; File=[args] ST

See <a href="documentation-images.html">Images</a> for details.

Note that if the file is not an image but would benefit from native rendering, you can use this control sequence to display it with syntax highlighting and proportionally spaced typography. For example, this is a good way to view a markdown file. In that case, the following optional arguments may be provided:

 * `type=` *mime type or extension*
 * `mode=` `regular` or `wide`

When you pass `mode=wide` then horizontal scrolling will be allowed for the contents of the document.


#### Custom Control Sequences

iTerm2 allows scripts to define custom control sequences. See the <a href="https://iterm2.com/python-api/examples/create_window.html">Create Window</a> example for a working demo. The control sequence is:

    OSC 1337 ; Custom=id=[secret]:[pattern] ST

Where `[secret]` is a secret shared between the script implementing the control
sequence and the program producing it, as a security measure to make it more
difficult for untrusted text to invoke a custom control sequence. `[pattern]` is
used to identify the sequence and may contain any parameters the script needs
to handle it.

#### Drag and Drop

iTerm2 supports kitty's drag-and-drop protocol, which uses `OSC 72`:

    OSC 72 ; [metadata] ; [payload] ST

A program that registers to accept drops can receive files, text, and other data dropped onto the session, and a program can start a drag from the session that you drop into another app. When the program runs on another machine over SSH integration, dropped files are transferred in-band rather than passed as local paths. See <a href="https://sw.kovidgoyal.net/kitty/dnd-protocol/">kitty’s documentation of the protocol</a> for the message format.

## Shell Integration/FinalTerm

iTerm2's <a href="documentation-shell-integration.html">Shell Integration</a> feature is made
possible by proprietary escape sequences pioneered by the FinalTerm emulator.
FinalTerm is defunct, but the escape sequences are documented here.

### Concepts

The goal of the FinalTerm escape sequences is to mark up a shell's output with
semantic information about where the prompt begins, where the user-entered
command begins, and where the command's output begins and ends.

**[PROMPT]**prompt% **[COMMAND_START]** ls -l<br>
**[COMMAND_EXECUTED]**<br>
-rw-r--r--  1 user group   127 May  1  2016 filename<br>
**[COMMAND_FINISHED]**

### Escape Sequences

FinalTerm originally defined various escape sequences in its original spec that
are not supported by iTerm2 and are not described in this document. The best
remaining references to these codes are in iTerm2's source code.

#### FTCS_PROMPT

    OSC 133 ; A ST

Sent just before start of shell prompt.

#### FTCS_COMMAND_START

    OSC 133 ; B ST

Sent just after end of shell prompt, before the user-entered command.

#### FTCS_COMMAND_EXECUTED

    OSC 133 ; C ST

Sent just before start of command output. All text between `FTCS_COMMAND_START`
and `FTCS_COMMAND_EXECUTED` at the time `FTCS_COMMAND_EXECUTED` is received
excluding terminal whitespace is considered the command the user entered. It is
expected that user-entered commands will be edited interactively, so the screen
contents are captured without regard to how they came to contain their state.
If the cursor's location is before (above, or if on the same line, left of) its
location when `FTCS_COMMAND_START` was received, then the command will be
treated as the empty string.

#### FTCS_COMMAND_FINISHED

    OSC 133 ; D ; [Ps] ST
    OSC 133 ; D ST

The interpretation of this command depends on which `FTCS` was most recently
received prior to `FTCS_COMMAND_FINISHED`.

This command may be sent after `FTCS_COMMAND_START` to indicate that a command
was aborted. All state associated with the preceding prompt and the command
until its receipt will be deleted. Either form is accepted for an abort. If the
`[Ps]` argument is provided to an abort it will be ignored.

If this command is sent after `FTCS_COMMAND_EXECUTED`, then it indicates the
end of command prompt. Only the first form with `[Ps]` should be used in this
case. `[Ps]` is the command's exit status, a number in the range
0-255 represented as one or more ASCII decimal digits. A status of 0 is
considered "success" and nonzero indicates "failure." The terminal may choose
to indicate this visually.

If neither `FTCS_COMMAND_START` nor `FTCS_COMMAND_EXECUTED` was sent prior to
`FTCS_COMMAND_FINISHED` it should be ignored.

#### Prompt Kinds and Right Prompts

iTerm2 also accepts the newer Semantic Prompt forms of these sequences:

    OSC 133 ; A ; k=[kind] ; aid=[id] ST
    OSC 133 ; N ; k=[kind] ; aid=[id] ST
    OSC 133 ; P ; k=[kind] ; aid=[id] ST

`N` behaves like `A`. `P` marks the start of a prompt without moving to a new line. The optional `k` attribute gives the kind of prompt: `i` for the initial prompt (the default), `s` for a secondary prompt such as a PS2 continuation line, `c` for a continuation, or `r` for a right-hand prompt. Only an initial prompt starts a new command. The optional `aid` attribute identifies the shell, so nested shells can be told apart; it is also accepted on `B`, `C`, and `D`.

A right-hand prompt is marked by sending `OSC 133 ; P ; k=r ST` before it and `OSC 133 ; B ST` after it. Its text is left out of the command iTerm2 records, so it doesn't show up in command history or in **Edit > Select Current Command**. iTerm2's zsh, fish, and tcsh shell integration scripts mark the right-hand prompt this way.

### iTerm2 Extensions

iTerm2 extends FinalTerm's suite of escape sequences.

#### SetUserVar

    OSC 1337 ; SetUserVar=[Ps1]=[Ps2] ST

Sets the value of a user-defined variable. iTerm2 keeps a dictionary of
key-value pairs which may be used within iTerm2 as string substitutions.
See <a href="documentation-scripting-fundamentals.html">Scripting
Fundamentals</a> for more information on variables and how they can be used.

`[Ps1]` is the key.

`[Ps2]` is the base64-encoded value.

#### ShellIntegrationVersion

Two forms are accepted. The second form is deprecated and should not be used:

    OSC 1337 ; ShellIntegrationVersion=[Pn] ; [Ps] ST
    OSC 1337 ; ShellIntegrationVersion=[Pn] ST

Reports the current version of the shell integration script.

`[Pn]` is the version.

`[Ps]` is the name of the shell (e.g., `bash`).

iTerm2 has a baked-in notion of the "current" version and if it sees a lower
number the user will be prompted to upgrade. The version number is specific to
the shell.

#### RemoteHost

    OSC 1337 ; RemoteHost=[Ps1]@[Ps2] ST

Reports the user name and hostname.

`[Ps1]` is username.
`[Ps2]` is fully-qualified hostname.

The following synonym is available as a combination of RemoteHost and CurrentDir:

    OSC 7 [Ps] ST

where `[Ps]` is a file URL with a hostname and a path, like `file://example.com/usr/bin`.

#### CurrentDir

    OSC 1337 ; CurrentDir=[Ps1] ST

Reports the current directory.

`[PS1]` is the current directory.

The following synonym is available as a combination of RemoteHost and CurrentDir:

    OSC 7 ; [Ps] ST

where `[Ps]` is a file URL with a hostname and a path, like `file://example.com/usr/bin`.

#### ClearCapturedOutput

    OSC 1337 ; ClearCapturedOutput ST

Erases the current captured output.

#### DECSCUSR 0

    CSI 0 SP q 

This will reset the cursor to its default appearance. This is an intentional deviation from the behavior of DEC virtual terminals.

#### Curly Underlines

    CSI 4 : 3 m

This turns on curly underlines.

#### Dual-mode Colors (light/dark variants)

iTerm2 extends SGR so that a program can specify different colors for the light
and dark appearances. iTerm2 shows the appropriate variant for the current
appearance, so scrollback written in one appearance stays readable after the
appearance is toggled.

For 24-bit color, give a light RGB triple followed by a dark RGB triple:

    CSI 38 : 12 : Rl : Gl : Bl : Rd : Gd : Bd m

For 256-color (indexed) color, give a light index followed by a dark index:

    CSI 38 : 13 : Nl : Nd m

Use `38` for the foreground color, `48` for the background color, and `58` for
the underline color. For example, `CSI 48 : 12 : ... m` sets a dual-mode 24-bit
background and `CSI 58 : 13 : Nl : Nd m` sets a dual-mode indexed underline color.

#### Double-width and Double-height Lines

iTerm2 supports the DEC line-size control sequences, which affect the line
containing the cursor:

<ul>
        <li>`ESC # 3` (DECDHL): top half of a double-width, double-height line.</li>
        <li>`ESC # 4` (DECDHL): bottom half of a double-width, double-height line.</li>
        <li>`ESC # 5` (DECSWL): single-width, single-height line (the default).</li>
        <li>`ESC # 6` (DECDWL): double-width, single-height line.</li>
</ul>

#### Right-to-left Text Control

When **Enable support for right-to-left scripts** is on in **Settings > General > Experimental**, iTerm2 reorders right-to-left text for display. A full-screen app that lays out its own text can be scrambled by this, so it can control reordering with the ECMA-48 BDSM and SCP sequences:

<ul>
<li>`CSI 8 l`: explicit mode. Text written after this is drawn exactly as written, without reordering.</li>
<li>`CSI 8 h`: implicit mode (the default). Text is reordered again.</li>
<li>`CSI 1 SP k`: reordered lines are laid out left-to-right.</li>
<li>`CSI 2 SP k`: reordered lines are laid out right-to-left.</li>
<li>`CSI 0 SP k`: restores the default direction.</li>
</ul>

Each line records the mode and direction in effect as text is written to it. A second SCP parameter is accepted and ignored. `CSI 8 $ p` (DECRQM) reports the current mode, or “permanently reset” when right-to-left support is off. Both sequences can be turned off in **Settings > Advanced** (“Let apps control right-to-left reordering with the BDSM and SCP escape sequences”).

#### Extended Device Attributes

Report terminal name and version.

    CSI > q

iTerm2 will respond with:

    ESC P > | iTerm2 [version] ST

Where [version] is the version of iTerm2, such as `3.4.0`.

#### Open URL

To request that iTerm2 open a URL:

    OSC 1337 ; OpenURL=: [url] ST

Where [url] is a base64-encoded URL. The user must grant permission, and the feature can also be disabled.

#### Disinter

To disinter a buried session, send:

    OSC 1337 ; Disinter ST

#### Blocks

To define a region as a code block:

    OSC 1337 ; Block=id=[identifier] ; attr=start|end

Use attr=start to begin a block and attr=end to end it, Use the same identifier for both.

#### Update Block

*Available in iTerm2 3.6.9 and later.*

To fold or unfold an existing block:

    OSC 1337 ; UpdateBlock=id=[identifier] ; action=fold|unfold ST

Where `[identifier]` is the ID of a previously defined block. Use `action=fold` to collapse the block into a single line, or `action=unfold` to expand it back to its full content.

Example in bash:

    # Fold a block
    echo -ne "\033]1337;UpdateBlock=id=myblock;action=fold\a"

    # Unfold a block
    echo -ne "\033]1337;UpdateBlock=id=myblock;action=unfold\a"

#### Buttons

To create a copy button that, when clicked, copies a code block:

    OSC 1337 ; Button=type=copy ; block=[identifier]

The `identifier` should reference the identifier of a code block defined with `OSC 1337;Block=...`.

*Available in iTerm2 3.6.9 and later.*

To create a custom button that sends an escape sequence when clicked:

    OSC 1337 ; Button=type=custom ; code=[code] ; icon=[sf-symbol] ST

Where `[code]` is a positive integer and `[sf-symbol]` is the name of an SF Symbol (e.g., `star.fill`, `checkmark.circle`). When the button is clicked, the terminal sends the following escape sequence to the running application:

    CSI ? 1337 ; [code] ~

For example, if `[code]` is 42, clicking the button sends `ESC [ ? 1337 ; 42 ~` (hex: `1b 5b 3f 31 33 33 37 3b 34 32 7e`).

To invalidate all custom buttons (making them appear grayed out and non-interactive):

    OSC 1337 ; Button=type=custom ST

Example in bash:

    # Create a custom button with code 42 and a star icon
    echo -ne "\033]1337;Button=type=custom;code=42;icon=star.fill\a"

    # Invalidate all custom buttons
    echo -ne "\033]1337;Button=type=custom\a"

#### Feature Reporting

To detect which features the terminal supports, use the protocol described in [feature reporting](https://iterm2.com/feature-reporting/).

To request the report, send:

    OSC 1337 ; Capabilities ST

iTerm2 replies with `OSC 1337 ; Capabilities=[features] ST`, where `[features]` is encoded as described in the specification.

