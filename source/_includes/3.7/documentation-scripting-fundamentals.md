<script>
function show(name) {
  document.getElementById("bash").style.display="none";
  document.getElementById("fish").style.display="none";
  document.getElementById("tcsh").style.display="none";
  document.getElementById("zsh").style.display="none";
  document.getElementById(name).style.display="";
}
</script>
## Introduction

Sessions, tabs, windows, and the iTerm2 application itself each have bits of
information that are useful to users and script writers. For example: a session
has a working directory, a tab or a window may have a custom title, and the
iTerm2 process has a theme such as light or dark mode.

iTerm2 manages the storage and communication of this information with a system
called “variables”.

A variable exists in some context. Each session, tab, and window has its own
context. The application itself also has a context, called the global context.

A variable has a name, such as `hostname`, and a value. The value is any data
type encodable in JSON: numbers, booleans, strings, dictionaries, arrays, and
null. There is also a special kind of variable that references a different
context, allowing you to reach (for example) variables in the tab's context
from its sessions' contexts.

iTerm2 defines a number of built-in variables. There are also special contexts
for user-defined variables. A user-defined variable has a value set by a
control sequence, a command-line tool, or a script.

Variables were originally invented for
[Badges](https://www.iterm2.com/documentation-badges.html) as a way for users
to embed text in a badge. For example, a shell script could set a user-defined
variable containing the name of the current git branch, and that could be
displayed in the badge.

As the [Python scripting API](https://www.iterm2.com/python-api) was developed,
it became clear that variables were a useful tool for sharing information
between iTerm2 and scripts.

See the <a href="documentation-variables.html">Variables Reference</a> for
information about built-in variables.

Continue reading to see how variables can be used.

## Function Calls

Scripts may register functions which users can invoke through various hooks.
For example, you can bind the invocation of a function call to a keypress or a
<a href="documentation-triggers.html">trigger</a>.

An *invocation* names the function, its arguments, and the values being passed
to the function.

For example, let us consider a hypothetical function that creates a new window
using a passed-in initial working directory and profile. We'll name our
function `create_window`, since every function has a name.

A function may take parameters, and every parameter has a name. Let's call the
parameter names for our example `initialDirectory` and `profileName`.

To open a window with the initial working directory of `/etc` and profile
`Default` we would use the following invocation syntax:

```
create_window(initialDirectory: "/etc", profileName: "Default")
```

Because every parameter is named the order of parameters does not matter. You
could exchange them and it would work the same.

If you wanted to use the working directory of the user's current session and
you knew the function would be invoked in the session context (which is the
context in which almost all function invocations occur) you could write:

```
create_window(initialDirectory: path, profileName: "Default")
```

The identifier `path` refers to a variable in the session context which holds
the user's current working directory.

A function may also return a value. That will be discussed in the section on
interpolated strings below.

To learn how to write your own functions, follow the
<a href="https://iterm2.com/python-api/tutorial/index.html">Python Scripting Tutorial</a>.

### Calling More Than One Function

Where iTerm2 asks for an invocation, such as the **Invoke Script Function**
action of a key binding or a trigger, you may give several function calls
separated by semicolons. They run in order, stopping at the first call that
fails:

```
iterm2.focus(); iterm2.paste()
```

Some places accept only a single call, such as a status bar component
provided by a script.

### Passing a Variable by Reference

Normally an argument passes the *value* of an expression. Put `&` before a
variable's path to pass the variable itself instead, so the function can change
it. For example, `iterm2.tmux_format` keeps the variable you pass up to date:

```
iterm2.tmux_format(format: "#{pane_current_command}", backing_var: &user.tmuxCommand)
```

`&null` is not allowed.

### Built-in Functions

iTerm2 provides the built-in functions listed below. Some rules apply to all
of them:

  * Their names begin with `iterm2.`, which you must include. Scripts can't
    register functions whose names begin with `iterm2.`.
  * Every argument is named. Arguments marked *optional* may be left out;
    all others are required.
  * Functions that act on “the session” use the session in whose context they
    are invoked, so they need a session context. For example, a key binding
    that invokes `iterm2.paste()` pastes into the session that received the
    keypress.
  * Functions marked † have side effects, such as showing a window or changing
    a session. They don't run in display strings such as a badge, session
    name, or tab title; their name appears in brackets instead, like
    `[alert]`. They do run everywhere else, including key bindings, triggers,
    pointer actions, the **Call Script Function** status bar component,
    **Bind to Expression**, the profile's command and initial text, log
    filename formats, semantic history and URL handler commands, Automatic
    Profile Switching, AppleScript, and scripts.

Built-in functions work even when the Python API is disabled.

#### Values and Text

  * `iterm2.count(array: [Any])` - Returns the number of items in the array.
  * `iterm2.escape_html(string: str)` - Returns the string with `&`, `<`, `>`,
    `"`, and `'` replaced by HTML entities. *string* is optional; when it's
    missing or null the result is an empty string.
  * `iterm2.interpolate(string: str)` - Evaluates an interpolated string in
    the current context and returns the result.
  * `iterm2.urlEncode(string: str)` - Returns the string percent-encoded for
    use in a URL query. Characters allowed in a query, including `&`, `=`,
    `?`, `/`, `:`, `@`, `+`, `,`, and `;`, are left as they are.
  * `iterm2.with_alpha(color: str, alpha: float)` - Returns the hex color with
    the given opacity, from 0 to 1. Useful with **Bind to Expression** for the
    badge and cursor guide colors.
  * `iterm2.get_profile_property(key: str)` - Returns the value of a setting
    in the session's profile. A setting the profile doesn't set gives its
    default value; null means the key has no default, as for an unknown key.
    *key* is a key as it
    appears in an exported profile's JSON, such as `"Name"` or `"Normal Font"`.

#### Asking the User

  * `iterm2.alert(title: str, subtitle: str, buttons: [str], window_id: str)`
    † - Shows an alert. If the buttons array is empty, OK will be shown.
    Returns 1000 for the first button, 1001 for the second, and so on.
    *window_id* is optional; when given, the alert is attached to that window.
  * `iterm2.get_string(title: str, subtitle: str, placeholder: str,
    defaultValue: str, window_id: str)` † - Prompts the user for text and
    returns it. *window_id* is optional.
  * `iterm2.get_poly_modal_alert(title: str, subtitle: str, buttons: [str],
    checkboxes: [str], checkboxDefaults: [int], comboboxItems: [str],
    comboboxDefault: str, textFieldParams: [str], width: float, window_id: str)`
    † - Shows an alert with any combination of checkboxes, a pop-up menu, and
    a text field. Pass empty arrays for controls you don't want.
    *textFieldParams* is `[placeholder, default]`. *checkboxDefaults* gives
    each checkbox's initial state and must be as long as *checkboxes*. Returns
    a dictionary with `button` (the title of the button pressed), `tf_text`,
    `checks` (the titles of the checked boxes), and `combo` (the selected
    item). Each key is present only when the alert has that kind of control,
    so `button` is missing when *buttons* is empty. Only
    *window_id* is optional.
  * `iterm2.open_panel(path: str, options: int, extensions: [str], prompt: str,
    message: str)` † - Shows an Open panel and returns an array of the chosen
    paths, or null if the user cancels. *path* is the starting directory,
    *extensions* limits the file types, and *prompt* is the button title.
    *options* is the sum of any of: 1 (can create directories), 2 (treat
    packages as directories), 4 (show hidden files), 4294967296 (resolve
    aliases), 8589934592 (can choose directories), 17179869184 (allow
    multiple selection), and 34359738368 (can choose files). Every argument is
    optional, but without *options* the panel can't choose anything, so in
    practice include at least “can choose files” or “can choose directories”.
  * `iterm2.save_panel(path: str, options: int, extensions: [str], prompt: str,
    title: str, message: str, name_field_label: str, default_filename: str)`
    † - Shows a Save panel and returns the chosen path, or null if the user
    cancels. All arguments are optional. *options* is the sum of any of: 1 (can
    create directories), 2 (treat packages as directories), 4 (show hidden
    files), 8 (allow other file types), 16 (user can hide the extension), and
    32 (hide the extension).

#### Sessions, Tabs, and Windows

  * `iterm2.focus()` † - Reveals the session and gives it keyboard focus.
  * `iterm2.paste()` † - Pastes the clipboard into the session, like
    **Edit > Paste**.
  * `iterm2.move_tab_to_window()` † - Moves the tab into its own window and
    returns the new window's ID. It must be invoked in a tab's context.
  * `iterm2.move_session(session: str, destination: str, vertical: bool,
    before: bool)` † - Moves the pane with ID *session* next to the pane
    *destination*, splitting it. *vertical* chooses a vertical split, and
    *before* puts the moved pane first (left or above).
  * `iterm2.move_session_to_new_tab(session: str, window_id: str, tab_index:
    int)` † - Moves a pane into a new tab and returns the tab's ID, or null
    for a tmux session. *window_id* and *tab_index* are optional. Without
    *window_id*, the tab goes in the pane's current window. Without
    *tab_index*, it goes right after the pane's old tab in the same window,
    or at the end of a different window.
  * `iterm2.move_session_to_new_window(session: str)` † - Moves a pane into a
    new window and returns the window's ID.

#### Floating Panes

  * `iterm2.create_floating_pane(tab_id: str, profile: str)` † - Adds a
    floating pane to a tab and returns its session ID. *profile* is an
    optional profile name; the default profile is used otherwise.
  * `iterm2.dock_floating_pane(session: str)` † - Docks a floating pane into
    the tab's split panes.
  * `iterm2.set_floating_pane_frame(session: str, x: float, y: float, width:
    float, height: float)` † - Moves and resizes a floating pane. Values are
    in points from the tab's top left corner. The size is rounded to whole
    cells; the position is used as given, except in a tmux tab, where it is
    rounded to whole cells too.
  * `iterm2.raise_floating_pane(session: str, to_front: bool)` † - Brings a
    floating pane to the front, or sends it to the back if *to_front* is
    false. *to_front* is optional and defaults to true.

#### Tab Groups

  * `iterm2.set_tab_group_name(group_id: str, name: str)` † - Renames a tab
    group.
  * `iterm2.set_tab_group_color(group_id: str, color: str)` † - Sets a tab
    group's color to a hex color like `"#4488ff"`. Pass `""` to give it the
    next automatic color.
  * `iterm2.set_tab_group_collapsed(group_id: str, collapsed: bool)` † -
    Collapses or expands a tab group and returns the resulting state.
  * `iterm2.set_tab_group_parent(group_id: str, parent_group_id: str)` † -
    Nests a tab group inside another group in the same window. Pass `""` as
    *parent_group_id* to move it to the top level. Groups nest only one level
    deep.

#### Tab Status

These set the status shown in a session's tab. The
<a href="documentation-utilities.html">`it2`</a> command `it2 session
set-status` is usually more convenient.

  * `iterm2.set_status(status: str, text_color: str, dot_color: str, detail:
    str, progress: str, …)` † - Sets the session's tab status and returns the
    resulting status as a dictionary. All arguments are optional. Passing
    `""` clears *status*, *text_color*, *dot_color*, or *detail*. Colors are
    hex strings like `"#33cc66"`. *progress* must be `running` or `stopped`;
    `""` is an error. Further optional arguments: *expires_on* (only
    `progress-end`) with *then_status*, *then_text_color*, *then_dot_color*,
    and *then_detail* to apply when it expires (passing a *then_* argument
    without *expires_on* is an error); *background_tasks* or
    *background_tasks_delta* (not both) to set or adjust a count of background
    tasks; *turn_open*; *if_turn_open* and *if_background_tasks*, which apply
    the change only when the current values match; and *agent*, naming the AI
    agent reporting the status.
  * `iterm2.set_session_status(session_id: str, …)` † - Like `set_status`, for
    the session with ID *session_id*. Pass `"active"` for the current session.
  * `iterm2.get_session_status(session_id: str)` - Returns a session's tab
    status as a dictionary with `status`, `text_color`, `dot_color`, `detail`,
    `background_tasks`, and `turn_open`. Accepts `"active"`.
  * `iterm2.get_background_task_count()` - Returns the session's count of
    background tasks.

#### Clippings

  * `iterm2.add_clipping(type: str, title: str, detail: str)` † - Adds a
    clipping to the session, shows the clippings view, and returns the new
    clipping's ID.
  * `iterm2.delete_clipping(id: str)` † - Deletes the session's clipping with
    that ID.
  * `iterm2.archive_clippings()` † - Archives the session's clippings.

#### Status Bar

  * `iterm2.set_status_bar_component_unread_count(identifier: str, count: int)`
    † - Sets the unread count badge on the status bar components with that
    identifier, in every session.

#### tmux

  * `iterm2.tmux_format(format: str, backing_var: &path, session_id: str)` -
    For a tmux integration session, returns the value of a tmux format string
    and keeps the variable passed in *backing_var* updated as it changes.
    *session_id* is optional and defaults to the current session. The result
    is an empty string until tmux reports a value.
  * `iterm2.session_id_for_tmux_pane(socket_path: str, server_pid: int, pane:
    int, origin: str)` - Returns the ID of the iTerm2 session showing a tmux
    pane, identified by the values in `$TMUX` and `$TMUX_PANE`, or `""` if
    there is none. Pass `""` as *origin* for a tmux server on this Mac.

#### Companion App

  * `iterm2.send_companion_notification(title: str, body: str)` † - Sends a
    notification to the paired iTerm2 Buddy device.

#### Workgroups and Scripts

These exist mainly for the `it2` command and the Python API, which offer more
convenient ways to do the same things.

  * `iterm2.apply_layout(spec_json_b64: str)` † - Applies a window layout,
    given as base64-encoded JSON. Use the Python API's
    `App.async_apply_layout()` instead.
  * `iterm2.set_workgroup_member_variable(session_id: str, name: str, variable:
    str, json_value: str)` † - Sets a user-defined variable (its name must
    begin with `user.`) on each member of the session's workgroup with the
    given name. *json_value* is JSON, and `"null"` unsets the variable.
    Returns a dictionary with `set`, `failed`, and `pending`. `it2 session
    set-var --peer-name` does the same thing.
  * `iterm2.set_agent_conversation(session_id: str, conversation_id: str, …)`
    † - Records which AI agent conversation a session is running, or with
    `ended: true` that it ended. Used by agent hooks through `it2`.

Sessions, tabs, and windows also have built-in *methods*, such as setting a
tab's title or running a coprocess. These can't be called from expressions;
the Python API exposes them as methods like `Session.async_run_coprocess()`
and `Tab.async_set_title()`.

## Expressions

The preceding discussion of function calls showed how you can pass strings or
paths to variables as arguments. The following types of expressions are
supported:

  * Strings
  * Integers
  * Floating point
  * Booleans
  * Null
  * Array literals
  * Array dereferences
  * Function calls
  * Paths to variables
  * Optional paths
  * Operators (arithmetic, comparison, logical, and ternary)

### Strings

A string is surrounded by double quotes, as in `"Default"`. A string is itself
an interpolated string, so it can contain embedded expressions:
`"Hello, \(user.name)"`. See **Interpolated Strings**, below.

### Integers

These are decimal integer literals. For example, `0` and `2`. A negative
number such as `-3` is the negation operator applied to `3`.

### Floating point

Floating point values look like `1.2`, `0`, `2.3`, or `1.2e5`.

### Booleans

The keywords `true` and `false` represent boolean values. Booleans behave like
the numbers `1` and `0`. Comparison and logical operators also produce `1` for
true and `0` for false.

### Null

The keyword `null` stands for a missing value. You can compare a value to it,
as in `user.branch? == null`.

### Array Literals

Array literals are of the form:

```
[ expression, expression, ... ]
```

They may contain zero or more expressions. An array literal may be used as a
whole expression, such as a function argument, but not inside an operator
expression.

### Array Dereferences

Array dereferences are of the form:

```
path[expression]
```

Where `path` is the path to a variable whose value is an array and
`expression` evaluates to a number. Indexes start at 0. An index outside the
array is an error, except that in an interpolated string a whole `\(…)` such
as `\(matches[99])` becomes an empty string, as described under **Undefined
Variables**. For example, in a trigger's interpolated string,
`\(matches[1])` is the first capture group.

### Function Calls

A function call, as described above (e.g., `foo(bar: baz)`) is an expression.
This implies that function calls may be composed.

### Paths to Variables

Variables in the current context can be referred to by a path like `jobName`,
but you can also specify multi-part paths that refer to variables in different
contexts. See the section **Following Context References**, below.

Referring to a variable that doesn't exist is an error (but see
**Undefined Variables** under **Interpolated Strings** for a convenience that
applies there).

### Optional Paths

Put a `?` directly after a path, with no space, to make it optional. An
optional path whose variable doesn't exist evaluates to `null` instead of
causing an error:

```
user.branch? == null ? "no branch" : user.branch
```

Because a `?` right after a name makes it optional, put a space before the
`?` of a ternary operator. `flag ? 1 : 2` is a ternary expression, but
`flag?1:2` is a syntax error.

### Operators

*Operators require iTerm2 version 3.7.0 or later.*

Expressions support a set of operators. This lets an interpolated string, such
as a badge or a title, compute a value rather than just substitute one. The
operators are listed below from lowest precedence (binds least tightly) to
highest:

  * Ternary conditional: `condition ? whenTrue : whenFalse`
  * Logical OR: `||`
  * Logical AND: `&&`
  * Equality: `==` and `!=`
  * Relational: `<`, `>`, `<=`, and `>=`
  * Additive: `+` and `-`
  * Multiplicative: `*` and `/`
  * Unary: `!` (logical NOT) and `-` (negation)
  * Parentheses: `( … )` to group a subexpression

For example, a badge that shows the total number of cells in the session:

```
\(rows * columns) cells
```

Or a title that changes depending on a user-defined variable:

```
\(user.env == "prod" ? "PRODUCTION" : "dev")
```

These rules determine how operators treat their operands:

  * **Numbers in strings.** When both operands of a binary operator are numbers
    or strings that look like numbers, the strings are converted to numbers.
    This matters because user-defined variables set from the shell are always
    strings: `user.count + 1` works when `user.count` is `"41"`.
  * **Arithmetic** (`+`, `-`, `*`, `/`, and negation) requires numbers. `+` does
    not join strings. To build a string, use an interpolated string instead,
    such as `"\(a)\(b)"`.
  * **Equality** (`==` and `!=`) works with any types. Values of different
    types are never equal.
  * **Relational** operators (`<`, `>`, `<=`, and `>=`) require both operands to
    have the same type: numbers, strings (compared alphabetically), or arrays
    (compared element by element). `null` is not less than or greater than
    anything.
  * **Logical** operators (`&&`, `||`, and `!`) require numbers. `0` is false
    and any other number is true. Both sides of `&&` and `||` are always
    evaluated.
  * **The ternary condition** must be a number or `null`. `null` and `0` are
    false. A string condition is an error, so compare it to something instead:
    `user.env == "prod" ? … : …`.

## Bind to Expression

In **Settings > Profiles**, every color well and most checkboxes can take
their value from an expression instead of a fixed setting. Right-click one and
choose
**Bind to Expression** to enter an expression, typically one that refers to a
user-defined variable or calls a registered function. The setting updates
whenever the expression's value changes. A bound control shows an icon, and
right-clicking it again offers **Edit Expression Binding** and **Remove
Expression Binding**.

  * **Colors** take a string with a hex color, such as `"#f8a"` or
    `"#ff8844"`. Colors are sRGB unless you put `p3` before the `#` to use
    Display P3, as in `"p3#f8a"` or the 12-digit `"p3#ffff88884444"`.
  * **Transparency** (iTerm2 3.7.5 or later): add an alpha component as two
    more hex digits for sRGB (`"#ff884480"`) or four more for Display P3
    (`"p3#ffff888844448000"`). The function `iterm2.with_alpha` builds these.
    Only the badge color and the cursor guide color use transparency; other
    colors ignore the alpha component.
  * **Checkboxes** take a number (`0` is off and any other number is on), a
    string containing a number, or the string `"true"` or `"false"`.

<a name="interpolated-strings" />
## Interpolated Strings

Another way that variables are exposed in iTerm2's user interface is through
*interpolated strings*. An interpolated string is a string of text that
contains embedded function calls or references to variables.

iTerm2 borrows some of the Swift language's syntax for interpolated strings.
This is not an attempt to implement the full Swift language, nor will iTerm2
ever contain a full-fledged language of its own. To embed an expression in a
string, place it in `\(…)`. For example, you could set a session's name to:

```
The current host name is \(hostname)
```

The expression `hostname` will be replaced with its value. Since `hostname` is
a variable defined in the session context, and iTerm2 defines it to be the name
of the current hostname, the session's name will appear as something like
`The current host name is example.com`.

Here's an example showing the interpolated string in the Settings window and
the resulting session title:

<img src="/images/interpolated-string-demo.png" width="674" height="190" />

As a function call is a valid expression, these may also go in interpolated
strings. The function's return value will be converted to a string and expanded
just as an expression referencing a variable is replaced with the variable's
value.

For example, suppose you have a function `add(x,y)` that adds two numbers.
Let's set the session name to:

```
Two plus three is \(add(x: 2, y: 3))
```

The session's name as it appears in the tab bar would be `Two plus three is 5`.
(You could also write `\(2 + 3)`; see **Operators**, above.)

Interpolated strings may be nested. For example, imagine a function `cat(x,y)`
that concatenates the value of `x` with the value of `y`. This would be a legal
interpolated string:

```
\(cat(x: "Lorem \(cat(x: "ipsum ", y: "dolor")) sit ", y: "amet"))
```

Its value would be `Lorem ipsum dolor sit amet`.

### Undefined Variables

In an interpolated string, a bare reference to a variable that doesn't exist,
such as `\(user.notSetYet)`, becomes an empty string. This saves you from
adding `?` to every variable in a badge or title. It applies only to a whole
`\(…)` that is just a variable reference. Inside a larger expression or a
function argument, as in `\(f(x: user.notSetYet))`, it is still an error, so
use an optional path there. The same goes for an array index that is out of
range, such as `\(matches[99])`. You can turn this off with the advanced
setting “Should references to undefined variables in interpolated strings be
converted to empty string?”.

Some interpolated strings are evaluated strictly, without this convenience:
the profile's command and initial text, and some key binding action
parameters. There, an undefined variable is an error, so use an optional path
such as `\(user.notSetYet?)`.

In iTerm2 3.7.5 and later, the **Interpolated String** status bar component
shows `[undef: name]` instead of an empty string, so that a misspelled
variable name is easy to spot.

### Escaping

Interpolated strings use the following escaping rules:

 * `\n` -> Newline
 * `\a` -> Bel
 * `\t` -> Tab
 * `\r` -> Carriage return
 * `\b` -> Backspace
 * `\f` -> Form feed
 * `\e` -> Esc
 * `\\` -> Backslash
 * `\"` -> Double quote
 * `\/` -> Forward slash
 * `\uxxxx` -> where x is a hex digit, gives the unicode codepoint

To include a literal `\(` without starting an expression, write `\\(`.

### Contexts

When writing an interpolated string, you must be mindful of the context in which
it is evaluated. Session names, badges, and status bar components are evaluated
in the session's context. Tab titles are evaluated in the tab's context, and
window titles in the window's context. For example, if you want to put the
current session's hostname in the window title, you'd use
`\(currentTab.currentSession.hostname)`.

## Following Context References

Some variables reference another context. For example, the session context has
a variable named `tab` that references the session's containing tab's context.
Likewise, the tab context has a `currentSession` variable that references the
current session's context.

You can chain variable references with `.`. For example, the working directory
of the current session of the containing tab is given by:

```
tab.currentSession.path
```

Variables in the global context are reached from a session or window with the
`iterm2.` prefix. For example, `iterm2.effectiveTheme` gives the current theme.

<a name="setting-user-defined-variables" />
## Setting User-Defined Variables

You can set user-defined variables that are attached to a session. These always
begin with `user.`. For example, `user.gitBranch`.

### Shell Integration

The easiest way to set a user-defined variable is with shell integration.
Modify your shell's rc script by defining a function named
iterm2_print_user_vars that calls iterm2_set_user_var one or more times.

Here's an example that sets a user-defined variable called “gitBranch” to the git branch of the current directory. Pick your shell to see the version you need:

<a style="cursor:pointer" onclick="show('bash')">bash</a> | 
<a style="cursor:pointer" onclick="show('fish')">fish</a> | 
<a style="cursor:pointer" onclick="show('tcsh')">tcsh</a> | 
<a style="cursor:pointer" onclick="show('zsh')">zsh</a>

<pre id="bash">
# bash: Place this in .bashrc.
function iterm2_print_user_vars() {
  iterm2_set_user_var gitBranch "$(git branch --show-current 2> /dev/null)"
}
</pre>
<pre id="fish" style="display: none">
# fish: Place this in ~/.config/fish/config.fish after the line
# "source ~/.iterm2_shell_integration.fish".
function iterm2_print_user_vars
  iterm2_set_user_var gitBranch (git branch --show-current 2> /dev/null)
end
</pre>
<pre id="tcsh" style="display: none">
# tcsh: Place this in .tcshrc
alias get_current_branch "bash -c 'git branch --show-current 2> /dev/null'"
alias _iterm2_user_defined_vars \
    'iterm2_set_user_var gitBranch `get_current_branch | base64`'

# Note: you always need to manually base64 encode the second argument to
# iterm2_set_user_var. If you want to define more than one variable,
# use the pattern:
# alias _iterm2_user_defined_vars \
#   '(iterm2_set_user_var key1 value1; iterm2_set_user_var key2 value2; ...)'
</pre>
<pre id="zsh" style="display: none">
# zsh: Place this in .zshrc after "source ~/.iterm2_shell_integration.zsh".
iterm2_print_user_vars() {
  iterm2_set_user_var gitBranch "$(git branch --show-current 2> /dev/null)"
}
</pre>

You could then set your badge to `\(user.gitBranch)`, for example.
<br/>

### Control Sequence

User-defined variables may be set with the following escape sequence:

<pre>
OSC 1337 ; SetUserVar=<i>name</i>=<i>Base64-encoded value</i> ST
</pre>

Here's a shell command that demonstrates setting `user.foo` to the value `bar`:

<pre>
printf "\033]1337;SetUserVar=%s=%s\007" foo `echo -n bar | base64`
</pre>

This is what iterm2_set_user_var sends. Generally you should use the
*iterm2_print_user_vars* mechanism described above instead of sending this
escape sequence directly.

### Command Line

The `it2` command-line tool, part of the
<a href="documentation-utilities.html">utilities</a>, can set and read session
variables:

<pre>
it2 session set-var user.foo bar
it2 session get-var user.foo
</pre>

By default it acts on the current session. Use `--session` to name another
session.

### Python Script

Use <a
href="https://iterm2.com/python-api/session.html#iterm2.Session.async_set_variable">`Session.async_set_variable()`</a>
in a Python script to set a user-defined variable. Tabs and windows have
`async_set_variable()` too, for user-defined variables in their contexts.
