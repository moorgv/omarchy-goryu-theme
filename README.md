# Goryu — Omarchy Theme

*Goryu* (五龍) means five dragons. This is a dark theme for [Omarchy](https://omarchy.org/) where the world is ink and only the dragons have color: crimson, jade, pale, black and gold. Every wallpaper paints itself with a brush, and then the dragon wakes up.

![Goryu preview](preview.png)

## Install

```bash
omarchy theme install https://github.com/moorgv/omarchy-goryu-theme
```

One command gives you colors in every app, gradient window borders, bar, menus, lock screen, five wallpapers and their intros. Made for Omarchy 4.6 and later. Change background with `Super + Ctrl + W`. The download is about 150 MB, because five dragons in 4K take their space.

Want rounded corners, shadows and a border that swims round the window? See [window effects](#optional-window-effects).

## Wallpaper intros

![The five wallpaper intros, one after the other](intros-preview.webp)

*Each intro plays at login or when you change background, then rests on the still image.*

## Wallpapers

All are 5120×2880, and composed so that the dragon stays in view on ultrawide screens. The five dragons are the five elements of Chinese tradition.

| File | Dragon | Element | In the intro |
| --- | --- | --- | --- |
| `1-crimson-tower` | 赤龍, the crimson dragon | 火 fire | Breathes a storm of fire over a lone swordsman, who splits it with his blade |
| `2-jade-gate` | 青龍, the jade dragon | 木 wood | Pours out of an old torii gate and rears up over a pilgrim with a lantern |
| `3-pale-moon` | 白龍, the pale dragon | 金 metal | Comes down from the moon and buries a field of swords in frost |
| `4-black-sea` | 黒龍, the black dragon | 水 water | Swallows the lightning, next to a very small ship |
| `5-golden-pearl` | 黄龍, the golden dragon | 土 earth | Snatches the burning pearl and comes straight at you, while a monk looks on |

### How the intros work

The painter Zhang Sengyou, so the story goes, left the eyes off the dragons he had painted on a temple wall, because with eyes they would fly away. Nobody believed him. He dotted the eyes, the wall cracked, and the dragons were gone.

That is what happens on your screen. Broad wet strokes lay down the sky. One single brush stroke draws the whole dragon from tail to head, the way the *ippitsu-ryū* painters of Nikkō do it. Then the eye is dotted, color runs out of it along the body, and the dragon comes alive. When it has said what it wanted to say, it curls back into its place. A red seal is pressed into the paper, 五龍, and the painting is signed. It ends exactly on the wallpaper, so nothing keeps running afterwards.

The intros are 3840×2160 at 60 fps (H.264), in `backgrounds/intros/`. **They contain bright glows, fire and lightning.** Turn them off with `omarchy theme bg intro disable`.

## Colors

Your terminal has five dragons too.

| Role | From | Hex | Contrast on background |
| --- | --- | --- | --- |
| Background | Wet ink | `#13181b` | – |
| Foreground | Bare *washi* paper | `#d2d4cb` | 11.9:1 |
| Dark foreground | Thin ink | `#959e9c` | 6.5:1 |
| Muted | Mist | `#64727a` | 3.6:1 |
| Accent | 赤龍, the fire of the crimson dragon | `#e5533d` | 4.8:1 |
| Red | 赤龍, its scales | `#e0555c` | 4.8:1 |
| Orange | The lit windows of its tower | `#e58c4f` | 7.0:1 |
| Yellow | 黄龍, the golden dragon | `#d9ae5f` | 8.7:1 |
| Green | 青龍, the jade dragon | `#5fb596` | 7.3:1 |
| Cyan | 白龍, the breath of the pale dragon | `#7ab3b8` | 7.6:1 |
| Blue | Moonlight on the swords | `#8fabd1` | 7.6:1 |
| Magenta | 黒龍, the lightning inside the black dragon | `#a78ce2` | 6.4:1 |
| Brown | Old temple wood | `#93705a` | 4.0:1 |

### How they were made

The pictures and the dragons' movements are AI-generated, and then taken apart and put together again with code written for this theme.

1. The scenes were painted with Grok, repainted many times, retouched, and enlarged to 5K with Kandinsky Image SR. Every dragon also got one more painted pose: the roar.
2. MiniMax H3 moved four of the dragons from the wallpaper to the roar and back again, and LTX-2.5 painted every frame of them anew in higher resolution. The pale dragon is LTX-2.5 all the way. RIFE then filled in the frames up to 60 a second.
3. A small renderer does the rest: it cuts out each dragon, finds its spine and paints along it in one stroke, burns the ink away scale by scale, throws embers, leaves, snow, rain and gold, and presses the seal. Where the scenery stands still, it keeps the brushwork of the painting instead of the film.

Powered by MiniMax H3.

## Files

- `colors.toml`: the palette. Omarchy generates the colors of terminals, editors, the browser and more from it.
- `shell.toml`: the bar, menus, notifications and lock screen. It replaces the generated file, so change its colors together with `colors.toml`.
- `btop.theme`: btop where idle is ink, and the harder the machine works the more of the dragon you see.
- `hyprland.lua`: borders, gaps, rounding, shadows, blur and animations. Optional, see below.

## Optional: window effects

For safety, Omarchy never loads `*.lua` files from an installed theme, since they run as code when you log in. `hyprland.lua` is therefore left out, and your own gaps, corners and blur stay as they are. It adds:

- a border whose colors swim once round the window that gets focus
- slightly rounded corners and shadows like bleeding ink
- terminals and Files at 90% opacity when not focused (Omarchy's default is 96%), so the dragon shows through
- blur behind menus and other see-through surfaces. Foot only blurs what is behind it if you choose Glassy windows in Omarchy
- workspaces that move like a brush: a fast pull, then a long soft lift

What you have chosen in Omarchy's own settings, such as sharp corners, still wins.

If you want those too, read through `hyprland.lua`, then use your own copy of the theme instead:

```bash
omarchy theme remove goryu
git clone https://github.com/moorgv/omarchy-goryu-theme ~/Projects/omarchy-goryu-theme
ln -sT ~/Projects/omarchy-goryu-theme ~/.config/omarchy/themes/goryu
omarchy theme set goryu
```

## License

[MIT](LICENSE)
