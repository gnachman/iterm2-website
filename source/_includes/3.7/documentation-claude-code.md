The Claude Code integration connects Anthropic's Claude Code CLI with iTerm2. Once you set it up, iTerm2 shows each Claude session's state (such as working, waiting, or done) on its tab and in the Session Status tool, and a ready-made [Workgroup](documentation-workgroups.html) puts your Claude conversation, a diff viewer, and a code-review session a single click apart.

The integration is optional, and you can undo it as easily as you install it. It lists everything it changes up front, and **iTerm2 > Uninstall Claude Code Integration** reverses all of it.

## Requirements

You need the Claude Code CLI installed and runnable as `claude`. The integration uses iTerm2's Python API to convey each session's status to iTerm2 and to add Code Review findings to the Workgroup's shared [Clippings](documentation-clippings.html) panel, so the installer offers to turn the Python API on if it is not already on.

## Installing

Select **iTerm2 > Install Claude Code Integration** to open the setup window. It opens with a summary of everything it will change, and walks you through the steps one at a time. Each step is optional except enabling the Python API.

<img src="/images/claude-code/ClaudeCode-Setup-Overview.png">

The installer performs the following actions:

- Enables the Python API.
- Adds hooks to `~/.claude/settings.json` that report status updates to iTerm2.
- If you opened the installer from a session on a host reached through [SSH Integration](documentation-shell-integration.html#ssh-integration), adds the same hooks to Claude Code's settings on that host.
- Shows the toolbelt and enables the Session Status tool.
- Adds a Claude Code Workgroup to iTerm2's settings.
- Adds **Enter/Exit Workgroup** triggers to the profiles you pick.

#### Enable Python API
The integration relies on it to convey Claude's status to iTerm2 and to share Code Review findings through the Clippings panel, so setup can't continue until you enable it. macOS asks you to confirm before the API turns on.

<img src="/images/claude-code/ClaudeCode-Setup-PythonAPI.png">
<img src="/images/claude-code/ClaudeCode-Setup-PythonAPI-Confirm.png">

#### Install Hook
Adds hooks to your Claude Code settings (`~/.claude/settings.json`) that run automatically as Claude works. The hook is what lets iTerm2 detect Claude's state (working, waiting, done, and so on) and show it in the Session Status tool. Each hook runs `it2 handle-agent-hook`, using a copy of `it2` at a stable location inside iTerm2's configuration directory, so upgrading or moving iTerm2 does not break it. Installs made by older versions of iTerm2 ran a program called `cc-status` instead; they keep working, and reinstalling updates them to the new command.

If you set `CLAUDE_CONFIG_DIR` to keep Claude Code's settings somewhere else, the hook goes in the `settings.json` in that directory. iTerm2 reads the variable from the shell your profile starts. When that could give a different answer than your login shell (for example, a profile that runs a different shell or a custom command), the installer shows the candidates and asks **Which Settings Location Should the Claude Code Hook Be Installed In?**

<img src="/images/claude-code/ClaudeCode-Setup-Hook.png">

#### Install on Remote Host
This step appears only when you open the installer from a session on a host reached through [SSH Integration](documentation-shell-integration.html#ssh-integration), including a tmux Integration pane on such a host, and the installer starts at it. It adds the hook to Claude Code's settings on that host, so Claude Code running there reports its status too. The hook there runs the `it2` command that SSH Integration keeps up to date on the host, so the host's login shell must be one SSH Integration supports (zsh, bash, fish, or xonsh). If the host is this Mac, the installer says so and leaves it to the Install Hook step.

The hook reports Claude's status through the iTerm2 API, so the installer asks whether to **Always Allow** the host to use it or to **Ask Each Connection**. Always allowing a host means any program running as you on that host can see and control your terminal sessions without asking. You can change this later in **Settings > General > Magic**: click **Manage Permissions…** and use the **API Access over SSH** tab.

#### Show Toolbelt
Shows the toolbelt (on the right side of the window) and enables the Session Status tool. You can toggle the toolbelt at any time from **View > Toolbelt > Show Toolbelt** or with `⌘⇧B`.

<img src="/images/claude-code/ClaudeCode-Setup-Toolbelt.png">

#### Install Workgroup
Adds the Claude Code Workgroup to your settings. See [The Claude Code Workgroup](#the-claude-code-workgroup) below. You can customize the layout afterward in **Settings > Arrangements > Workgroups**.

<img src="/images/claude-code/ClaudeCode-Setup-Workgroup.png">

#### Auto-Enter Workgroup
Lets you pick the terminal profiles you run `claude` in. iTerm2 adds triggers to each one so it enters the Workgroup automatically when `claude` starts and exits when the main session's `claude` stops. This step is optional; you can always enter the Workgroup by hand from **Shell > Workgroups > Claude Code**. For how these triggers behave at runtime, see [Entering the Workgroup Automatically](#entering-the-workgroup-automatically) below.

<img src="/images/claude-code/ClaudeCode-Setup-AutoEnter.png">
<img src="/images/claude-code/ClaudeCode-Setup-ProfilePicker.png">

## Session Status

The [Session Status](documentation-session-status.html) tool in the toolbelt lists your sessions with the status each one reports. Show it with **View > Toolbelt > Session Status** (the installer does this for you). Each Claude session shows a colored dot and a label for its state, on its tab and in the tool:

- **working** (orange) while Claude is running a prompt or a tool.
- **waiting** (blue) when Claude needs your input, for example to approve a permission request.
- **done** (green) when Claude has finished a turn and you haven't looked at the result yet. Pressing a key in the session turns it **idle**.
- **background** (purple) when Claude's turn is over, so it is ready for your next message, but background agents or background commands it started are still running. The detail line says how many.
- **error** (red) when the turn ended in an error, such as one from Anthropic's API.
- **idle** (green dot, gray label) when there is nothing new, for example once you have seen a finished turn’s result.

<img src="/images/claude-code/ClaudeCode-SessionStatus.png">

A row may also show a short detail line, such as the tool a permission request is for or a snippet of Claude's last message. The tool sorts sessions by priority, so the ones that need attention rise to the top. Click a row to jump to that session.

Recent versions of Claude Code report their own status to iTerm2 with the Program Status Protocol (OSC 7501), even without the integration. When those reports arrive, the tab follows them, and the integration's hook adds what they leave out: the **background** status and Claude's last message when a turn is done. When Claude Code doesn't send them, the hook reports the whole status by itself.

Claude Code sessions running in [tmux Integration](documentation-tmux-integration.html) panes are listed too, whether the tmux server is on this Mac or on a host reached through SSH Integration. A Claude Code running in a plain tmux session (one not using tmux Integration) does not report its status.

The same hook program can report the status of OpenAI's Codex CLI. There is no installer for Codex: you add the hooks to Codex's `hooks.json` yourself and pass `--agent codex` to `it2 handle-agent-hook`. See [Session Status](documentation-session-status.html) for details.

<a name="the-claude-code-workgroup"></a>
## The Claude Code Workgroup

A Workgroup defines how to build a set of related sessions from a single one. Entering the Claude Code Workgroup creates two Peers alongside your main Claude session:

- **Chat** is your main Claude conversation.
- **Diff** shows a side-by-side view of your working-tree changes.
- **Code Review** is a dedicated session for reviewing changes. When you start a review, Claude Code adds its findings to the Workgroup's [Clippings](documentation-clippings.html) panel, and withdraws any it no longer stands by. A model picker in its toolbar chooses which Claude model the next review uses. See [Code Review](documentation-workgroups.html#code-review) in the Workgroups documentation.

Switch between the Peers with one click using the Workgroup's toolbar, and customize the whole layout (commands, toolbar items, additional Peers) in **Settings > Arrangements > Workgroups**. Workgroups are a general iTerm2 feature; the Claude Code Workgroup is just a preset the installer adds as ordinary, editable settings. To learn what else Workgroups can do, see the [Workgroups documentation](documentation-workgroups.html).

<a name="entering-the-workgroup-automatically"></a>
## Entering the Workgroup Automatically

If you installed the Auto-Enter Workgroup triggers, iTerm2 enters the Workgroup for you whenever `claude` starts in one of the profiles you chose, and exits it when the main session's `claude` stops. The triggers filter on the `claude` job, so they don't fire for anything else. The Exit trigger is leader-only: only the main (leader) session's `claude` ending tears the Workgroup down, so ending or reloading `claude` in a Peer like the Diff or Code Review session leaves the rest of the Workgroup intact.

To enter the Workgroup by hand at any time, use **Shell > Workgroups > Claude Code**. To leave it, use **Shell > Workgroups > Exit Workgroup**.

## Trying It Out First

When Claude Code is running in a session and you have not set up the integration yet, iTerm2 offers a one-time banner: “Claude Code is running. Want to try the Claude Code integration?” Click **Try It Now** to enter the Workgroup on the spot (the entry is temporary and ends when Claude stops). If the hook isn’t installed and working in the settings directory that session’s Claude Code reads, Try It Now also opens the setup window so you can install it. Click **Don't Show Again** to dismiss the offer for good. Installing the integration from the menu makes the Workgroup permanent.

<img src="/images/claude-code/ClaudeCode-TryItBanner.png">

## Repairing a Broken Installation

Claude Code occasionally rewrites `~/.claude/settings.json` and can drop iTerm2's hook. If that happens after you have set the integration up, iTerm2 notices the next time Claude runs and offers to reinstall the hook so the status indicators keep working. Choose **Reinstall** to reopen the setup window, or **Not Now** to dismiss. You can also reinstall at any time from **iTerm2 > Reinstall Claude Code Integration**.

The same check runs for Claude Code on a host reached through SSH Integration. If the hook there is broken, iTerm2 offers to reinstall it; if it was never installed there, iTerm2 offers to install it. Either way, the setup window opens at the Install on Remote Host step.

## Uninstalling

Select **iTerm2 > Uninstall Claude Code Integration**. This removes iTerm2's hook from `~/.claude/settings.json` (or the settings file in `CLAUDE_CONFIG_DIR`), the Claude Code Workgroup from your settings, and the Enter/Exit Workgroup triggers from every profile.

It also removes the hook from Claude Code's settings on every host you are connected to through SSH Integration at the time. Hosts that aren't connected keep their hook; connect to one and uninstall again to remove it there. For a host that is always allowed to use the iTerm2 API, iTerm2 asks whether to stop allowing it too, since other uses of `it2` there may rely on it.

If a hook command in the settings file refers to iTerm2's hook but also runs other programs, Uninstall leaves it in place and lists it so you can edit the file by hand.

If the Python API is enabled, iTerm2 asks whether to leave it on, since other scripts or integrations may now depend on it. You can reinstall the integration any time from **iTerm2 > Install Claude Code Integration**.
