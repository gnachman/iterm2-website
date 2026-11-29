iTerm2 Buddy is an iOS app that pairs with your Mac so you can interact with iTerm2 from your phone. Once paired, you can browse your sessions, watch their output live, and type into them; carry on an [AI chat](documentation-ai-chat.html); answer iTerm2's warnings; and receive terminal alerts on your iPhone, even when the two devices are on different networks. Features that are new on the Mac side may also need an up-to-date version of iTerm2 Buddy.

## Pairing

To pair a device, choose **iTerm2 > Companion Device Settings**. The first time you set this up, iTerm2 opens a guided wizard, **Set Up a Companion Device**, that walks you through the whole process:

1. It asks how you want to use the companion:
    - **Set Up with AI Features** lets you chat with the orchestrator and per-session agents from your phone.
    - **Terminal Viewing & Control Only** lets you browse sessions, watch live output, and type from your iPhone, with no AI plugin or API key needed. Chat features appear disabled in iTerm2 Buddy, with an explanation, until you turn AI on in **Settings > General > AI**.
2. It installs the plugins it needs (the AI and Companion plugins, or just the Companion plugin) and turns those features on. (After this, iTerm2 can send data off the Mac, but only with your explicit consent.) If you chose AI features, this step also takes your AI provider and API key, unless AI already works or you chose a model yourself in **Settings > General > AI**, in which case it uses that model. If that model still needs an API key or other setup, the wizard says so and lets you install now and finish setting up the model later.
3. It helps you install iTerm2 Buddy on your iPhone.
4. It shows a pairing QR code. On your phone, open iTerm2 Buddy and tap Scan. On the Mac, click **Show Pairing Code** (macOS asks you to authenticate first) and point the phone's camera at the code.
5. It asks you to type the 6-digit code shown on your phone, which verifies that you are pairing with your own device.

Once you have paired before, choosing **Companion Device Settings** opens the settings window directly instead of the wizard.

Paired devices connect through a relay, so they can reach each other even when the Mac and phone are on different networks. The connection is end-to-end encrypted over a Noise channel, so your data is visible only to your own devices and not to the relay.

## Sessions

iTerm2 Buddy lists your sessions, and the list updates live as sessions are opened, closed, or renamed on the Mac. Open a terminal session to watch its output live, shown as a live video feed. The feed's bitrate scales with the window's resolution, so quality tracks the size of the window rather than being pinned to a fixed rate. From the phone you can type into the session, paste text, and copy its selection.

You can also control web browser sessions from your phone: tap, scroll, and type into the page, and use back, forward, reload, and an address field. The phone's keyboard comes up when a text field on the page has focus.

## Answering Warnings

When iTerm2 shows a warning while you are away from your Mac, iTerm2 Buddy stays connected, shows the warning, and lets you answer it. This includes warnings that offer to not ask again and ones that ask for a password, such as a password manager's master password or an scp password. Other kinds of dialogs, and buttons that only make sense at the Mac (for example, ones that open a file panel or another window), can't be answered from the phone; for those, iTerm2 Buddy says that the Mac is waiting instead of appearing disconnected.

## AI Chat

With AI features set up, you can read and continue your AI chats from the phone. Editing or deleting a message on the Mac also updates the phone, and you can delete messages from the phone. [Watches and timers](documentation-ai-chat.html#watches) can send a push notification to your phone when they fire.

While watching a session, you can also send a message to the AI about it. The message goes to the chat linked to that session (its most recent one, or a new chat). The first time you do this for a session, unless that chat already sends the session’s terminal state and screen automatically, iTerm2 Buddy asks “Share This Session with the AI?”: **Allow** includes the session’s terminal state and current screen with your messages by setting that chat’s [Check Terminal State and View Contents](documentation-ai-chat.html#linked-sessions) permissions to Always Allow (and allowing iTerm2 to send them automatically); **Not Now** sends the message without them and doesn’t ask again for that session until iTerm2 Buddy restarts. You can change this later in the chat’s permissions on the Mac.

## Push Notifications

The Companion app can receive push notifications for terminal alerts. To enable this for a profile, open **Settings > Profiles > Terminal**, click **Filter Alerts**, and turn on **Send alerts to paired iPhone**. With this on, the profile's “alert on next mark” and Post Notification triggers also notify your phone. See [Terminal profile settings](documentation-preferences-profiles-terminal.html) for the alert options this filters.

A script can send a push notification of its own with `it2 notify title body`. See [it2](documentation-utilities.html).

These pushes are content-free: the notification that travels through the relay and Apple's servers carries no message text. Instead, it wakes the phone, which then fetches the alert text over the encrypted Noise channel. As a result, neither the relay nor Apple sees the content of your alerts.

## Muting

You can mute a chat from iTerm2 Buddy. A muted chat sends no push notifications, and its messages are withheld from the phone, until you unmute it.
