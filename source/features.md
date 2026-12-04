---
layout: default
title: Features - iTerm2 - macOS Terminal Replacement
active-state: features
---
iTerm2 has a lot of features. Every conceivable desire a terminal user might have has been foreseen and solved. And these are just the main attractions!

<section class="feature-block">
<a name="split-panes"></a>
### Split Panes
Divide a tab up into multiple panes, each one showing a different session. You can slice vertically and horizontally and create any number of panes in any imaginable arrangement.
<img src="img/screenshots/split_panes.png" class="linkless-image">
Notice how inactive panes are slightly dimmed so it’s easy to see which is active.

</section>
<section class="feature-block">
<a name="hotkey-window"></a>
### Hotkey Window
Register a hotkey that brings iTerm2 to the foreground when you’re in another application. A terminal is always a keypress away. You can choose to have the hotkey open a dedicated window. This gives you an always-available terminal (like Visor, Guake, or Yakuake) at your fingertips.
<img src="img/screenshots/hotkey_window.jpg" class="linkless-image">

</section>
<section class="feature-block">
<a name="tmux-integration"></a>
### tmux Integration
Run `tmux -CC` and your tmux windows become real iTerm2 windows and tabs, and tmux panes become native split panes. Scroll, search, select, and resize with the mouse and the keyboard shortcuts you already know, with no prefix key to remember. Detach, then reattach later from anywhere, even another computer, and your windows come back just as you left them.
<img src="img/screenshots/tmux_integration.png" class="linkless-image">
<a href="documentation-tmux-integration.html">Learn more about tmux Integration</a>

</section>
<section class="feature-block">
<a name="shell-integration"></a>
### Shell Integration
iTerm2 can integrate with your shell so it knows where your shell prompt is, what commands you’re entering, which host you are on, and what your current directory is. This enables all sorts of cool features: you can easily navigate to previous shell prompts with &#8679;&#8984;&uarr; and &#8679;&#8984;&darr;, select a command’s output with a click, see at a glance which commands failed, and get alerted when a long-running command finishes. Your most used directories will be remembered for you. You can auto-complete previously used commands. And much more!
<img src="img/screenshots/shell_integration.png" class="linkless-image">
<a href="documentation-shell-integration.html">Learn more about Shell Integration</a>

</section>
<section class="feature-block">
<a name="claude-code"></a>
### Claude Code Integration
Running several coding agents at once? iTerm2 shows each Claude Code session’s state, such as working, waiting for you, done, or failed, right on its tab and in the Session Status tool, so you can see which one needs you without hunting through tabs. Ask to be notified when an agent’s status changes, such as when it needs your permission or finishes its turn. If a restart ends your conversations, iTerm2 offers to resume each one where it left off. Any program can report its status the same way with the Program Status Protocol.
<img src="img/screenshots/agent_status.png" class="linkless-image">
<a href="claude-code-integration.html">Learn more about the Claude Code Integration</a>

</section>
<section class="feature-block">
<a name="buddy"></a>
### iTerm2 Buddy
iTerm2 Buddy is an iPhone and iPad app that pairs with your Mac. Browse your sessions, watch their output live, and type into them from your phone. Get terminal alerts on your phone, answer iTerm2’s warnings, and chat with AI about what’s happening in your terminal, even when your phone and Mac are on different networks.
<div class="phone-screenshots">
<img src="img/screenshots/buddy_session_list.png" alt="iTerm2 Buddy session list">
<img src="img/screenshots/buddy_live_session.png" alt="A live session in iTerm2 Buddy">
<img src="img/screenshots/buddy_notify.png" alt="Asking iTerm2 Buddy to notify you when a job finishes">
</div>
<a href="documentation-companion.html">Learn more about iTerm2 Buddy</a>

</section>
<section class="feature-block">
<a name="status-bar"></a>
### Status Bar
Add a configurable status bar to any profile. Show your current directory, git branch, hostname, CPU, memory, and network graphs, a clock, or anything you can compute with a script. Drag components into place and choose their colors.
<img src="img/screenshots/status_bar.png" class="linkless-image">
<a href="documentation-status-bar.html">Learn more about the Status Bar</a>

</section>
<section class="feature-block">
<a name="vertical-tabs"></a>
### Vertical Tabs
Put your tabs on the side of the window, where there’s room for more than a title. Rich tab content shows several lines per tab, such as the directory, the running job, and its status. Type in the search field to filter your tabs, and organize them into collapsible tab groups.
<img src="img/screenshots/vertical_tabs.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="composer"></a>
### Composer
Write commands in a real macOS text editor instead of at a shell prompt, or take your time on a long prompt for a coding agent like Claude Code. The composer has syntax highlighting, handles multiple lines with ease, and supports mouse selection and all the native editing shortcuts. Turn on Auto Composer to have it replace your shell’s prompt.
<img src="img/screenshots/composer.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="ssh-integration"></a>
### SSH Integration
Connect with `it2ssh` in place of `ssh` and iTerm2 keeps a channel open to the remote host. Shell integration comes along automatically, with nothing to install on the host. Drag a file onto the window to upload it, right-click a filename to download it, and run iTerm2’s `it2` command on the remote host to control your local iTerm2.
<a href="documentation-shell-integration.html#ssh-integration">Learn more about SSH Integration</a>

</section>
<section class="feature-block">
<a name="python-api"></a>
### Python API
Script iTerm2 in Python. Create windows, tabs, and panes, send text, react to events like a new session or a change of directory, add status bar components, define keyboard shortcuts that run your code, and more. Scripts can run when iTerm2 starts and keep running in the background. For quick jobs from the command line, the `it2` tool does much of the same with no Python needed.

<pre>
import iterm2

async def main(connection):
    app = await iterm2.async_get_app(connection)
    window = app.current_terminal_window
    await window.async_create_tab()
    await window.current_tab.current_session.async_send_text("htop\n")

iterm2.run_until_complete(main)
</pre>
<a href="python-api/">Learn more about the Python API</a>

</section>
<section class="feature-block">
<a name="session-restoration"></a>
### Session Restoration
Your jobs run in long-lived servers, not as children of iTerm2. If iTerm2 crashes or upgrades, your sessions keep running, and when iTerm2 comes back they reappear with their scrollback, still running. You can also save a window arrangement and restore it whenever you like.
<a href="documentation-restoration.html">Learn more about Session Restoration</a>

</section>
<section class="feature-block">
<a name="autocomplete"></a>
### Autocomplete
Just type the start of any word that has ever appeared in your window and then Cmd-; will pop open a window with suggestions. The word you’re looking for is usually on top of the list!
<img src="img/screenshots/autocomplete.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="copy-mode"></a>
### Copy Mode
Use the keyboard to make and modify selections.
<img src="img/screenshots/copy_mode.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="paste-history"></a>
### Paste History
Paste history lets you revisit recently copied or pasted text. You can even opt to have the history saved to disk so it will never be lost.
<img src="img/screenshots/paste_history.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="instant-replace"></a>
### Instant Replay
Instant replay lets you travel back in time to recover text that was erased from the terminal.
<img src="img/screenshots/instant_replay.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="global-search"></a>
### Global Search
Search all your tabs at once with Global Search.
<img src="img/screenshots/global_search.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="tagged-profiles"></a>
### Tagged Profiles
Do you need to store separate configurations for many different hosts? iTerm2 provides a taggable and searchable profiles database so you can easily find the profile you’re looking for.
<img src="img/screenshots/profiles1.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="triggers"></a>
### Triggers
iTerm2 supports user-defined triggers, which are actions that run when text matching a regular expression is received. You can use it to highlight words, automatically respond to prompts, notify you when something important happens, and more.
<img src="img/screenshots/triggers.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="smart-selection"></a>
### Smart Selection
iTerm2 can perform “smart selection” to highlight URLs, email addresses, filenames, and more by recognizing what is under the cursor and choosing how much text to select.

</section>
<section class="feature-block">
<a name="automatic-profile-switching"></a>
### Automatic Profile Switching
Using the Shell Integration feature, you can have iTerm2 switch profiles depending on what you’re doing. For example, you can define a profile that’s always used when you ssh to some hostname. Or when your username is root. Or even when you’re in a particular directory.
<img src="img/screenshots/automatic_profile_switching.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="inline-images"></a>
### Inline Images
iTerm2 has a custom escape sequence to display images right in the terminal. Even animated GIFs!
<img src="img/screenshots/inline_images.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="timestamps"></a>
### Timestamps
You can see the last-modified time of every line in the terminal. It’s useful to know how long a job took to complete, if the data you’re looking at is fresh, or to try to piece together what you were doing before leaving for the weekend.
<img src="img/screenshots/timestamps.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="password-manager"></a>
### Password Manager
Do you find yourself typing your password over and over again? Do you need to remember a bunch of passwords? Use iTerm2’s built-in password manager. It stores your data securely encrypted in macOS’s keychain, protected by your user account’s password. iTerm2 includes a safety mechanism that ensures your password only gets entered at a password prompt.
<img src="img/screenshots/password_manager.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="advanced-paste"></a>
### Advanced Paste
With the Advanced Paste feature you can edit text before pasting it, convert it to base64, transform special characters, and more.
<img src="img/screenshots/advanced_paste.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="annotations"></a>
### Annotations
You can select text in your terminal and add an *annotation* to it in iTerm2. If you’re puzzling through a big log file, it’s useful to mark it up with what you’ve learned. Working through a disassembly? Make notes about what each register does. Free your mind!
<img src="img/screenshots/annotations.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="badges"></a>
### Badges
You can put a *badge* in the top right of your terminal showing information about the current session. It can show your username, hostname, or even custom data like the current git branch.
<img src="img/screenshots/badges.png" class="linkless-image">

</section>
<section class="feature-block">
<a name="captured-output"></a>
### Captured Output
Use iTerm2 as your IDE. When you build a big project, you used to have to pore over its output to find warnings and errors. No more! With the *captured output* feature, iTerm2 finds those messages (based on regular expressions you define) and shows them in the toolbelt. You can navigate right to each message. A double-click will run a coprocess of your choice, which can (for example) open the file in your favorite editor right to the line with the error.
<img src="img/screenshots/captured_output.png" class="linkless-image">

</section>

<script src="/js/feature-lightbox.js"></script>
