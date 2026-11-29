A session can report a *status*: a short bit of state that iTerm2 surfaces on the session's tab as a custom subtitle, a colored dot indicator, and a subtitle color. Status lets you see at a glance which of your sessions is working, which is waiting for you, which finished while you were away, and which is idle, without switching to each one.

Status is most useful when you run many long-lived sessions at once, such as several coding agents. The [Claude Code integration](claude-code-integration.html) uses Session Status to show, tab by tab, whether Claude is thinking, waiting for your input, or done, and the same mechanism can follow Codex CLI. Any program can report its own status with the [Program Status Protocol](#program-status-protocol).

## Statuses

A status is free-form text, but iTerm2 and the programs that integrate with it use a common vocabulary. The Claude Code integration, Codex CLI hooks, and the Program Status Protocol all write these statuses with these colors:

<table>
<thead>
<tr><th>Status</th><th>Color</th><th>Meaning</th></tr>
</thead>
<tbody>
<tr><td>waiting</td><td>Blue</td><td>The program is blocked until you do something, such as approve an action or answer a question.</td></tr>
<tr><td>done</td><td>Green</td><td>The program finished its work and you haven't looked at the result yet.</td></tr>
<tr><td>error</td><td>Red</td><td>The program's work failed and you haven't looked at the result yet.</td></tr>
<tr><td>working</td><td>Orange</td><td>The program is busy.</td></tr>
<tr><td>background</td><td>Purple</td><td>The program's turn is over and it will take input, but agents or commands it started are still running in the background.</td></tr>
<tr><td>idle</td><td>Green dot, gray text</td><td>Nothing needs you.</td></tr>
</tbody>
</table>

“done” and “error” mean a result is waiting for you. Pressing a key in the session marks it as seen: a status of exactly “done” or “error” (in any case) becomes “idle”, keeping its detail text. This applies no matter how the status was set.

The current status text is also available in the session's `status` [variable](documentation-variables.html), so you can show it in a badge, a title, or a status bar component. The global variables `iterm2.workingSessionCount` and `iterm2.waitingSessionCount` count the sessions that are working (or in the background) and waiting.

## Setting a Session's Status

There are several ways to set a session's status. They all write the same status, so whichever wrote last is what the tab shows.

<a name="program-status-protocol"></a>
#### Program Status Protocol (OSC 7501)

A program can report what it is doing with the `OSC 7501` control sequence. Instead of choosing text and colors itself, the program reports a *state* (`idle`, `working`, `blocked`, `done`, or `error`), optionally with a message and a progress percentage, and iTerm2 decides how to show it. For example:

    printf '\e]7501;state=working:progress=40\a'

iTerm2 maps the states to the statuses above (`blocked` is shown as “waiting”) and draws the progress on the tab's progress indicator. A program that is blocked can say why with `kind=permission`, `kind=question`, or `kind=auth`, which iTerm2 shows as “Waiting for approval”, “Waiting for an answer”, or “Waiting for login” when there is no message.

A program can also report on several tasks at once by giving each report an `id`. iTerm2 keeps one record per id, and the tab shows the most urgent one: blocked first, then error, done, working, and idle, with the most recent report winning a tie. When a session has more than one record, the [Session Status tool](#the-session-status-tool) lists them under the session's row, and each task that changes to a status you've asked to be notified about posts its own notification.

A report can also carry `app=`, the program's name, which labels the program's row in the Session Status tool, and `title=`, a base64-encoded name for a task, which labels that task's row and is shown before its message in the detail text.

Records for a program that is working, blocked, or idle go away when the program exits or a new shell prompt begins. Done and error records stay until you press a key in the session, which turns them idle. A program can remove records itself with `state=clear`: with an `id` it removes that task and the tasks beneath it, and without one it removes them all.

See [Proprietary Escape Codes](documentation-escape-codes.html#program-status-protocol) for the full syntax.

#### OSC 21337

A program running in a session can also set the status text and colors directly with the `OSC 21337` control sequence. The payload is a list of `key=value` pairs separated by semicolons:

    OSC 21337 ; status=[text] ; indicator=[color] ; status-color=[color] ; detail=[text] ST

The keys are:

- `status`: the subtitle text (for example, `working` or `waiting`).
- `indicator`: the color of the dot shown on the tab.
- `status-color`: the color of the subtitle text.
- `detail`: optional extra text shown alongside the status in the [Session Status tool](#the-session-status-tool) and the Cockpit.
- `expires-on`: makes the status end by itself. The only value is `progress-end`; see below.
- `then-status`, `then-indicator`, `then-status-color`, and `then-detail`: what to show when a status with `expires-on` ends.

Colors use xterm's format: either `#RRGGBB` or `rgb:RR/GG/BB`. Set any key to an empty value to clear it, and unknown keys are ignored. To include a literal semicolon or backslash in a value, escape it as `\;` or `\\`. For example, to mark a session as working with an orange dot:

    printf '\e]21337;status=working;indicator=#ff9500\a'

And to clear everything:

    printf '\e]21337;status=;indicator=;status-color=\a'

A status can say when it stops being true, so it doesn't outlive a program that was stopped partway through. With `expires-on=progress-end`, the status ends about three seconds after a progress indicator (`OSC 9;4`) that was running in the session stops, unless the program sets a new status first. It is then replaced by the `then-` fields, or cleared if there are none. For example:

    printf '\e]21337;status=working;indicator=#ff9500;expires-on=progress-end;then-status=idle\a'

See [Proprietary Escape Codes](documentation-escape-codes.html) for the conventions used above.

#### The it2 Command Line

The [`it2`](documentation-utilities.html) command-line tool sets the status of a session from a script:

    it2 session set-status --status working --dot-color '#ff9500'

Pass `--session` to choose which session it acts on; without it, it acts on a default session as described in the it2 documentation. The main options are `--status` (the status text), `--dot-color` and `--text-color` (each a `#rrggbb` value), and `--detail` (optional detail text). Pass an empty value to clear a field. `it2 session get-status` prints a session's status. See [Session Status in the it2 documentation](documentation-utilities.html#it2-status) for the rest of the options, including those for expiring a status and drawing a progress indicator.

#### The Set Tab Status Trigger

A [trigger](documentation-triggers.html) can set the status when a session's output matches a regular expression. Add a **Set Tab Status** trigger in **Settings > Profiles > Advanced > Triggers**. It gives you a combo box for the status text (with `Working`, `Waiting`, and `Idle` as suggestions) plus two color wells, one for the dot color and one for the subtitle text color. This is handy for programs that don't set status themselves: match their output and label the tab automatically.

## Claude Code and Codex CLI

With the [Claude Code integration](claude-code-integration.html) installed, Claude Code's hooks report its status: “working” during a turn, “waiting” when it needs permission or an answer, “done” when a turn finishes (with Claude's last message as the detail), “error” when a turn ends with an API error, and “background” when a turn is over while agents or commands it started keep running.

Recent versions of Claude Code also report their own status through the Program Status Protocol. When they do, the tab follows those reports, and the integration's hooks fill in what the reports leave out: the “background” status and Claude's last message when a turn is done. Claude Code doesn't report through the protocol inside tmux, so there the hooks drive the status by themselves. Claude Code sessions in tmux integration panes on this Mac are listed in the Session Status tool like any other session.

Codex CLI runs the same kind of hooks. Point them at `it2 handle-agent-hook --agent codex` and the tab shows Codex's status, including “done”, “error”, and “background”, with a progress indicator through each turn. Codex has no installer yet; see the [Claude Code integration](claude-code-integration.html) page for setup.

<a name="the-session-status-tool"></a>
## The Session Status Tool

The Session Status tool shows the status of every session in a window in one place. Add it with **View > Toolbelt > Session Status** (open the toolbelt first with **View > Toggle Toolbelt** if it isn't showing). Each row lists a session's name, its colored dot, its status text, and a keyboard shortcut that jumps to that session. Click a row to reveal the session it names.

Rows are sorted by priority, so the sessions that need attention rise to the top. The default order is waiting, done, error, working, background, then idle.

A session whose program reports on several tasks through the Program Status Protocol lists up to four of them, most urgent first, beneath its row. If there are more, a final row shows how many more there are; hover over it to see them.

The tool's gear button opens a settings popover with:

- A priority list of patterns. Each pattern is a case-insensitive substring matched against the status text, and patterns near the top sort higher. Drag to reorder, click a pattern to edit it, and use the + and - buttons to add and remove patterns. Turn on **Notify** for a pattern to post a notification whenever a session's status changes to one that matches it.
- **Merge workgroup statuses**: collapse every session in a [Workgroup](documentation-workgroups.html) to a single representative row.
- **Show status on tabs**: turn this off to hide the status on tabs entirely, both the colored dot and the status text. The Session Status tool and the Cockpit still show it.

If you customized the priority list in an earlier version, iTerm2 adds the newer statuses to it where the defaults have them: “done” and “error” just below “waiting” (notifying if your “idle” pattern did), and “background” just below “working”.

To snooze a session, select its row and click the snooze button (the moon icon next to the bell), or right-click the row and choose **Snooze**. A snoozed session moves below a divider at the bottom of the list and is dimmed. It automatically un-snoozes the next time its status changes, so you can quiet a session you're done with and still be shown when something new happens. Click the snooze button again to un-snooze the selected session.

The bell button at the bottom of the tool arms notify-on-status-change. With a row selected it watches that session; with nothing selected it watches the whole window. The next time the target's status changes, iTerm2 shows an alert and disarms the bell. Pressing a key to mark a “done” or “error” result as seen doesn't count as a change.

## Notify on Status Change

**Window > Notify on Status Change** arms an alert for the current window. The next time any session in the window changes its status, iTerm2 shows a notification. The alert has a **Reveal** button that jumps straight to the session that changed. This is the menu-driven equivalent of the Session Status tool's bell, and the two stay in sync.

## The Cockpit

The Cockpit is a floating panel that shows session status across every window at once, not just the front one. Open it with **Window > Cockpit** (`⌥⇧⌘C`). It floats above your terminal windows while iTerm2 is active and gets out of the way when you switch to another app.

The Cockpit organizes its list three ways, selectable from the toolbar:

- **Status**: grouped by window, then by status.
- **Window**: grouped by window, then by tab and split pane.
- **Workgroup**: only sessions that belong to a Workgroup, grouped by Workgroup.

Every grouping shows each session's live status and detail line. A filter bar along the top narrows the list to sessions with one status and shows how many sessions have each. A search field filters the list to sessions whose name matches what you type, keeping the grouping you chose. Click any row to jump to that session, tab, window, or Workgroup. The bell in the toolbar arms notify-on-status-change for the selected row, per window or per session, and armed rows show a bell so you can see at a glance what you're watching.

A composer docked along the bottom of the Cockpit sends a command to many sessions at once. Type `@` to pick a session, tab, or window (selecting rows in the list does the same), then type the command and press Shift-Return to send it to every chosen session.
