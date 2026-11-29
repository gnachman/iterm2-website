## General

<hr>
### Startup

#### Window restoration policy

This setting determines how windows will be opened when iTerm2 is launched. Most users will want *Use System Window Restoration Setting* as it works best with <a href="documentation-restoration.html">Session Restoration</a>. Users who exclusively use the Hotkey Window may prefer *Only Restore Hotkey Window*, which will not restore regular windows but will restore the hotkey window. If you have a default window arrangement saved then *Open Default Window Arrangement* will be available.

#### Open profiles window
If selected, the Profiles Window will automatically open when iTerm2 is started.

#### Restore windows to same Spaces
macOS apps do not typically restore windows to the same Space (aka Desktop) that they were originally on except on system restart. When this setting is enabled, iTerm2 will attempt to restore windows to their original Spaces.

#### Always open at least one terminal window at startup
If you have a hotkey window defined then iTerm2 won't open a regular window on launch. If you'd prefer to always have a visible window in addition to the hotkey window, enable this setting.

<hr>
### Closing

#### Quit when all windows are closed
If selected, iTerm2 will automatically quit when its last terminal window is closed.

#### Confirm closing multiple sessions
If selected, commands that close one session will not be confirmed, but commands that close multiple sessions (such as clicking the red button on a window with two or more tabs) will be confirmed with an alert box.

#### Confirm “Quit iTerm2 (⌘Q)”
If selected, the Quit iTerm2 (cmd-Q) command will be confirmed if any terminal windows are open.

#### Even if there are no windows
Modifies *Confirm “Quit iTerm2 (⌘Q)”* to disable the prompt when there are no open windows.

#### Disable all confirmations on system shutdown, restart, and log out
When enabled, iTerm2 will never block system shutdown, restart, and log out by asking for confirmation. Enabling this setting could cause you to lose work.

<hr>
### Magic

#### Add Bonjour hosts to Profiles
If selected, all Bonjour hosts on the local network have a profile created for them as long as they're around.

#### Instant Replay: Memory usage per session (in MB)
This setting specifies the maximum amount of memory allocated to instant replay for each tab or split pane. More memory means instant replay is able to go farther back into the past. You can enter instant replay with **View > Start Instant Replay**.

#### Save copy/paste and command history to disk
If selected, every time text is copied or pasted in iTerm2 it will be saved to disk. The last 20 values are recorded. They can be accessed with **Edit > Open Paste History...**. If you use <a href="documentation-shell-integration.html">Shell Integration</a> then when this is enabled your command history, directory history, and remote hostname and usernames will also be saved to disk. Unchecking this will erase all of the saved information.

#### Enable Python API
Toggles the availability of the Python API. See <a href="/python-api-auth.html">Python API Authentication</a> for details on the security model.

The menu beside it chooses how apps that connect to the API are authorized. *Require “Automation” permission* (the default) only lets an app connect if macOS has given it Automation permission to control iTerm2. *Allow all apps to connect* turns off that check for every app on your Mac; choosing it asks for administrator access.

#### Manage Permissions…
Opens a window with two tabs:

  * *Browser Scripting* - Before a Python API script loads URLs or runs JavaScript on a website in a browser session, iTerm2 asks you. Remembered answers are listed here, one row per website and kind of permission (*Run JavaScript* or *Load URLs*), and apply to all scripts. Uncheck *Allowed* to always deny a website, use the minus button to forget an answer so iTerm2 asks again, or use the plus button to allow a website in advance.
  * *API Access over SSH* - Lists the remote hosts reached through [SSH Integration](https://gitlab.com/gnachman/iterm2/-/wikis/SSH-Integration) that may use the iTerm2 API (for example, with `it2`) without asking first. A host is added here when you choose *Always Allow This Host* at its prompt. Removing a host makes it ask again the next time it connects.

#### Custom Python API Scripts Folder
Normally Python API scripts go in `~/Library/Application Support/iTerm2/Scripts` but if you'd prefer to have them elsewhere you can specify the path with this setting.

#### GPU rendering
The GPU renderer improves drawing performance, but it may use more energy. You can also configure when it is enabled with the *Advanced GPU Settings…* button.

The advanced settings are:

  * *Disable GPU renderer when disconnected from power* - Use this to conserve energy when not plugged in and to get the best drawing performance when connected to power.
  * *Disable GPU renderer in low power mode* - Turns off the GPU renderer while macOS Low Power Mode is on.
  * *Prefer integrated to discrete GPU* - If your machine has two GPUs, enable this to use the slower but less power-hungry GPU. This is unavailable on a Mac with only one GPU, and you must restart iTerm2 for a change to take effect.

#### Maximize throughput at the cost of higher latency
When this is enabled:

 * The frame rate will be reduced when a lot of data is being received.
 * Input handling is prioritized over redrawing, reducing the maximum frame rate.

You probably need to disable this to hit 120 FPS.

#### Sessions processing output at once
Limits how many sessions can process terminal output at the same time, so heavy output in many sessions can't use all of your CPU. The slider ranges from 2 to the number of CPU cores in your Mac. When *Automatic* is checked (the default), the limit is a quarter of your cores, but never less than 2 or more than 4.

This applies only with the new implementation of session input and output, in which each session handles its output independently so that heavy output in some sessions doesn't make typing lag in others. It is on in beta builds and for a share of other users; when it is off, the slider and checkbox are disabled. If you suspect the new implementation of causing a problem, search **Settings > Advanced** for “new implementation of session input”, turn that setting off, and restart iTerm2. A separate advanced setting, “Limit how many sessions process output at once”, turns off only this limit.

<hr>
### AI > General

#### Plugin
To use AI features you must install the [AI plugin](https://iterm2.com/ai-plugin.html). The plugin's status is shown next to this label. If the plugin isn't detected, an *Install…* button opens the plugin's download page (it is disabled when the advanced setting “Allow the use of large language model APIs?” is off); iTerm2 rechecks for the plugin every ten seconds until it is found. Once the plugin is installed and working, the button becomes *Reveal in Finder*. The *↻* button reloads the plugin and checks its status again, which is useful after you install or update it.

#### Consent: Enable generative AI features
You must consent to AI features before they can be used. This is a secure user default which requires you to enter an administrator password to change.

#### API Key: Set API Key…
Because AI features depend on your provider's API, you must provide your own API keys. The *Set API Key…* button opens a sheet with a field for each provider that uses one: OpenAI, Anthropic, Gemini, DeepSeek, and Grok (an xAI API key). Unlike most settings (which are saved in user defaults), API keys are stored in the macOS Keychain to prevent unauthorized access. Ollama runs on your own computer and needs no key.

A provider's stored key is sent automatically only to that provider's own servers. To send a key to another endpoint, such as a gateway, choose it in the model's *API key* setting (see *Manual AI Models* below).

#### AI Model
Selects the default model for AI features. The menu lists the built-in providers (OpenAI, Anthropic, Gemini, DeepSeek, Grok, and Ollama), followed by any models you have configured manually. When you choose a provider, iTerm2 uses its recommended model, which is normally its newest flagship model; to use a different built-in model, add it in **Manage AI Models…** by picking it from the *Preset* menu. iTerm2 knows each built-in model's context window (up to 1 million tokens for recent Claude models) and, where the provider offers one, uses a smaller, cheaper model from the same provider for frequent background jobs.

Beneath the menu, a note says which API key will authorize the selected model and whether that key has been entered.

When you choose Ollama, iTerm2 lists the models installed on your Ollama server at `http://localhost:11434`, reading each model's context window and capabilities (thinking, tools, and vision) from the server, so there is nothing to configure. Two menus appear in place of the note: *Regular* picks the model used for chats, and *Budget* picks a smaller model for quick background tasks (by default, *Same as regular model*). If no models are found, make sure Ollama is running. For an Ollama server on another computer, add a manual model with the *Ollama (auto-discover)* or *Ollama (native)* preset.

#### Manage AI Models…
Opens the Manual AI Models panel where you can add, edit, duplicate, and delete models. You can mark one model as the default (shown with a star) and another as the economy model (a cheaper model used for frequent background jobs, such as command safety checks; shown with a leaf). See *Manual AI Models* below for the per-model fields.

#### Timeout
How long to wait, in seconds, for more data from the AI provider before giving up. This is an idle timeout, not a limit on the total time a request may take: a slow but healthy response, such as a reasoning model that is still thinking or a local model that is loading, keeps going as long as data keeps arriving, while a dead connection still fails. The default is 1200 seconds (20 minutes).

#### Use AI to check safety of commands before running them
When enabled, iTerm2 checks a command with AI before it is run automatically. Deterministic rules run first, and AI is consulted only when those rules are inconclusive. The check uses the economy model when there is one (the one you marked in **Manage AI Models…**, the *Budget* model for Ollama, or otherwise a smaller, cheaper model from your provider), so it costs less than using your chat model. If you previously chose on-device Apple Intelligence for this check, it keeps using Apple Intelligence. This is opt-in and off by default.

#### Enable “zero data retention” (send whole conversation every time)
Turn this on if your OpenAI organization has Zero Data Retention enabled. iTerm2 then stops sending `previous_response_id` and sets `store=false` so that no response state is retained on the server. Leave it off otherwise, since it disables some optimizations.

#### Automatically update available AI models from live online database
When enabled, iTerm2 periodically refreshes the list of available models from an online database so newly released models appear without waiting for a software update. This is on by default. The *Update Now* button checks immediately.

### AI > General > Manual AI Models

Reached through the **Manage AI Models…** button. This panel lists your manually configured models and lets you add, edit, duplicate, or delete them. A starred model is the default and another may be marked as the economy model. Each model has the following fields, edited in the add/edit sheet:

#### Preset
Fills in the form from a starting point you can then adjust. The menu lists every built-in model, followed by presets for other services: *Ollama (auto-discover)*, *Ollama (native)*, *Local OpenAI-compatible (LM Studio, vLLM, …)*, *OpenRouter*, *z.ai (GLM)*, *Qwen (DashScope)*, and *MiniMax*. A service preset fills in the URL, API, and capabilities but leaves the model name for you to enter. Choosing a preset also clears the custom headers and resets the API key choice, so credentials meant for one endpoint aren't sent to another.

#### Model
The name of the model to use. This value is sent in the API request.

The *Fetch Models* button beside it asks the server for its list of models so you can pick one instead of typing its exact name. It works with Ollama and with OpenAI- and Anthropic-compatible servers such as vLLM, LM Studio, and llama.cpp. It isn't available for the Google Gemini API.

#### URL
The URL to send requests to. This may be the full endpoint, or a base URL such as `http://localhost:8000/v1` or a gateway's Anthropic-compatible base URL such as `https://api.z.ai/api/anthropic`. When the URL has no path, or its path ends in a version (like `/v1` or `/v1beta`), `/anthropic`, or `/openai`, iTerm2 adds the endpoint for the chosen API (for example, `/chat/completions` or `/messages`); a URL with no path gets `/v1` first. Any other URL is sent exactly as you typed it. For the Ollama API, only a bare server URL such as `http://localhost:11434` is completed. A Google Gemini URL must be the full endpoint.

#### API
Which style of API to use: Responses, Chat Completions, Anthropic, Google Gemini, DeepSeek, Ollama (the native Ollama API), Completions, or Chat Completions (Early O1).

#### API key
Chooses which key is sent with requests to this model:

  * *Automatic* - iTerm2 infers the provider from the API, URL, and model name, and its title shows the key it picked, such as *Automatic (OpenAI API key)*. It sends a provider's key only to that provider's own servers, so no key is sent to a local endpoint or to a third-party gateway such as OpenRouter. In those cases it reads *Automatic (none for a local endpoint)* or *Automatic (none for this endpoint)*.
  * *(Provider) API key* - Always sends that provider's stored key, wherever the model's URL points.
  * *This model's own key* - Sends a key you enter in the field beside the menu, used only for this model.
  * *None* - Sends no key.

A note below the menu explains which key will be sent. If your endpoint needs some other form of authentication, use a custom header. Models you set up before this setting existed keep sending the key they sent before.

#### Discover installed models automatically (Ollama)
When enabled, this entry lists the models installed on the Ollama server at its URL, along with each model's context window and capabilities, instead of naming one model. The Model field becomes a menu where you can choose one discovered model or all installed models, the capability and token limit settings are disabled because the server provides them, and *Fetch Models* becomes *Refresh Models*.

#### Context tokens and Max response tokens
Give the maximum number of tokens in the context and in a response. If these values are too high your requests may fail.

#### Vector store
Choose *OpenAI* to use OpenAI's vector store for file uploads, or *Disabled*.

#### Features
The following features are available. Not all APIs support all features.

 * Function calling - Most APIs support this
 * Streaming responses - Most APIs support this
 * Vision (image input) - Enable this if the model accepts images
 * Hosted web search - OpenAI Responses API only
 * Hosted file search - OpenAI Responses API only
 * Hosted code interpreter - OpenAI Responses API only

#### Configurable thinking
Enable this for reasoning models with a thinking mode (such as GPT-5, the o-series, or DeepSeek models) so the chat's Think toggle appears.

#### Supports temperature
Enable this if the model accepts a temperature parameter. Some models, such as Anthropic Opus 4.7 and later, reject requests that include one.

#### Custom headers
HTTP headers to send with every request to this model, such as an `Authorization` header for an authenticated self-hosted or gateway endpoint. Use the plus and minus buttons to add and remove headers.

#### Test Connection
Sends a test request using the values in the form so you can check them before saving.

### AI > General > Prompts

Here you can edit the prompts. Values in `\(...)` are substituted. The exact substitutions depend on which prompt it is. For more information on interpolated strings, see [Variables](https://iterm2.com/documentation-variables.html).

 * Edit > Engage Artificial Intelligence - This prompt is sent when you select the Engage Artificial Intelligence menu item. `ai.prompt` is replaced with the text at the cursor or the manually entered prompt.
 * AI Chat (no function calling), AI Chat + Read-Only Terminal Access, AI Chat + Full Terminal Access, and the three *+ Browser Access* variants - These prompts are used depending on which permissions are enabled.
 * AI Chat + Orchestration - Used for [orchestration chats](documentation-ai-chat.html#orchestration-chats).
 * Code Review System Prompt - Available to a Workgroup's Code Review session as `\(codeReviewSystemPromptFile)`, the path of a temporary file holding the prompt. See [Workgroups](documentation-workgroups.html).
 * Chat List Icon - Used to pick an icon for a chat in the chat list. `ai.subject` is replaced with the chat's title.

The *Reset* button restores the selected prompt to its default.

### AI > Features

These settings define the default permissions for new chats. Each can be set to *Ask Each Time*, *Allow Without Asking*, or *Never Allow* (*View Contents* offers *Provide Automatically* in place of *Allow Without Asking*).

#### Check Terminal State
This exposes information about the linked terminal to AI, including the current directory, user shell, the current or last command and its exit status, the size of the terminal window, the host you are SSHed to (if any), and the current username.

#### Run Commands
This makes functions available to AI that let it execute commands on your behalf.

#### Control Terminal
This makes functions available to AI that let it send keystrokes to the terminal. It also lets AI restart a session.

#### View Contents
This exposes the contents of the linked session to AI, including your command history. When it is set to provide contents automatically, a session-bound chat also includes the terminal's visible screen with each message you send.

#### View Manpages
This lets AI view manpages. If you are using ssh integration, man pages from the remote host may be viewed by it.

#### Write to Clipboard
This makes functions available to AI that let it write to the clipboard.

#### Write to Filesystem
This makes functions available to AI that let it write to the filesystem.

#### Act in Web Browser
This makes functions available to AI that let it view the contents of the current web page (applicable only in browser profiles).

#### Offer AI command suggestion in Composer & Auto Composer
When enabled, as you type in the Composer what you have entered and relevant files or commands are sent to AI so it can make suggested completions. Usually a suggestion finishes what you typed, but if you type a plain-English request (such as “find large files”) instead of the start of a command, the suggested command replaces what you typed instead of being appended to it. This is disabled by default because it is not very privacy-friendly.

<hr>
### Software Update

#### Update to Beta test releases
If enabled, iTerm2 will periodically check if a new unstable version of iTerm2 exists, and if so it will prompt you to download and upgrade. Nightly builds can't update to beta or release builds, so this is disabled in them.

#### Check for updates automatically
If enabled, iTerm2 will periodically check if a new version of iTerm2 exists, and if so it will prompt you to download and upgrade.

#### Ignore non-critical shell integration updates
If enabled, you won't be notified of updates to shell integration unless there is a security problem or other critical issue. Shell integration update notifications are shown when the shell integration script is loaded (when you log in or ssh somewhere that has it installed).

<hr>
### Selection

#### Copy to clipboard on selection
If enabled, text is copied to the clipboard immediately upon selection. If not selected, you must select **Edit > Copy** to copy it.

#### Copied text includes trailing newline
If enabled, a terminal newline will be copied to the pasteboard when the selection includes one; otherwise, no selection will ever include a terminal newline.

#### Applications in terminal may access clipboard
If enabled, clipboard access will be granted via escape code to programs running in iTerm2. They will be able to set the contents of the system pasteboard. For more details, see <a href="documentation-utilities.html">Shell Integration Utilities</a>.

#### Allow sending of clipboard contents?
An app running in the terminal can request that the terminal transmit the clipboard contents to it. Since this is a security risk, it normally requires you to consent each time.

#### Triple-click selects entire wrapped lines
If enabled, a triple click selects a whole line, even if it was longer than one row in the terminal. If off, then triple click selects exactly one row.

#### Double-click performs smart selection
If enabled, double click performs smart selection instead of word selection as is standard on macOS.

#### Automatically enter copy mode on Shift+Arrow key with selection
If enabled, pressing shift-left or shift-right will enter copy mode when a selection exists.

#### Characters considered part of a word
When you double-click in the terminal window, a “word” is selected. The menu beside this setting chooses how words are defined:

  * *List of Characters* - The OS's algorithm for word selection is used, but it's extended to also include the characters in the field. For example, by adding `/` to this field, double-clicking on a `path/like/this` would select the entire path instead of just one component.
  * *Regular Expression* - A word is text that matches the regular expression in the field.

#### Clicking on a command selects it to restrict Find and Filter
When enabled, clicking on a command dims other commands and then Find, Filter, and Select All operate only on the selected command. This requires shell integration.

#### When pasting a dropped filename, wrap it in double quotes
When enabled, dropping a file into a terminal will ensure that its name is always quoted with `"`.

<hr>
### Window

#### New window placement
Chooses where new windows open and how big they are:

  * *Let macOS decide the position of new windows and use size from profile* - macOS places the window. Its size comes from the profile's columns and rows.
  * *Remember the position of previously closed windows and use size from profile* - This is the default. The window opens where a previously closed window was, and its size comes from the profile.
  * *Remember the size and position of previously closed windows* - The window takes both the size and the position of a previously closed window.
  * *Smart Window Placement* - New windows open where there is the most free space, so they overlap existing windows as little as possible.

Window positions are remembered per profile, so a new window opens where the last window using its profile was.

#### Adjust window when changing font size
If enabled, a change to a session's font will cause the window to grow or shrink.

#### Zoom maximizes vertically only
If enabled, the green “Zoom” button expands a terminal window vertically but does not affect its width. This can be overridden by holding down shift while clicking the zoom button.

#### Native full screen windows
If enabled, fullscreen windows will animate into a special desktop, as is typical in macOS. If disabled, fullscreen windows will instantly go fullscreen without changing desktops.

#### Each tab may have its own window title
The OSC 0 and OSC 2 control sequences set the window title. This setting controls whether such a control sequence changes the window title associated with all sessions in the window, or only with the one in which it was received.

<hr>
### Settings

#### Load settings from a custom folder or URL
If enabled, iTerm2 will load its settings from the specified folder or URL. Besides settings, iTerm2 can also sync your snippets, global notes, and session icon customizations through the folder. The first time this happens you'll be asked to consent, and if the same data was changed on more than one machine you'll be asked how to resolve the conflict.

#### Save changes
When you've turned on *Load settings from a custom folder or URL*, this menu chooses when changes you make to your settings are written to the custom folder: *Automatically* (as soon as you make them), *Manually* (the default; only when you click *Save Now*), or *When Quitting*.

#### Export All Settings and Data… / Import All Settings and Data…
If you need to back up/restore all of your settings, such as when moving to a new computer, use these buttons. The following are included:

 * Python API Runtimes
 * Secure user defaults (settings that require your password to change), including the Python API authorization setting
 * Everything in the Settings window
 * The contents `~/.iterm2`, such as shell integration scripts.
 * The contents of `~/Library/Application Support/iTerm2` which has your toolbelt notes, dynamic profiles, and more.
 * Python API scripts
 * Optionally, passwords saved in the Password Manager

When the Password Manager keeps passwords in the Keychain, the export's save panel has a checkbox, *Include saved passwords (encrypted with a passphrase)*. If you turn it on, you'll be asked to authenticate and to choose a passphrase, and the passwords are stored encrypted in the export file. When you import a file that includes passwords, you'll be asked for that passphrase; cancel to import everything else without them.

Importing may install Python runtimes and update secure settings, which may require your password, and then restarts iTerm2 to finish.

#### Erase All Settings and Data…
Offers to export your settings and data first, then erases everything: your preferences, profiles, saved sessions, scripts, and the contents of `~/.iterm2` and `~/Library/Application Support/iTerm2`. iTerm2 quits immediately afterward. Items stored in the macOS Keychain (such as the AI API key and Password Manager entries) are not erased.

<hr>
### tmux

#### Open tmux windows as tabs in the attaching window
When enabled, tmux windows open as tabs in the window where you started tmux integration (where you ran `tmux -CC`).

#### When attaching, open unrecognized windows in
When the setting above is off, this menu defines how tmux windows should be mapped to native constructs. When attaching to a tmux session with the tmux integration, tmux windows not seen by iTerm2 before will open in either new *Windows* or *Tabs in a new window*, as specified by this preference.

#### Automatically bury the tmux client session after connecting
When the tmux integration is entered by running tmux -CC, the window in which that command was run will be <a href="documentation-buried-sessions.html">buried</a>.

#### Use “tmux” profile rather than profile of the connecting session
This used to on by default, but is no longer so as of version 3.3. When enabled, a copy of the Default profile is created, called `tmux`. When using tmux integration all tmux sessions will use this profile.

When disabled, the profile of the session in which you ran `tmux -CC` will be used for all tmux sessions.

#### Status bar shows tmux status bar content, not native components
When enabled, the status bar will contain the same content as the tmux status bar in its text-mode UI. When disabled, the status bar defined in the profile used for a tmux integration session will be used. This requires tmux 2.9 or later.

#### Pause a pane if catching up would take longer than (seconds)
When both a tmux integration and tmux text-mode UI client are attached to the same tmux session, the text-mode UI can sink data much faster than tmux integration can because it drops information between frames. In this case, a large buffer can grow in the tmux integration window. Once the time to catch up exceeds this number of seconds, the tmux integration session will be paused. That means it stops receiving new data. While paused, no more data will be added to its buffer and may be lost forever. You will be prompted by a notification at the top of the window to unpause the session. This feature is only available in tmux 3.2 and later.

#### Warn before pausing
If enabled, a notification is shown when a pause is projected to occur within half of the pause deadline. See *Pause a pane if it would take more than X seconds to catch up* for more detail on pausing.

#### Unpause automatically
When enabled, this unpauses the tmux session as quickly as possible after it is paused by tmux. It does not completely eliminate the possibility of data loss.

#### Mirror tmux paste buffer to local clipboard
tmux has a “paste buffer” which acts like its clipboard. When this option is enabled, the contents of the tmux paste buffer are copied into the system clipboard.

### Experimental

#### Enable support for right-to-left scripts
When enabled, right-to-left scripts such as Arabic and Persian are reordered for display (bidi reordering) and their letters are joined in cursive form, instead of being drawn as plain left-to-right text. This setting also enables ligature support in the GPU renderer. This is on by default.

#### Use SSH integration for ssh: URLs
If enabled, use [SSH integration](https://gitlab.com/gnachman/iterm2/-/wikis/SSH-Integration) when opening an SSH URL.
