<script>
var selected_shell="bash";
function show(name) {
  document.getElementById("opt_" + selected_shell).style.color="";
  document.getElementById("opt_" + selected_shell).style.textDecoration="";

  selected_shell=name
  document.getElementById("bash").style.display="none";
  document.getElementById("fish").style.display="none";
  document.getElementById("nu").style.display="none";
  document.getElementById("tcsh").style.display="none";
  document.getElementById("xonsh").style.display="none";
  document.getElementById("zsh").style.display="none";
  document.getElementById(name).style.display="";

  document.getElementById("opt_" + name).style.color="black";
  document.getElementById("opt_" + name).style.textDecoration="underline";
}
</script>

iTerm2 may be integrated with the unix shell so that it can keep track of your command history, current working directory, host name, and more--even over ssh. This enables several useful features.

Shell integration is compatible with bash, fish (2.3 and later), nushell (0.100 and later), tcsh, xonsh (iTerm2 3.6.10 and later), and zsh.

### How To Enable Shell Integration

This section describes the four ways to enable shell integration:

1. <a href="#load-automatically">Load it automatically.</a>
2. <a href="#download-and-run">Use the **Install Shell Integration** menu item.</a>
3. <a href="#install-by-hand">Install it by hand.</a>
4. <a href="#triggers">Configure triggers appropriately.</a>

<a name="load-automatically" />
<hr/>
#### Load Automatically

In iTerm2 version 3.5 and later you can enable shell integration by enabling **Load shell integration automatically** in **Settings > Profiles > General** in the **Command** section. This is available if your `Command` is set to `SSH` or if it's set to `Login Shell` and your shell is supported.

<a name="download-and-run" />
<hr/>
#### Install Shell Integration Menu Item

To modify your shell's dotfiles to load shell integration, you can select the menu item **iTerm2 > Install Shell Integration**. You'll first be asked whether you wish to install the Utilities. Utilities consist of a number of shell scripts that provide useful functionality, such as displaying inline images, performing file transfer, or customizing the display.

Next you can choose to download and run an installer or to do an internet-free install.

The download-and-run option will type this command for you:

<pre>curl -L https://iterm2.com/shell_integration/v2/install_shell_integration.sh | bash</pre>

Alternately, select **Internet-Free Install**. This runs a sequence of commands to determine your shell, install files, and modify your dotfiles to load shell integration automatically.

<a name="install-by-hand" />
<hr/>
#### Install By Hand

If you prefer to have control over the process of modifying your environment, you can manually install shell integration by creating files and editing your shell's configuration. Select your shell to see the appropriate instructions: 

<a id="opt_bash" style="cursor:pointer; color:black; text-decoration:underline" onclick="show('bash')">bash</a> |
<a id="opt_fish" style="cursor:pointer;" onclick="show('fish')">fish</a> |
<a id="opt_nu" style="cursor:pointer;" onclick="show('nu')">nushell</a> |
<a id="opt_tcsh" style="cursor:pointer;" onclick="show('tcsh')">tcsh</a> |
<a id="opt_xonsh" style="cursor:pointer;" onclick="show('xonsh')">xonsh</a> |
<a id="opt_zsh" style="cursor:pointer;" onclick="show('zsh')">zsh</a> 

<div id="bash">
<pre>curl -L https://iterm2.com/shell_integration/v2/bash \
-o ~/.iterm2_shell_integration.bash</pre>

Next, you need to load the script at login time. You need to add the following command to ~/.bash_profile or ~/.profile. If you already have .profile then add it there, otherwise add it to .bash_profile. Put it at the end because other scripts may overwrite the settings it needs, such as `PROMPT_COMMAND`.

<pre>source ~/.iterm2_shell_integration.bash</pre>
</div>

<div id="zsh" style="display: none">
<pre>curl -L https://iterm2.com/shell_integration/v2/zsh \
-o ~/.iterm2_shell_integration.zsh</pre>

Next, you need to load the script at login time. Add this to the end of ~/.zshrc:

<pre>source ~/.iterm2_shell_integration.zsh</pre>
</div>

<div id="fish" style="display: none">
<pre>curl -L https://iterm2.com/shell_integration/v2/fish \
-o ~/.iterm2_shell_integration.fish</pre>

Next, you need to load the script at login time. Add this to the end of ~/.config/fish/config.fish:

<pre>source ~/.iterm2_shell_integration.fish</pre>
</div>

<div id="nu" style="display: none">
The **Install Shell Integration** menu item supports nushell with either option.

To install it by hand, put the script in one of the directories nushell loads scripts from at startup. Run this in nushell:

<pre>let dir = ($nu.user-autoload-dirs? | default [($nu.data-dir | path join vendor autoload)] | first)
mkdir $dir
http get https://iterm2.com/shell_integration/v2/nu | save -f ($dir | path join iterm2_shell_integration.nu)</pre>

Or copy the one in the app bundle instead of downloading it:

<pre>cp /Applications/iTerm.app/Contents/Resources/iterm2_shell_integration.nu $dir</pre>

nushell sources every `.nu` file in that directory after `config.nu`, so no dotfile needs to change. nushell already reports prompts and command boundaries itself (with `$env.config.shell_integration.osc133`, which the script turns on); the script adds the current directory, host name, and the other reports iTerm2 uses.
</div>

<div id="tcsh" style="display: none">
<pre>curl -L https://iterm2.com/shell_integration/v2/tcsh \
-o ~/.iterm2_shell_integration.tcsh</pre>

Next, you need to load the script at login time. Add this to the end of ~/.login:

<pre>source ~/.iterm2_shell_integration.tcsh</pre>
</div>

<div id="xonsh" style="display: none">
<pre>mkdir -p ~/.config/xonsh/rc.d
curl -L https://iterm2.com/shell_integration/v2/xonsh \
-o ~/.config/xonsh/rc.d/iterm2.xsh</pre>

Xonsh automatically loads scripts from <code>~/.config/xonsh/rc.d/</code>, so no additional configuration is needed. If you use a custom <code>$XDG_CONFIG_HOME</code>, adjust the path accordingly.
</div>

<a name="triggers" />
<hr/>
#### Triggers
Installing a login script on every host you connect to is not always an option. To be sure, modifying root's login script is usually a bad idea. In these cases you can get the benefits of shell integration by defining triggers. The following triggers are of interest:

  * Report User &amp; Host
  * Report Directory
  * Prompt Detected

Use these triggers to tell iTerm2 your current username, hostname, directory, and the location of the shell prompt. Suppose you have a shell prompt that looks like this:

<pre>
george@example.com:/home/george%
</pre>

It exposes the username, hostname, and working directory. We can harvest those with a regular expression. First, define a trigger with this regex:

<pre>
^(\w+)@([\w.]+):.+%
</pre>

It captures the username and hostname from the example prompt above. Select the action "Report User &amp; Host". Set the trigger's parameter to:

<pre>
\1@\2
</pre>

Then create another trigger with the action **Report Directory**. This regular expression will extract
the directory from the example prompt:

<pre>
^\w+@[\w.]+:([^%]+)%
</pre>

Set this trigger's parameter to

<pre>
\1
</pre>

Make sure both triggers have their **Instant** checkbox enabled so they'll take effect before a newline is received.

Finally, add a regular expression that matches the start of your prompt and give the "Prompt Detected" action. This causes a "mark" to be added, which is a blue triangle visible to the left of this line (or a horizontal line above, if Auto Composer is enabled).

You may specify a user name or host name alone to **Report Host &amp; User**. If you give just a user name then the previous host name will be preserved; if you give just a host name then the previous user name will be preserved. To change the user name only, give a parameter like `user@`. To change the host name only, give a parameter like `example.com`.

### Features

Shell Integration enables numerous features:

#### Marks
These are saved locations in history. They make it easy to navigate to previous shell prompts or other locations of interest.

#### Select Output of Last Command
The menu item under **Edit** selects the output of the last-run command.

#### Alert when current command finishes running.
iTerm2 will present a modal alert when a long-running command finishes, if you ask it to.

#### View information about commands.
You can see the return status code, working directory, running time, and more for shell commands entered at the prompt in the past.

#### Download files from remote hosts with a click.
You can right click on a filename (e.g., in the output of **ls**) to download it.

#### Drag-drop files to upload with scp.
Drop a file from Finder into a session on a remote host to upload it, or to choose another way to paste it.

#### View command history.
It can be seen and searched in the toolbelt or quickly accessed in a popup window.

#### Easy access to recently and frequently used directories.
iTerm2 remembers the directories you use, sorting them by "frecency" (frequency and recency of use) and giving you access to them in the toolbelt and in a popup window.

#### Assign profiles to hostnames, usernames, or username+hostname combinations.
Sessions will automatically switch profiles as you log in and out according to rules you define.

#### Ensures the command prompt always starts at the left column, even when the last command didn't end in a newline.

Each of these features are described in more detail below.

#### Offscreen Command Line
When part of a command's output is scrolled off the top of the screen, the originating prompt is shown there.

#### Auto Composer
Auto Composer replaces your shell's prompt with a macOS-native text view that uses native editing conventions.

#### Command Selection
Click on a command to select it; then **Find**, **Filter**, and **Select All** will be restricted to that command's output.

### How it works
Shell Integration works by configuring your shell on each host you log into to send special escape codes that convey the following information:

  * Where the command prompt begins and ends.
  * Where a command entered at the command prompt ends and its output begins.
  * The return code of the last-run command.
  * Your username.
  * The current host name.
  * The current directory.
  * Whether the shell is running on this Mac.

The last item lets iTerm2 recognize a shell running on your own Mac by machine identity rather than by host name, so features that only work locally keep working when the host name doesn't match, such as over a VPN or Tailscale connection. The script computes a keyed hash of the Mac's boot session ID and iTerm2 compares it with its own; the raw ID is never sent. Shell integration scripts installed by older versions of iTerm2 don't report it, so reinstall shell integration (**iTerm2 > Install Shell Integration**) to get it. When it's missing, iTerm2 falls back to comparing host names.

### How to use it

#### Marks
When shell integration is enabled, iTerm2 automatically adds a mark at each command prompt. Marks are indicated visually by a small blue triangle in the left margin.

<img src="/images/mark.png" />

You can navigate marks with Cmd-Shift-Up and Down-arrow keys.

If you have a multi-line prompt and would like to customize the mark's location, add this to your PS1 at the location where the mark should appear:

For zsh:
<pre>%{$(iterm2_prompt_mark)%}</pre>

For bash:
<pre>\[$(iterm2_prompt_mark)\]</pre>

Fish users can place this line somewhere in their fish_prompt function:
<pre>iterm2_prompt_mark</pre>

Xonsh users can put marks to PROMPT in xonsh RC file explicitly:
<pre>$PROMPT = '{iterm2_prompt_start}' + $PROMPT + '{iterm2_prompt_end}'</pre>

This feature is not supported in tcsh.

##### Right-hand prompts
The zsh, fish, and tcsh scripts also mark the right-hand prompt (`RPROMPT` and `RPS2` in zsh, `fish_right_prompt` in fish, and `rprompt` in tcsh), so features that pick out the command you typed, such as **Select Current Command** and the saved command history, leave it out. In tcsh, this moves the right-hand prompt one column to the left. In zsh and tcsh, set the variable `ITERM2_SQUELCH_RPROMPT_MARK` before the script loads to turn this off.

For zsh and bash users: if you are unable to modify PS1 directly (for example, if you use a zsh theme that wants to control PS1), you must take an extra step. Add `export ITERM2_SQUELCH_MARK=1` before the shell integration script is sourced. Add the `iterm2_prompt_mark` as directed above to your prompt through those means available to you.

#### Alert on next mark
iTerm2 can show an alert box when a mark appears. This is useful when you start a long-running command. Select **Edit&gt;Marks and Annotations&gt;Alert on next mark** (Cmd-Opt-A) after starting a command, and you can go do something else in another window or tab. When the command prompt returns, a modal alert will appear, calling attention to the finished job.

<img src="/images/AlertOnMark.png">

#### Command status
The mark on a command line will turn red if a command fails. You can right click the mark to view its return code.

<img src="/images/FailedCommandMenu.png">

#### Download with scp
You can right-click on a filename (e.g., in the output of **ls**) and select **Download with scp from hostname**, and iTerm2 will download the file for you. In a session connected with <a href="#ssh-integration">SSH Integration</a>, the menu item is **Download using SSH Integration from hostname** and works on folders as well as files.

<img src="/images/DownloadWithScp.png">

A new menu bar item will be added called **Downloads** that lets you view downloaded files and track their progress.

<img src="/images/DownloadsMenu.png">

<a name="upload-with-scp"></a>
#### Upload with scp
If you drop a file (e.g., from Finder) into iTerm2 while holding the option key, iTerm2 will offer to upload the file via scp to the remote host into the directory you were in on the line you dropped the file on. A new menu bar item will be added called **Uploads** that lets you view uploaded files and track their progress.

If you drop files into a session on a remote host without holding option, iTerm2 asks what to do with them. For a single file the choices are:

* **Upload and Paste Path**: uploads the file and types its path on the remote host.
* **Upload**: uploads the file without typing anything.
* **Paste Base64-Encoded Contents**: types the file's contents, base64-encoded.
* **Paste as Text**: types the file's contents. Offered only for a text file.

For a folder, **Upload** and **Paste Base64-Encoded Archive (tar.gz)** are offered. For several files, the choices are **Upload and Paste Paths**, which uploads them all and types their remote paths in the order you dropped them, and **Upload**. Local paths aren't offered when iTerm2 knows the session is on another machine (through SSH Integration, or shell integration's machine identity), since they name nothing on that host. When iTerm2 only guesses that the host is remote because its name isn't one of this Mac's, **Paste Path** is offered too. Pasting a file or an image from the clipboard on a remote host offers the same choices.

Uploads go to the session's current directory. In a session connected with SSH Integration, they go to your home directory on the host if shell integration hasn't reported a directory yet. Pasted images, such as screenshots, are converted from TIFF to PNG and each gets a unique, timestamped name. This works in tmux Integration windows reached through SSH Integration, too.

#### Command history
With shell integration, iTerm2 can track your command history. The command history is stored separately for each username+hostname combination. There are four places where this is exposed in the UI:

##### Command history popup
You can view and search the command history with **Session&gt;Open Command History...** (Shift-Cmd-;).

##### Autocomplete
Commands in command history are also added to Autocomplete (Cmd-;). If **Settings&gt;General&gt;Save copy/paste history and command history to disk** is enabled, then command history will be preserved across runs of iTerm2 (up to 200 commands per user/hostname).

##### Toolbelt
A command history tool may be added to the toolbelt by selecting **Toolbelt&gt;Command History**.

<img src="/images/CommandHistory.png" width=207 height=301>

Bold commands are from the current session. Clicking on one will scroll to reveal it. Double-clicking enters the command for you. Option-double-clicking will output a "cd" command to go to the directory you were in when it was last run.

##### Command Completion
iTerm2 will present command completion suggestions automatically when **View&gt;Auto Command Completion** is selected.

#### Recent Directories
With shell integration, iTerm2 will remember which directories you have used recently. The list of preferred directories is stored separately for each username+hostname combination. It is sorted by "frecency". There are two places it is exposed in the UI:

##### Recent Directories popup
You can view and search your recently and frequently used directories in **Session&gt;Open Recent Directories...** (Cmd-Opt-/).

##### Toolbelt
A **Recent Directories** tool may be added to the toolbelt by selecting **Toolbelt&gt;Recent Directories**.
<img src="/images/DirectoriesTool.png" style='border:1px solid #aaa'>

Double-clicking a directory will type its path for you into the current terminal. Option-double-click will enter a "cd" command for you. You can also right-click on a directory to toggle its "starred" status. A starred directory will always appear at the bottom of the list so it is easy to find.

#### Automatic Profile Switching
Please see the documentation at <a href="/automatic-profile-switching.html">Automatic Profile Switching</a>.

#### Shell Integration for root
If you'd like to be able to use shell integration as root, you have two
options. The first option, presuming you use bash, is to become root with `sudo
-s` (which loads your `.bashrc` as root) and add this to your `.bashrc`:

<pre>
test $(whoami) == root && source "${HOME}/.iterm2_shell_integration.bash"
</pre>

The alternative is to use Triggers to emulate shell integration as described above.

### Limitations

Shell integration loads inside tmux, including on a host you ssh to from a tmux pane. It works well with tmux integration (`tmux -CC`), which passes its escape codes on to iTerm2, so marks, the current directory and host, and the git status work in tmux integration panes. The regular tmux UI discards them, so they have no effect there.

Shell integration skips itself in GNU screen. It decides by `$TERM`: inside tmux (`$TMUX` is set, or `$TERM` begins with `tmux` or is `screen-256color`) it loads, and for other `screen` terminal types it doesn't. To make it load anyway, add this to your login script before loading shell integration:

<pre>
export ITERM_ENABLE_SHELL_INTEGRATION_WITH_TMUX=1
</pre>

#### A Note on SCP
iTerm2 can do uploads and downloads with scp as described above. There are a few things you should know.

iTerm2 links in libssh2, and does not shell out to scp. It respects /etc/known_hosts and ~/.ssh/known_hosts, and will update the latter file appropriately. Host fingerprints are verified, and host key prompts show SHA256 fingerprints, the same form ssh prints. RSA keys work only with servers that support RSA signatures with SHA-2 (roughly, servers from 2016 and later). Password, keyboard-interactive, and public-key authentication are supported. Private keys by default come from ~/.ssh/id_rsa, id_dsa, id_ed25519, or id_ecdsa, and may be encrypted with an optional passphrase.

iTerm2 respects ssh_config files, but only a subset of the commands are understood:

  * Host
  * HostName
  * User
  * Port
  * IdentityFile

Settings pulled from ssh_config override the hostname and user name provided by shell integration. The shell integration-provided host name is used as the text against which **Host** patterns are matched.

The following files are parsed as ssh_config files, in order of priority:

  * ~/Library/Application Support/iTerm/ssh_config
  * ~/.ssh/config
  * /etc/ssh_config

If you have trouble, see <a href="https://gitlab.com/gnachman/iterm2/-/wikis/scp-not-connecting">SCP Not Connecting</a> on the wiki.

If you use SSH Integration then file transfer happens over the SSH Integration framing protocol rather than by using scp. This is generally more reliable because it doesn't require opening a new connection.

<a name="ssh-integration"></a>
### SSH Integration

SSH Integration is an alternative to plain `ssh` that keeps a channel open between iTerm2 and the remote host. You use it by setting a profile's *Command* to `SSH` (see <a href="documentation-preferences-profiles-general.html">Profiles > General</a>), or by running the <a href="documentation-utilities.html#it2ssh">`it2ssh`</a> utility in place of `ssh`. For more details, see <a href="https://gitlab.com/gnachman/iterm2/-/wikis/SSH-Integration">SSH Integration</a> on the wiki.

SSH Integration runs the `ssh` command through your login shell, so your dotfiles run first and `ssh` sees your exported environment. One benefit is that a custom `SSH_AUTH_SOCK` pointing at an agent that holds your keys is honored.

#### Shell Integration on the Remote Host
SSH Integration can load shell integration on the remote host for you, without installing anything there. `it2ssh` does this by default; run `it2ssh --no-shell-integration` to skip it. An SSH profile follows its *Load shell integration automatically* setting. Shells that can't have it loaded this way (such as tcsh, and the bash 3.2 that comes with macOS) still get the rest of SSH Integration, including `it2`.

#### it2 on the Remote Host
The <a href="documentation-utilities.html#it2-ssh">`it2`</a> command-line tool works on the remote host and controls your local iTerm2, once you allow it. A command that names no session acts on the session it runs in for most `it2` commands. For example, <a href="documentation-utilities.html#it2-clone">`it2 clone`</a> opens a new session on the same host, in the same directory and with the same exported variables and Python virtual environment.

#### File Transfer
**Shell > SSH > Download Files…** and the **Download using SSH Integration** context menu item download files and folders from the remote host. Dropping files into the session uploads them, as described in <a href="#upload-with-scp">Upload with scp</a>.

#### git Status
The git status component of the <a href="documentation-status-bar.html">status bar</a> shows the status of a repository on the remote host by running `git` there, so `git` must be installed on the host. You don't need to set up `it2git`.

#### tmux Integration
When you run `tmux -CC` on a host reached through SSH Integration, iTerm2 knows that every pane is on that host, so the git status component and other features that depend on a session's host work in its panes even without shell integration loaded there. Each pane also knows which program is running in it: the tab shows the job, the Jobs tool lists the pane's processes, and triggers that watch for a program work there.

