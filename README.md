# mpv-sub-auto-margins

An mpv script that enforces left-right margins for ASS subtitles,
making long lines wrap past a certain width instead of letting them
span the entire window's width.

While you can pass options to mpv like
`sub-ass-force-style='MarginL=250,MarginR=250'`, the correct numbers to
obtain the same effects always change depending on the resolution
and ASS properties. This script automatically calculates them and sets the
option when you open a video.

## Installation

Git clone or click **Code** → **Download ZIP** and then extract into your mpv
scripts folder (usually `%APPDATA%\mpv\scripts` or `~/.config/mpv/scripts`).

## Configuration

By default, 20% of the video's width are applied as margins. To change this,
create a `sub-auto-margins.conf` file in your script-opts folder
(usually `%APPDATA%\mpv\script-opts` or `~/.config/mpv/script-opts`).
with the line:

    margin_percent=20

Set the number to your taste and restart mpv.
