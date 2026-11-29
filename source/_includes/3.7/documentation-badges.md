<script>
function show(name) {
  document.getElementById("bash").style.display="none";
  document.getElementById("fish").style.display="none";
  document.getElementById("tcsh").style.display="none";
  document.getElementById("zsh").style.display="none";
  document.getElementById(name).style.display="";
}
</script>

A *badge* is a large text label that appears in the top right of a terminal session to provide dynamic status, such as the current host name or git branch. Its initial value is defined in <strong>Settings&gt;Profiles&gt;General&gt;Badge</strong> and it can be changed by an iTerm2-proprietary escape sequence. This value is an <a href="documentation-scripting-fundamentals.html">interpolated string</a>, which means the badge can display the value of <a href="documentation-variables.html">variables</a>.

Here is an example of a session with a badge indicating the current user and host name.

<img src="images/Badge.png">

### Escape Sequences

The badge may be set with the following control sequence:

<pre>
OSC 1337 ; SetBadgeFormat=<i>Base-64 encoded badge format</i> ST
</pre>

Here's an example that works in bash:

<pre style="white-space: pre">
# Set badge to show the current session name and git branch, if any is set.
printf "\e]1337;SetBadgeFormat=%s\a" \
  $(echo -n "\(session.name) \(user.gitBranch)" | base64)
</pre>

### Color

The badge's color may be set in *Settings&gt;Profiles&gt;Colors*. The font and size can be adjusted by selecting *Settings&gt;Profiles&gt;General&gt;Edit…* next to the *Badge* field.

A program can also change the badge color with the `SetColors` <a href="documentation-escape-codes.html">escape sequence</a>. Giving a palette index instead of an RGB value makes the badge follow the color preset and light or dark mode. For example, this makes the badge ANSI yellow at half opacity:

<pre>
printf "\e]1337;SetColors=badge=i:3@0.5\a"
</pre>

### Session Status

Because the badge can show any variable, it can show a session's <a href="documentation-session-status.html">status</a> with `\(session.status)`, or count the sessions that need you with `\(iterm2.waitingSessionCount)`.

