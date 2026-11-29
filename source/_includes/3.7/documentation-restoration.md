Session restoration works by running your jobs within long-lived servers rather than as child processes of iTerm2. If iTerm2 crashes or upgrades, the servers keep going. When iTerm2 restarts, it searches for running servers and connects to them. The OS's window restoration feature preserves the content of your window, including scrollback history. iTerm2 marries the restored session to the appropriate server so you can pick up where you were.

tl;dr watch this:
<a href="/misc/restoration-demo.mov">Demo Video</a>

### Notes

 * You must turn off **System Settings &gt; Desktop &amp; Dock &gt; Close windows when quitting an application**. For more information on system window restoration, please see <a href="https://support.apple.com/en-us/HT204005">Apple's docs</a>.

 * You must set **Settings &gt; General &gt; Startup &gt; Window restoration policy** to **Use System Window Restoration Setting**.

 * Force quitting iTerm2, causing it to crash, or upgrading it when prompted should restore your sessions. *NOTE: Quitting iTerm2 with Cmd-Q will terminate your jobs and they won't be restored.* There is an advanced preference to change this behavior, though.

 * You can toggle this feature with **Settings &gt; Advanced &gt; Enable session restoration**, but you *must restart iTerm2 after changing this setting*.
 * A session that has had only its window contents restored and not the running processes will get a reverse video *Session Restored* banner. A properly restored session will pick up right where you left it.

 * If you reboot, your jobs will terminate and not be restored. The window contents should be restored.

If you prefer for sessions not to be terminated when you quit iTerm2, turn off **Settings > Advanced > User-initiated Quit (⌘Q) of iTerm2 will kill all running jobs**.

### What Is Restored

Restored windows keep their tabs, <a href="documentation-tab-groups.html">tab groups</a>, split panes, and <a href="documentation-floating-panes.html">floating panes</a>, along with settings such as **Window > Lock Location**.

### Undo Close After Restarting

If a profile archives sessions when they close (**Settings > Profiles > Session > Archive sessions on closure**), **Shell > Undo Close** can bring back the 20 most recently closed of those sessions even after you restart iTerm2. They come back from their <a href="documentation-session-archives.html">archives</a> in their original split panes, tabs, and windows, with their contents but not their running jobs.
