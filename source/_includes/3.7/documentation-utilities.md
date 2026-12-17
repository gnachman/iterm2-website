iTerm2 has a collection of shell scripts that help you take advantage of some of its unique features. When you install <a href="documentation-shell-integration.html">Shell Integration</a> from the **iTerm2 > Install Shell Integration** menu, you're asked if you'd like to install the Utilities Package as well. This page describes these utilities.

If you prefer to install only the utilities (without also installing Shell Integration) you can find them <a href="https://github.com/gnachman/iTerm2-shell-integration/tree/main/utilities">here</a>. Most of the utilities work without Shell Integration.
 
### Components

The Utilities Package contains the following programs:

#### imgcat

The `imgcat` program displays images inline in your terminal.

<img src="images/inline_image_sparky_demo.png">

It supports all standard image formats, including animated GIFs.

<pre>
Usage:
imgcat filename [filename...]

or

cat image | imgcat
</pre>

#### imgls

Lists the files in a directory with thumbnail previews for images.

<pre>
Usage:
imgls [filename...]
</pre>

<a name="it2"></a>
#### it2

`it2` is a command-line tool that lets you drive iTerm2 from the shell. iTerm2 adds the folder holding its bundled utilities, including `it2`, to the end of `PATH` in new local sessions, so it is available without any extra setup. (The advanced setting *Add path to iTerm2 utilities to $PATH for new sessions?* controls this and is on by default.) On a host reached through SSH Integration, iTerm2 installs it as described in <a href="#it2-ssh">Using it2 over SSH Integration</a> below.

With `it2` you can create windows, tabs, and split panes, send text to sessions, run commands, manage profiles, set a session's status, add Clippings, send a notification to your phone, monitor iTerm2 for events, and more.

<pre>
Usage:
it2 subcommand [options]
</pre>

The available subcommands are:

<pre>
alias              Execute an alias from config file.
app                Control iTerm2 application.
auth               Manage authentication with iTerm2.
clear              Shortcut for 'it2 session clear'.
clone              Open a new session in this shell’s directory and environment.
config-path        Show configuration file path.
config-reload      Reload configuration file.
handle-agent-hook  Report an AI coding agent’s hook event as the session status.
load               Load a custom profile from config file.
ls                 Shortcut for 'it2 session list'.
monitor            Monitor iTerm2 events.
new                Shortcut for 'it2 window new'.
newtab             Shortcut for 'it2 tab new'.
notify             Send a push notification to the paired companion device.
profile            Manage iTerm2 profiles.
run                Shortcut for 'it2 session run'.
send               Shortcut for 'it2 session send'.
session            Manage iTerm2 sessions.
set-status         Shortcut for 'it2 session set-status'.
split              Shortcut for 'it2 session split'.
tab                Manage iTerm2 tabs.
vsplit             Shortcut for 'it2 session split --vertical'.
window             Manage iTerm2 windows.
</pre>

The `session` subcommand has these subcommands of its own:

<pre>
add-clipping          Add a clipping to a session (e.g., a code review comment).
archive-clippings     Archive a session's clippings, clearing the live list and adding a history entry.
capture               Capture screen to file.
clear                 Clear screen.
close                 Close session.
copy                  Copy selection to clipboard.
delete-clipping       Delete a session’s clipping by the ID add-clipping printed.
focus                 Focus a specific session.
get-background-tasks  Print the background-task count last stored via set-status --background-tasks.
get-status            Print a session’s status indicator as JSON.
get-var               Get session variable value.
list                  List all sessions.
read                  Display screen contents.
restart               Restart session.
run                   Execute command in session with newline.
send                  Send text to session without newline.
set-color             Set session tab color.
set-name              Set session name.
set-status            Set session status indicator.
set-var               Set session variable value.
split                 Split current session.
</pre>

Run `it2 --help`, or `it2 help subcommand`, for details on any of these. The rest of this section describes the parts that need more explanation than `--help` gives.

<a name="it2-targeting"></a>
##### Choosing a Session

Most commands that act on a session take `--session` (or `-s`) with a session's unique ID. The value of `$ITERM_SESSION_ID` (such as `w0t1p0:` followed by the ID) is accepted too. A few take session IDs as positional arguments instead: `session focus` takes the ID of the session to focus (the bare unique ID, without the `w0t1p0:` prefix), and `app broadcast add` takes a list of them. `monitor activity` takes no session; it watches the current session, or every session with `--all`. When you leave out `--session`, which session is used depends on the command:

* `send`, `run`, `split`, `clear`, `close`, and `profile apply` act on the active session: the current session of the frontmost window.
* The other session commands (such as `read`, `capture`, `copy`, `set-name`, `set-color`, `restart`, `get-var`, `set-var`, `get-status`, `set-status`, `get-background-tasks`, and the Clipping commands) and the `monitor` commands act on the session `it2` is running in. Inside tmux, that is the session showing its tmux pane, found from `$TMUX` and `$TMUX_PANE`. Elsewhere on this Mac, it's the session named by `$TERM_SESSION_ID`. On a host reached through SSH Integration, it's the session the command arrived over. When `it2` isn't running in a session it can identify (for example, from cron or another terminal app), these commands fall back to the active session.

<a name="it2-tmux"></a>
##### Targeting a tmux Pane

A program running in a tmux pane can't learn its iTerm2 session ID, because the tmux server, not iTerm2, starts it. Instead it can name its pane. These commands take `--tmux` and `--tmux-pane`: `session get-var`, `set-var`, `get-status`, `set-status` (and the top-level `set-status` shortcut), `get-background-tasks`, `add-clipping`, `archive-clippings`, and `delete-clipping`. Pass the values of `$TMUX` and `$TMUX_PANE` from inside the pane, and `it2` acts on the iTerm2 session showing that pane through tmux Integration:

<pre>
it2 session set-status --tmux "$TMUX" --tmux-pane "$TMUX_PANE" --status working
</pre>

Both options must be given together, and they must be well-formed even when `--session` is also given (an explicit `--session` takes precedence). This works on a host reached through SSH Integration, too: there it finds a pane of a `tmux -CC` running over that same connection. It does not work for a pane of a plain tmux session (one not using tmux Integration), since iTerm2 can't tell which tab, if any, is showing it. If no session is showing the pane, the command fails; add `--quiet-if-unresolved` to have it exit successfully without a message instead, which suits a program that runs on every event.

For these commands, an empty `--session`, `--tmux`, or `--tmux-pane` counts as not given. A script can always pass all three, with empty values for the ones it doesn't have, and let `it2` pick.

<a name="it2-status"></a>
##### Session Status

`it2 session set-status` (or the shortcut `it2 set-status`) sets a session's <a href="documentation-session-status.html">status</a>. With no `--session` it acts on the session it runs in, as described above. Its options are:

* `--status`: the status text, such as `waiting`, `done`, `error`, `working`, or `idle`.
* `--dot-color` and `--text-color`: the dot indicator color and the status text color, as `#rrggbb`.
* `--detail`: optional detail text shown alongside the status.
* `--background-tasks`: the number of background tasks still running. `--background-tasks-delta` adds to the count instead (clamped at zero), reading and writing it in one step so two callers can't lose an update. It can't be combined with `--background-tasks`.
* `--turn-open` (`true` or `false`): records whether the program reporting status is in the middle of a turn.
* `--if-turn-open` and `--if-background-tasks`: apply the update only if the turn flag or the background task count currently has this value.
* `--progress` (`running` or `stopped`): starts or stops the tab's progress indicator, for a program that reports through hooks but doesn't emit the progress escape sequence (`OSC 9;4`) itself.
* `--json`: instead of the usual message, prints the status as it stood after the update, in the form `get-status` prints.

An empty value clears a field. A status can also say when it stops being true, so it doesn't outlive a program that was stopped partway through. `--expires-on progress-end` makes the status expire when the session reports through the progress protocol (`OSC 9;4`) that the operation running when the status was set has ended (by stopping or failing). iTerm2 waits a few seconds after the operation ends, so a status the program sets itself at that moment wins, and it waits until the background task count is zero. When the status expires, it is replaced by the values you give with `--then-status`, `--then-dot-color`, `--then-text-color`, and `--then-detail`. Without them, the status is cleared.

`it2 session get-status` prints a session's status as JSON with the keys `status`, `text_color`, `dot_color`, `detail`, `background_tasks`, and `turn_open`. An unset field is `null`; `turn_open` stays `null` until `set-status --turn-open` has been used for the session.

<a name="it2-list"></a>
##### Listing Sessions

`it2 session list` prints one line per session with its ID, name, title, size, and tty, or a JSON array with `--json`. With `--format`, it evaluates an <a href="documentation-scripting-fundamentals.html">interpolated string</a> in each session, as a badge does, and prints the result instead of the usual columns. This prints every session's directory or job in one command:

<pre>
it2 session list --format '\(session.id)\t\(session.path)\t\(session.jobName)'
</pre>

An undefined variable becomes an empty string. With `--json`, the result is added to each session as `formatted`. (The `it2 ls` shortcut doesn't take `--format`.)

<a name="it2-clippings"></a>
##### Clippings

`it2 session add-clipping type title detail` adds a <a href="documentation-clippings.html">Clipping</a> to a session and prints the new Clipping's unique ID. `it2 session delete-clipping id` removes a Clipping by that ID; only live Clippings can be deleted, not archived ones. `it2 session archive-clippings` archives the session's Clippings, clearing the live list and adding a history entry.

##### Notifications

`it2 notify title body` sends a push notification to the companion device paired with iTerm2 (iTerm2 Buddy). Keep the title to a few words and the body to a sentence or two.

##### AI Agent Hooks

`it2 handle-agent-hook` is the hook command for Claude Code and Codex CLI. It reads a hook event's JSON payload from standard input and turns it into a session status for the session the agent is running in. It's meant to be named as the hook command in the agent's hook configuration: the <a href="claude-code-integration.html">Claude Code integration</a> installer does that for you. For Codex, pass `--agent codex`; the default is `--agent claude`.

<a name="it2-clone"></a>
##### Cloning a Shell

`it2 clone` opens a new tab in the same directory as the shell you run it in, with the same exported environment variables and the same Python virtual environment. It's like **Session > Duplicate Session**, which keeps the directory and host but starts a fresh shell, except that what you've exported or activated comes along too. Shell variables that aren't exported, aliases, and functions don't.

Put the new session somewhere else with an option:

<pre>
it2 clone                     # A new tab (the default)
it2 clone --window            # A new window
it2 clone --split-vertical    # A pane beside this one
it2 clone --split-horizontal  # A pane below this one
</pre>

It works in zsh, bash, fish, tcsh, nushell, and xonsh, and needs <a href="documentation-shell-integration.html">shell integration</a> loaded in the shell it runs in, which the new shell uses to pick up the state. In nushell and xonsh the virtual environment's variables and `PATH` come along, but its prompt and `deactivate` command don't.

On a host reached through <a href="documentation-shell-integration.html#ssh-integration">SSH Integration</a>, the new session connects to the same host and starts there. SSH Integration loads shell integration on the host for you in every supported shell but tcsh; for tcsh, install it on the host by hand (see <a href="documentation-shell-integration.html">Shell Integration</a>). See <a href="#it2-ssh">Using it2 over SSH Integration</a> for how `it2` gets permission to control iTerm2 from the host.

An environment too big to pass along (more than about 120 KB once encoded) can't be cloned; `it2 clone` says so and opens nothing.

To clone with a keystroke, add a key mapping in **Settings > Profiles > Keys > Key Mappings** with the action *Send Text* and the text `it2 clone\n`. It types the command into the session, so press it at a shell prompt.

<a name="it2-ssh"></a>
##### Using it2 over SSH Integration

When you run `it2` on a host you reached through iTerm2's SSH Integration, its requests are routed back to your local iTerm2 and run there. iTerm2 uploads it to `~/.iterm2/bin/it2` (with the Python script it runs in `~/.iterm2`) and puts `~/.iterm2/bin` on the `PATH` of the shell or command it starts, so it's a real command: scripts, `sh -c`, and tools such as Claude Code's Bash tool can run it, not just an interactive shell. This also holds for a command you give to `it2ssh` (as in `it2ssh host command`) or that an SSH profile runs. Commands that read standard input receive it. The remote `it2` needs `python3` on the host.

The upload happens when shell integration is set to load (see <a href="#it2ssh">it2ssh</a>), whatever the remote shell, tcsh included. When shell integration isn't loaded, iTerm2 copies nothing to the host, but an `it2` already installed there (for example, by an earlier connection that loaded shell integration) still works.

Remote control is gated by permission. The first time a remote `it2` command tries to control iTerm2, an announcement asks whether to allow it, with the choices **Allow** (for this session), **Always Allow This Host** (so it isn't asked again on later connections), and **Deny**. Review or remove the always-allowed hosts with **Settings > General > Magic > Manage Permissions…**, on the **API Access over SSH** tab. The **Shell > SSH > Remote host can control iTerm2** menu item toggles the permission for the current connection and shows a checkmark while it is granted. `it2 auth` can't be run over SSH Integration, since it would hand the host a reusable credential.

#### it2api

An older command-line tool built on the <a href="documentation-scripting.html">Python API</a>. Most of what it does is now easier with <a href="#it2">it2</a>, which doesn't need Python; `it2api` remains for scripts that use it. It needs Python 3 with the `iterm2` module installed (`python3 -m pip install iterm2`) and **Settings > General > Magic > Enable Python API** turned on. Run `it2api -h` for the full list of subcommands and `it2api subcommand -h` for each one's arguments.

<pre>
Usage:
it2api subcommand [arguments]

Some subcommands:
  list-sessions          List sessions
  show-hierarchy         Show all windows, tabs, and sessions
  send-text              Send text as though the user had typed it
  create-tab             Create a new tab or window
  split-pane             Split a pane into two
  get-buffer             Get screen contents
  get-prompt             Get info about prompt, if available
  get-profile-property   Get a session's profile settings
  set-profile-property   Set a session's profile setting
  inject                 Inject a string as though it were program output
  set-variable           Set a user-defined variable in a session
  get-variable           Get a variable in a session
  saved-arrangement      Saves and restores window arrangements
  list-tmux-connections  List tmux integration connections
  send-tmux-command      Send a tmux command to a tmux integration connection
  monitor-variable       Monitor changes to a variable
  monitor-screen         Monitor screen contents
</pre>

#### it2attention

Requests attention. Can bounce the dock icon or show a fireworks animation at the cursor position.

<pre>
Usage:
it2attention start
  Begin bouncing the dock icon if another app is active
it2attention stop
  Stop bouncing the dock icon if another app is active
it2attention fireworks
  Show an explosion animation at the cursor
</pre>

#### it2cat

Displays a text file with iTerm2's native rendering, such as formatted Markdown or syntax-highlighted code, instead of printing it raw. It sends the file with the same inline-file escape sequence `imgcat` uses, so it works over ssh. The file type is usually inferred from the file name or contents; `-t` gives a hint when there's no file name, as when reading from a pipe.

<pre>
Usage: it2cat [-w] [-t file-type] [-u] [-f] filename ...
       cat filename | it2cat [-w] [-t file-type]

Options:
    -h, --help              Display help message
    -u, --url               Interpret following filename arguments as remote URLs
    -f, --file              Interpret following filename arguments as regular Files
    -t, --type file-type    Provides a type hint
    -w, --wide              Render in wide mode with a horizontal scrollbar

The file type can be a mime type like text/markdown, a language name like Java,
or a file extension like .c

Examples:
    it2cat file.txt
    it2cat -u http://example.com/path/to/file.txt -f otherfile.txt
    it2cat -w -t application/json config.json
</pre>

`-u` fetches each URL with `curl` on the machine where `it2cat` runs.

#### it2check

Checks if the terminal emulator is iTerm2.

<pre>
Example:

it2check && echo This is iTerm2 || echo This is not iTerm2
</pre>

#### it2copy

Copies text to the pasteboard. Works over ssh. Accepts either standard input or a named file.

<pre>
Examples:

cat file.txt | it2copy
it2copy file.txt
</pre>

For this to work you must enable **Settings > General > Selection > Applications in terminal may access clipboard**.

#### it2dl

The `it2dl` program downloads files. This is useful when you are ssh'ed to a remote host.

<pre>
Usage:
it2dl filename
</pre>

In iTerm2 3.7 and later, a terminal-initiated download asks whether to save the file to your *Downloads* folder or to choose a destination with a save panel. This prompt is silenceable: you can make it always save to *Downloads* or always show a save panel.

#### it2getvar

Fetches a session variable. For a list of session variables, see the <a href="documentation-badges.html">Badges</a> page.

<pre>
Example:

it2getvar session.name
</pre>

#### it2git

Reports the state of the git repository in the current directory to iTerm2 as user-defined variables (`user.gitBranch`, `user.gitDirty`, `user.gitPushCount`, `user.gitPullCount`, and others), which the git status component in the <a href="documentation-status-bar.html">status bar</a> uses. iTerm2 finds a local repository's state by itself, and it runs git on a host reached through SSH Integration, so `it2git` is only needed on a remote host you reach some other way. Call it from your shell's `iterm2_print_user_vars` function, which <a href="documentation-shell-integration.html">Shell Integration</a> calls at each prompt:

<pre>
iterm2_print_user_vars() {
  it2git
}
</pre>

It counts changes the same way iTerm2 does for a repository on this Mac: every untracked file counts, a conflicted file makes the repository dirty but isn't included in the counts of changed files and lines, and a detached HEAD shows its full commit ID.

#### it2profile

Changes the current session's profile on the fly, or prints its name.

<pre>
Usage: it2profile -s profile_name
       it2profile -g

Options:
    -s      Set current iTerm2 session profile to specified profile name
                empty string refers to profile marked as Default
    -g      Get current iTerm2 session profile name
    -r      Reset to the session initial profile
</pre>

`-r` switches back to the profile named by `$ITERM_PROFILE`, which iTerm2 sets when the session starts. `-g` reads the session's `profileName` variable, so it must be run in the terminal itself (it talks to `/dev/tty`). The <a href="#it2">it2</a> command `it2 profile apply` is related: it applies a profile’s settings to a session.

#### it2setcolor

Configures iTerm2's colors.

<pre>
Usage

1) To set a specific color to an RGB value:
  it2setcolor name color [name color...]
For example:
  it2setcolor fg fff

name is one of:
  fg bg bold link selbg selfg curbg curfg underline tab
  black red green yellow blue magenta cyan white
  br_black br_red br_green br_yellow br_blue br_magenta br_cyan br_white

color is of the format:
  RGB        (three hex digits, like fff)
  RRGGBB     (six hex digits, like f0f0f0)
  cs:RGB     (cs is a color space name)
  cs:RRGGBB  (cs is a color space name)

  The color space names accepted in the color are:
    srgb       (sRGB, the default if none is specified)
    rgb        (Apple's old device-independent colorspace)
    p3         (Apple's fancy large-gamut colorspace)

2) To switch to a named color preset:
  it2setcolor preset name
For example:
  it2setcolor preset 'Light Background'

3) To reset the current tab's color to the system default:
  it2setcolor tab default
</pre>

#### it2setkeylabel

Configures touch bar function key labels.

<pre>
Usage:
   it2setkeylabel set Fn Label
     Where n is a value from 1 to 20
   it2setkeylabel set status Label
     Sets the Touch Bar "status" button's label
   it2setkeylabel push [name]
     Saves the current labels with an optional name. Resets labels to their default value, unless name begins with a . character.
   it2setkeylabel pop [name]
     If name is given, all key labels up to and including the one with the matching name are popped.
</pre>

Recommended usage for customizing an application is to set key labels and then push with a *name* of a concatenation of the app's name (e.g., “emacs”) and a random number. When the app exits, pop to that same name.

<a name="it2ssh"></a>
#### it2ssh

Connects to a host with SSH Integration, the same as an SSH profile. It takes the same arguments as `ssh`, including a command to run on the host after the host name.

<pre>
Usage:
it2ssh [--no-shell-integration] [ssh options] host [command]
</pre>

By default `it2ssh` loads <a href="documentation-shell-integration.html">Shell Integration</a> on the remote host, whatever the current profile's *Load shell integration automatically* setting, and uploads <a href="#it2-ssh">it2</a> there. Pass `--no-shell-integration` to skip both; it must be the first argument, before any ssh options and the host. (An SSH profile follows its own *Load shell integration automatically* setting instead.) A command given after the host runs exactly as `ssh` would run it, and can use `it2`. `it2ssh` exits with ssh's exit status.

#### it2tip

Prints an iTerm2 tip, a different one each time it runs, with a link to learn more. It keeps its place in `~/.it2totd` (in `$XDG_DATA_HOME` if that's set) and prints nothing once it has shown every tip. Pass `-w` to wrap around to the first tip after the last. Running it from your shell's startup file gives you a tip of the day.

<pre>
Usage:
it2tip [-w]
</pre>

#### it2ul

Uploads a file. Works over ssh.

<pre>
Usage: it2ul [destination [tar flags]]
  If given, the destination specifies the directory to place downloaded files.
  Further options are passed through to tar. See your system's manpage for tar for details.
</pre>

If used without arguments, the file goes to the current directory. When you run this, you'll be prompted to select one or more files. Next, iTerm2 creates a tar.gz file containing those files and base-64 encodes them. The it2ul script receives it, decodes it, and untars it with -xzfC. Any arguments you provide go after a lone - argument,

#### it2universion

Sets the unicode version for the current session. The key difference is that unicode 8 and unicode 9 use different width tables for emoji. Most apps aren't updated to use the unicode 9 tables, but Unicode 9 produces nicer results with fewer overlapping characters.

<pre>
Usage:
  it2universion set 8
  it2universion set 9
  it2universion push [name]
     Saves the current version with an optional name.
  it2universion pop [name]
     If name is given, all versions up to and including the one with the matching name are popped.
</pre>

### Location

The Utilities Package places shell scripts in `$HOME/.iterm2/` and creates aliases to them at the bottom of `$HOME/.iterm2_shell_integration.$SHELL`.

