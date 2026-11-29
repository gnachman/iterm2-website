## Profiles
### Text

#### Cursor
This lets you select a cursor shape.

#### Shadow
This option is available for the underline and vertical bar cursors. It improves their visibility by adding a second line in a constrasting color next to the regular cursor.

#### Blink
If checked, the cursor will blink slowly to improve visibility.

#### Smooth blink
When enabled, the cursor fades smoothly in and out instead of toggling abruptly on and off. Click *Configure* to tune the fade-in and fade-out durations, the easing, and how long the cursor dwells fully visible and fully hidden. It is available only when *Blink* is on, and is off by default.

#### Animate large movements
If enabled, when the cursor jumps a long way it is drawn with a stretching animation to make it easier to follow. It animates only jumps that happen within a second of your last keystroke or mouse action (adjustable in **Settings > Advanced**), so a program redrawing the screen on its own doesn’t leave streaks. Off by default.

#### …but only in interactive apps
When enabled (the default), *Animate large movements* applies only while an interactive app (one using the alternate screen, like vim) is running. When disabled, cursor jumps are animated everywhere.

#### Smooth-typing animation
This makes the cursor slide smoothly to its new position when it moves one cell sideways, as when you type. It works with the underline and vertical bar cursors, and with the box cursor when GPU rendering is on (**Settings > General > Magic > GPU rendering**); with the box cursor and GPU rendering off it is unavailable. It is distinct from *Animate large movements*, which stretches the cursor across long jumps. Off by default.

#### Hide when keyboard focus lost
If enabled, the cursor will become invisible when the terminal does not have keyboard focus.

#### Allow italic text
If selected, text with the italic attribute set will be rendered in italics. The font you select must have an italic face.

#### Allow blinking text
If selected, text with the blink attribute set will actually blink. Oh, the humanity.

#### Draw bold text in bold font
If selected, bold text will be drawn in a bold version of the selected font. If the font does not have a bold version, then a bold appearance is simulated by "double striking" the text: that is, drawing it twice, shifting it one pixel horizontally the second time.

#### Use built-in Powerline glyphs
When enabled, iTerm2 renders Powerline glyphs itself rather than using what is built-in to the font. These glyphs tend to line up better with other elements than font-provided glyphs.

#### Use thin strokes for anti-aliased text
Anti-aliased text will be drawn with thinner strokes by default on Retina displays when the background color is darker than the foreground color. The effect may be more or less visible depending on your particular hardware and OS version. You can configure when thin strokes are used depending on display type and colors.

#### Use Unicode Version 9+ Widths
Unicode version 9 offers better formatting for Emoji. If your applications have been updated to use these tables, you should enable this setting.

#### Ambiguous characters are double-width
Some characters (e.g., Chinese ideograms) are double-width, and take two cells to display. Other characters (e.g., Latin letters) are single width and take only one cell to display. There is another category of characters known as "ambiguous width". One example of ambiguous-width characters are Greek letters. Depending on your application, you may prefer to display them as double-width or single-width. If most of the text you deal with is double-width, then you should enable this setting as it will help things to line up correctly in that context.

#### Normalization
This affects how text is processed on input. Most users will want no normalization. HFS+ normalization preserves the fullwidth attribute of composed characters. 
#### Regular font
ASCII text (latin letters, numbers, and some symbols) will be drawn using this font. Select "Anti-aliased" to draw the text with smooth edges.

#### Non-ASCII font
All non-ASCII text (many accented Latin letters, non-Latin text, less-common symbols, and thousands of miscellaneous unicode characters) will be drawn with this font. It is recommended that you use the same point size for both regular and non-ASCII fonts. Select "Anti-aliased" to draw the text with smooth edges.

#### Ligatures
When enabled and you have a font that supports ligatures (such as FiraCode) then text will be rendered with ligatures. Ligatures use a slower text-shaping API, so drawing is somewhat slower. The GPU renderer supports ligatures as long as *Enable support for right-to-left scripts* in **Settings > General > Experimental** is on (the default); if you turn that setting off, enabling ligatures turns off the GPU renderer for the session.

#### Contextual Alternates
For ligature-capable fonts, the font picker's options menu includes a *Contextual Alternates* (calt) toggle. Some fonts use contextual alternates to produce substitutions you may not want (for example, Monaspace renders `[]` as a checkbox). Turning this off for the profile disables those substitutions while leaving ordinary ligatures alone.

#### Special Exceptions
When the non-ASCII font is enabled you'll have the option to manage special exceptions. A special exception is a rule that maps a range of codes from another font into the terminal, possibly at a different range. This is useful if you work in multiple languages. For example, if you want to use a different font for Korean versus Chinese, you could create special exceptions for Korean characters to pull from a different font.

This is more frequently used by Powerline (or "nerd font") users to mix graphical characters from different fonts. After opening the Special Exceptions panel, you can use the `Install Nerd Font Bundle` to get a good default configuration of powerline glyphs from a number of fonts.

You can import and export special exceptions to share them with others.

