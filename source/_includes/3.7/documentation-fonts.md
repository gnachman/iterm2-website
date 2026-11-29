While iTerm2 does not require monospaced fonts, they look much better than proportionately spaced fonts.

iTerm2 has the capability of rendering text with thin strokes to improve readability. You can change how this works in the **Text** panel of the **Profiles** tab of **Settings**.

You can also specify a "non-ASCII" font in the **Text** panel of profile Settings. This font will be used for all code points greater than or equal to 128 or for characters with combining marks.

Some fonts, such as FiraCode, support ligatures if enabled in iTerm2. You can enable ligatures in **Settings > Profiles > Text**. Ligatures are rendered using CoreText's text shaping, which is slower than the fast path used for ordinary text. The GPU renderer supports ligatures as long as *Enable support for right-to-left scripts* in **Settings > General > Experimental** is on (the default); with that setting off, ligatures turn off the GPU renderer.
