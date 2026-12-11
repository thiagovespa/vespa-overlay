# Vespa Overlay
Vespa Gentoo Overlay

## How to add to your Gentoo:

```
sudo eselect repository enable vespa
```

To sync:
```
sudo emaint sync -r vespa
```

## Packages
- `media-video/clivcut`: open-source video editor ([clivcut](https://github.com/thiagovespa/clivcut)).
  `sudo emerge media-video/clivcut` (or `=media-video/clivcut-9999` for the git version).
  USE flags: `whisper` (local captions), `onnx` (local AI tools), `tts` (AI voice, 9999 only), `vulkan`.

- `app-misc/sgk3-rgb`: lighting, macros and key remapping for the Sharkoon SKILLER MECH SGK3 keyboard ([sgk3-rgb](https://github.com/thiagovespa/sgk3-rgb)).
  `sudo emerge app-misc/sgk3-rgb` (or `=app-misc/sgk3-rgb-9999` for the git version).
  USE flags: `gui` (GTK 4 interface, default).

## TODO: Future releases
- Prover9 Mace 4 GUI
- Fork of [PDFMod](https://wiki.gnome.org/Attic/PdfMod#:~:text=PDF%20Mod%20is%20a%20simple,documents%20via%20drag%20and%20drop.)
