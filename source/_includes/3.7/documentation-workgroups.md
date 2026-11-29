A Workgroup is a set of related sessions that iTerm2 builds from a single one. You define the layout once; *entering* the Workgroup spawns all of its sessions at once, and *exiting* it closes them again and leaves your original (main) session running. Each session can run its own command and carry its own toolbar.

Workgroups grew out of a specific problem. Running a coding assistant like [Claude Code](claude-code-integration.html), I wanted two companion sessions beside it: one showing a live diff of my changes, and one for code review. Setting that up by hand every time, splitting panes or juggling tabs and keeping them together as you work, is clumsy. A Workgroup lets you define that layout once and summon the whole set on demand (or automatically, with a trigger). The related sessions always travel with your main one and stay a keystroke away.

<img src="/images/workgroups/Workgroups-Hero.png">

<a name="peers-are-the-key-idea"></a>
## Peers are the key idea

The one concept to understand first is the **Peer**, because it does not behave like a tab.

Peers are several sessions that share a *single pane*, as though they were tabs living inside that one pane. Only one Peer is visible at a time; you switch among them in place, instantly, without opening a new tab or disturbing any other pane. That is the whole point: your diff and code-review sessions stay one keystroke away in the exact same spot, instead of scattered across the tab bar.

The main session and its Peers occupy the same pane and share one toolbar. That toolbar has a row of buttons, one per Peer, for switching among them.

<img src="/images/workgroups/Workgroups-PeerSwitcher.png">

Peers are not macOS tabs and not the Workgroup's own Tabs (described below). If you press `⌘T`, you get an ordinary new tab that is *not* part of the Workgroup. Peers are added when you define the Workgroup, not on the fly.

## How a Workgroup is Built

Every Workgroup has one **main session**: the session you are in when you enter the Workgroup. To it you can add any number of related sessions of three kinds:

#### Peers
Multiple sessions sharing one pane, switched in place (see above). Peers are the heart of the feature. Each Peer has a name, which labels its switch button.

#### Splits
An independent pane that sits alongside its parent. You choose its orientation (vertical or horizontal), which side it goes on, and how much of the parent's area it takes.

#### Tabs
A new tab that opens when you enter the Workgroup. Like splits, each tab is an independent session with its own toolbar.

## Entering and Leaving a Workgroup

To enter a Workgroup by hand, choose it from **Shell > Workgroups**. Entering spawns the Workgroup's Peers, splits, and tabs and wires up the toolbars. The session you were in becomes the main session.

The Workgroup you are currently in is marked with a checkmark in this menu, so you can always tell which one is active.

<img src="/images/workgroups/Workgroups-ShellMenu.png">

To leave, select **Shell > Workgroups > Exit Workgroup**. This closes the sessions the Workgroup created and returns the main session to its normal toolbar. The main session itself keeps running.

You can also enter and exit automatically using triggers (see [Automatic Entry with Triggers](#automatic-entry-with-triggers) below).

## Switching Between Peers

When a Workgroup has Peers, its toolbar shows a Peer switcher: a row of buttons, one per Peer. **Click a Peer's button to switch to it.** If you prefer the keyboard:

- `⌥⇧⌘1` through `⌥⇧⌘8` activate the first eight Peers (`⌥⇧⌘9` activates the last Peer when there are nine or more).
- **Window > Select Split Pane > Previous Peer** (`⌥⌘[`) and **Next Peer** (`⌥⌘]`) step through the Peers in order.

Each Peer can also define its own custom shortcut in place of the default.

<a name="remote-and-tmux"></a>
## Workgroups on Remote Hosts and in tmux

When the main session is on a host reached through [SSH Integration](documentation-shell-integration.html#ssh-integration), the Workgroup's other sessions run on that host too, since that's where the files a diff or a code review looks at are. Each one connects the way the main session did and starts in the main session's directory. Its command runs under `/bin/sh` with the `PATH` your login shell sets up there, so programs installed in your home directory (such as `claude`) are found.

When the main session is a [tmux Integration](documentation-tmux-integration.html) pane and the tmux server is version 3.2 or later, the Workgroup lives on the tmux server. Its splits and tabs are tmux panes and windows, and its Peers are tmux panes that wait in hidden tmux windows until you switch to them. Because everything is on the server, the Workgroup survives detaching. When you attach again, from this Mac or another one, iTerm2 picks it back up using a Workgroup from your settings with the same layout. If more than one of your Workgroups matches, it asks which to use; if none does, it tells you, and the panes are shown as ordinary panes. When programs from a Workgroup are left running in hidden tmux windows that no tab here can show, iTerm2 offers to **Open in Tabs** or **Stop Them**. With an older tmux, the Workgroup's sessions are created on this Mac as usual.

## Toolbars

Every session in a Workgroup, the main session and its Peers, splits, and tabs alike, has its own toolbar, and that toolbar can hold tools specific to that session's purpose. A session's toolbar always shows its name automatically. You build each session's toolbar from these items:

#### Peer Mode Switcher
The row of buttons, one per Peer, for switching between them (shown [above](#peers-are-the-key-idea)). It only appears on Peer toolbars.

#### Git Status
Shows the working directory's current git status and updates it live. While it shows a branch name (not during a rebase or similar), right-click it and choose **Copy** to copy the name, or drag it into a text field to paste it, or onto the Finder to make a text clipping.

<img src="/images/workgroups/Workgroups-Toolbar-GitStatus.png">

#### Changed File Selector
A popup of the files that have changed. Picking one runs that session's per-file command, for example to show the diff of just that file.

<img src="/images/workgroups/Workgroups-Toolbar-ChangedFiles.png">

#### Git Base Selector
Chooses the git revision to diff against. It defaults to `HEAD`, and commands can read the chosen value as the `gitBase` variable.

<img src="/images/workgroups/Workgroups-Toolbar-GitBase.png">

#### Navigation Buttons
Back and forward buttons for stepping through the changed-file list. Each has an optional keyboard shortcut.

<img src="/images/workgroups/Workgroups-Toolbar-Navigation.png">

#### Reload
A standalone reload button, with an optional keyboard shortcut.

<img src="/images/workgroups/Workgroups-Toolbar-Reload.png">

#### Auto-Send Clippings When Idle
A toggle offered on Code Review sessions (off by default). When on, the review session's [Clippings](documentation-clippings.html) are sent to the Workgroup's main session each time the review session goes idle.

<img src="/images/workgroups/Workgroups-Toolbar-AutoSendClippings.png">

#### Auto-Request Review When Idle
A toggle offered on the main session (off by default). When on, a review is automatically requested from the Workgroup's code-review session each time the main session goes idle. It requires the Workgroup to have exactly one code-review session.

<img src="/images/workgroups/Workgroups-Toolbar-AutoRequestReview.png">

<a name="code-review-model"></a>
#### Code Review Model
A combo box, offered on Code Review sessions, that chooses the model the next review uses. Pick **default** (whatever model `claude` would use on its own), **fable**, **opus**, **sonnet**, or **haiku**, or type any model name; names you type are remembered in the menu. The choice applies the next time a review starts. Click the star beside it to make the shown model the one Code Review sessions start with in new Workgroups; click a filled star to go back to Claude's default model. The model reaches the review's command through the `codeReviewModelFlag` variable (see [Variables](#variables)), so a custom review command needs `\(codeReviewModelFlag)` for the picker to have any effect.

#### AI Usage
A gauge showing how much of your Claude subscription's weekly usage limits you have used, as progress bars with percentages: one for all models, plus one for each model-specific weekly limit Claude Code reports. Hover over it for details such as when the limit resets. It gets the numbers by running the Claude Code command-line tool (`claude -p /usage`), which can take several seconds, so `claude` must be installed and signed in to a Claude subscription. If it can't get your usage, it says why (for example, that Claude Code took too long to report it); click it for details. This item has three settings:

- **Provider**: whose usage to show. Anthropic (Claude Code) is the only choice.
- **Command**: leave this empty to use the script bundled with iTerm2, or enter your own command. A custom command must print JSON in the same form as the bundled script, for example `{"bars":[{"label":"Week","short":"W","fraction":0.25,"detail":"resets Monday"}],"error":null}`: one bar per entry in `bars`, with `fraction` from 0 to 1, or an empty `bars` and a human-readable `error`.
- **Every (sec)**: how often to refresh. The default is 60 seconds and the minimum is 5. A command that runs longer than 40 seconds is stopped.

#### Spacer
Flexible whitespace for arranging the other items.

## Session Modes

Each session in a Workgroup runs in one of three modes:

#### Regular
Runs its command immediately when you enter the Workgroup. This is the default.

#### Diff
Waits until there are pending changes in the working directory before running its command. This avoids launching a diff tool against a clean tree. As soon as changes appear, the command runs.

#### Code Review
Shows a prompt overlay before the command runs. You type a free-form instruction (or pick a saved one from the Prompts menu) and click **Start**. iTerm2 exposes the text you enter to the command as the `codeReviewPrompt` variable, so the session can pass it to whatever program it launches. See [Code Review](#code-review) below for how the Claude Code Workgroup uses it.

<a name="code-review"></a>
## Code Review

The Code Review Peer in the Claude Code Workgroup and the **Coding Agent + Diff + Code Review** preset runs this command when you click **Start**:

<pre>claude \(codeReviewModelFlag) \(codeReviewPrompt) --append-system-prompt-file '\(codeReviewSystemPromptFile)' --settings '\(codeReviewSettingsFile)'</pre>

Your instruction is Claude's prompt. A reusable system prompt that shapes how the review is conducted is appended to Claude's own; you can edit it in **Settings > General > AI > Prompts > Code Review System Prompt**. iTerm2 writes it to a file when the review starts and passes the file's path as `codeReviewSystemPromptFile`. `codeReviewSettingsFile` is a small Claude Code settings file that lets Claude add and delete Clippings without asking for permission each time. `codeReviewModelFlag` comes from the [Code Review Model](#code-review-model) toolbar item.

The system prompt tells Claude to report its findings with `it2 session add-clipping`, so they appear in the [Clippings](documentation-clippings.html) panel, which every session in the Workgroup shares. This is how you pass comments from the review to a coding-assistant session: the review adds its findings as Clippings, and the other sessions in the Workgroup see the same panel. With **Auto-Send Clippings When Idle** on, they are sent to the main session for you. At the start of each review, Claude archives the previous review's Clippings. `add-clipping` prints each new Clipping's ID, and if Claude later decides a finding was wrong, a duplicate, or already fixed, it withdraws it with `it2 session delete-clipping`. See [it2](documentation-utilities.html) for these commands.

Reviews work in tmux Integration panes and on hosts reached through SSH Integration. If you customized the Code Review system prompt in an earlier version, your copy may run `it2` in a way that doesn't work there. In that case, the next time a review starts, iTerm2 offers to update it. If your prompt is an unchanged copy of an older default, **Update Prompt** replaces it with the current default, which then stays up to date. If you edited it, iTerm2 shows exactly which lines it would change (only the `it2` commands) and leaves the rest of your prompt as you wrote it. **Keep My Prompt** leaves it alone, and iTerm2 won't ask again about that prompt.

## Configuring Workgroups

Open **Settings > Arrangements > Workgroups**. The left side lists your Workgroups; use `+` and `-` to add or remove them, and the **Add Preset** popup to start from a built-in template (see [Presets](#presets)).

Select a Workgroup to edit it in the middle, where its sessions appear as the buttons above a layout preview. Select a session to configure it on the right. The settings available depend on the session: the main session has only a name, shortcut, and toolbar items (its command is whatever you were already running when you entered), while an added Peer also has a profile, mode, and command.

*The main session, here named “Chat”.*
<img src="/images/workgroups/Workgroups-Settings-Regular.png">

*A Diff-mode Peer. Because its toolbar includes the Changed File Selector, it also gets a File command.*
<img src="/images/workgroups/Workgroups-Settings-Diff.png">

*A Code Review Peer, whose command passes `\(codeReviewPrompt)` to Claude.*
<img src="/images/workgroups/Workgroups-Settings-CodeReview.png">

The settings a session can have are:

- **Profile**: which iTerm2 profile the session uses.
- **Mode**: Regular, Diff, or Code Review.
- **Command**: the command to run (for terminal sessions), or a starting **URL** for browser sessions.
- **File command**: the command that runs when you pick a file in the Changed File Selector. It can interpolate the picked file and the git base. This setting appears only when the session's toolbar includes the Changed File Selector.
- **Name** and **Shortcut** (Peers only): the label that appears on the Peer's switch button and an optional custom keyboard shortcut.
- For splits: **orientation**, **side**, and the fraction of the parent the split occupies.

This is also the only place you add or remove sessions in a Workgroup. Membership is fixed by the definition, so `⌘T` and `⌘W` do not add to or subtract from the group; edit it here instead.

Workgroups you create from a preset are ordinary, fully editable settings; the presets are just starting points.

<a name="presets"></a>
## Presets

Two built-in presets appear in the **Add Preset** popup:

- **Coding Agent + Diff**: a main session plus a Diff Peer that shows `git diff` of your changes and lets you drill into individual files.
- **Coding Agent + Diff + Code Review**: the same, plus a Code Review Peer that prompts you for a review request and runs a coding agent against it.

<a name="variables"></a>
## Variables

Commands and file commands support iTerm2's [interpolated string](documentation-scripting-fundamentals.html) syntax, `\(name)`. The [variables](documentation-variables.html) most useful in Workgroups are:

- `\(gitBase)`: the revision you choose in the Git Base Selector (default `HEAD`).
- `\(file)`: the file you pick in the Changed File Selector, for use in a session's file command.
- `\(codeReviewPrompt)`: the text you enter in a Code Review session's prompt overlay, quoted for the shell.
- `\(codeReviewModelFlag)`: `--model` followed by the model chosen in the Code Review Model toolbar item, quoted for the shell, or empty when it's set to **default**.
- `\(codeReviewSystemPromptFile)`: the path of a file holding the system prompt from **Settings > General > AI > Prompts > Code Review System Prompt**.
- `\(codeReviewSettingsFile)`: the path of the Claude Code settings file that lets a review add and delete Clippings without asking.

iTerm2 shell-escapes file and git-base values before substitution, so names with spaces or special characters are safe.

<a name="automatic-entry-with-triggers"></a>
## Automatic Entry with Triggers

Two [triggers](documentation-triggers.html) let a Workgroup come and go on its own:

- **Enter Workgroup…** enters a Workgroup you choose when its condition matches.
- **Exit Workgroup** leaves the current Workgroup.

In terminal profiles these fire on matching output or on session events such as a job starting or ending; in browser profiles they fire on a URL matching a regular expression. This is how the [Claude Code integration](claude-code-integration.html) auto-enters its Workgroup: an Enter Workgroup trigger fires when the `claude` job starts, and an Exit Workgroup trigger fires when it ends. Re-entering a Workgroup you are already in does nothing, so the triggers are safe to fire repeatedly.

*A Job Started trigger set to Enter Workgroup “Claude Code” when the `claude` job begins.*
<img src="/images/workgroups/Workgroups-Trigger-JobStarted.png">

*A Job Ended trigger set to Exit Workgroup when `claude` ends. “Only on the workgroup leader” makes only the main session's exit tear the Workgroup down.*
<img src="/images/workgroups/Workgroups-Trigger-JobEnded.png">

For a concrete, ready-made example of Workgroups in action, see the [Claude Code integration](claude-code-integration.html).
