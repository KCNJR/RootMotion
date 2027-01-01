# Jazz Roots

A jazz harmony practice app with a backing band. Pick a song form (blues, rhythm changes, modal AABA) or a root-motion pattern, a key, a tempo and a feel, and play along through all twelve keys.

It is a plain web app with no build step. `index.html` holds the whole app, and the two `samples-*.js` files hold the recordings.

## Use it on an iPhone

1. Open the site in Safari.
2. Tap Share, then Add to Home Screen.
3. Open Jazz Roots from the Home Screen. After the first full load it also works offline.

## Change it

Edit `index.html` and push. If you change a samples file, raise `VERSION` in `sw.js` so phones pick up the new one.

The iPhone app is in [ios](ios/README.md).

See [SPEC.md](SPEC.md) for features, musical rules and version history.

## Recordings

Trimmed, retuned and equalized for this app. Keep these credits in the app and here.

| Instrument | Source | License |
|---|---|---|
| Grand piano | [Salamander Grand Piano](https://github.com/sfzinstruments/SalamanderGrandPiano), Alexander Holm | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) |
| Rhodes | [jRhodes3d](https://github.com/sfzinstruments/jlearman.jRhodes3d), Jeff Learman | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) |
| Double bass | [1958 Rubner double bass](https://github.com/sfzinstruments/dsmolken.double-bass), D. Smolken | CC0 |
| Drums, sticks | [Virtuosity Drums](https://github.com/sfzinstruments/virtuosity_drums) | CC0 |
| Drums, brushes | [Swirly Drums](https://github.com/sfzinstruments/karoryfer.swirly-drums), Karoryfer | CC0 |
| Percussion | [VCSL](https://github.com/sgossner/VCSL), Versilian Studios | CC0 |
