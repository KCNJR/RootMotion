# Jazz Roots: Functional Specification and Version History

**Platform:** Web app, on GitHub at `KCNJR/RootMotion`: `index.html`, with `samples-rhythm.js` and `samples-keys.js` beside it. Installs to the iPhone Home Screen and works offline. The iPhone app in `ios/` wraps the same files
**Owner:** Kevin Nortness
**Updated:** Jan 1, 2027

## 1. Product

Jazz Roots is a harmony practice app. It shows a root-motion pattern in any key and plays a backing band behind it, moving through all twelve keys.

Priorities, unchanged from the iOS spec:

- **Dignified sound.** Warm electric piano, upright-style bass, restrained cymbals.
- **Accurate pitch.** Every note locks to standard concert pitch (A = 440).
- **No fragile files.** Recordings ship with the app, already trimmed and tuned. If they don't load, the built-in synth plays instead.
- **Stability first.** The band can be stripped back to plain organ triads at any time.

## 2. Features

| Area | Behavior |
|---|---|
| Song forms | Basic blues, jazz blues, minor blues, Bird blues, rhythm changes, modal AABA. Each opens in its usual key and has its own setting for choruses before a key change (starts on Stay) |
| Patterns | 19 patterns in 6 groups, each with two versions |
| Chord color | Basic 7ths, Standard, Altered |
| Keys | 12, ordered by 4ths, 5ths, or half steps, whole steps, minor 3rds or major 3rds in either direction, or random |
| Key change | Automatic after 1, 2 or 4 times through, or never |
| Band | Five steps: organ triads, piano, add bass, add ride, full band |
| Feel | Swing, two-feel, ballad, jazz waltz, shuffle, bossa, Afro-Cuban, funk, second line, Afrobeat. Each remembers its own tempo |
| Energy | Laid back, easy, driving |
| Chorus shape | Build (grows over 32 bars) or steady |
| Drummer plays with | Auto (brushes on ballads), sticks, brushes |
| Piano rhythm | Varied, Charleston, off-beat push, held |
| Piano sound | Recorded grand, recorded Rhodes, synth electric piano, synth organ |
| Bass and drums | Recorded or synth |
| Transport | 50 to 240 BPM, 2, 4 or 8 beats per chord (3 or 6 in waltz), optional count-in |
| Display | Chord cards, beat dots, lit keyboard with note names, twelve-key sheet, roman numerals |
| Mixer | Sustain, piano, bass, drums and room (reverb) |
| Ending | End finishes the chorus and lands on a last chord. Press it again to cancel. Stop is still immediate |
| Guide | Quick start, chord symbols, band settings, practice ideas, credits. Opens from the header, and from the tab bar on phones |
| Shortcuts | Space plays and stops, E ends, left and right arrows change key, click a chord to hear it |

Settings are remembered in the browser.

## 3. Musical rules

### Piano voicings
Rootless: 3rd, 7th and a color tone. Some extended chords use a fourth note. The app tries every inversion between F3 and C5 (MIDI 53 to 72) and picks the one that moves least from the previous chord.

*Changed from the iOS spec.* The old rule moved whole voicings by octaves to fit MIDI 55 to 68. A voicing from the 3rd to the 9th spans 10 or 11 semitones, so it fits that window in only 3 or 4 of the 12 keys. The old spec also labeled MIDI 68 as E4. MIDI 68 is A♭4; E4 is 64.

### Bass
Beat 1 is the root (F1 to B2), except in Afro-Cuban, where the root arrives early on beat 4 and is held over the barline. Lines stay between E1 and E♭3.

- **Swing:** each four-beat line is newly made. Beat 2 is a scale or chord tone, beat 3 a chord tone, beat 4 approaches the next root by half step or from its fifth. Every option is scored for smooth motion with a little chance added. Skipped notes appear more often as energy rises.
- **Two-feel:** root and fifth (sometimes the third) in half notes, with occasional pickups.
- **Ballad:** the two-feel line, at ballad tempo.
- **Waltz:** a dotted half note, or root and fifth, when laid back. Walks in three otherwise.
- **Shuffle:** walks like swing.
- **Bossa:** root and fifth in the dotted bossa rhythm.
- **Afro-Cuban:** tumbao, on the and of 2 and on 4.
- **Funk, second line, Afrobeat:** a fixed two-bar riff that starts on the root and adapts to each chord. Second line is root, third and fifth.
- Pedal patterns stay on the key's root and fifth.

*Changed from the iOS spec.* The old rule was "typically +4 and +7" under every chord, which put a major 3rd under minor chords.

### Drums
Each bar picks its own ride pattern and snare comments. Feathered kick in swing, cross-stick clave in bossa. Afro-Cuban is in 2-3 son clave with cascara and conga tumbao. Funk has a hard backbeat with ghost notes and sixteenth-note kicks. Second line is a parade beat: clave accents and press rolls on the snare, the "big four" on beat 4 of every second bar, and upbeats between straight and swung. Afrobeat is one repeated bar from Kevin's own description of Tony Allen's part on "Opposite People": eight identical closed hi-hat eighths (the 4th, 5th and 6th were open at first, but too obtrusive); kick on the first two sixteenths of every beat; snare on the 4th sixteenth of beat 1, the 3rd and 4th of beat 2 and the "and" of 3; low tom on the "and" of 4. Driving adds shekere. 105 BPM, straight. Like bossa and Afro-Cuban, these three always use sticks. Brush parts keep a stir going under snare taps. A fill leads into each new key, answered by a sizzle cymbal. Laid back has no fills. With Build on, fills also mark each 8-bar section.

### Piano
Phrases are drawn from a set for each energy level, never the same one twice in a row. An upbeat just before a chord change plays the next chord, and the following downbeat is left out.

### Two chords in a bar
The piano always plays both. Bars with two chords use their own phrases (`SPLIT`), and `compBar()` checks that every chord gets a hit, adding one on the chord's own downbeat if a phrase would miss it. An early hit just before a change counts for the chord it lands on.

### Pedal
Notes ring past their written length and fade slowly. The Sustain slider sets how long. Bossa plays drier, and Afro-Cuban, funk and Afrobeat nearly dry.

### Song forms
Charts are written as text in `FORMS`, bars separated by |. Two chords in a bar get two beats each (two and one in waltz). Drums fill at the end of every section. When a chord lasts several bars, a walking bass may start the later bars on the 3rd or 5th, and the piano sometimes changes inversion. Minor forms use C♯, F♯ and G♯ in place of D♭, G♭ and A♭.

### Chorus shape
Build has four stages. Patterns take 32 bars, a blues takes four choruses, and a 32-bar form takes two: one energy level down (swing starts in two-feel), then two at the chosen level, then one level up. Loudness rises with it.

### Ending
After End, the current time through becomes the last. The last bar has a fill and slows down for some feels: ballad most, then waltz, two-feel and bossa. Then the band lands together on the I chord in an open voicing (6/9, 13 or m6 at Standard color), rolled slowly for ballads, and rings for about 5 seconds. Afro-Cuban, funk and Afrobeat end on one short hit. A short pattern already on its last chord goes around once more first. Speeds are in `SLOW`, and the last chord is in `endingEvents()`.

### Time
Upbeats are swung as triplets up to 150 BPM, then straighten gradually. Each player has a few milliseconds of looseness in the full band. The simpler steps play exactly on the beat.

## 4. Code layout

The app is in labeled sections: 1 Patterns, 2 Harmony, 3 Rhythm, 4 Sound, 5 Transport, 6 Interface.

- To add a song form, copy an entry in `FORMS`. New chord names go in `CHORD`.
- To add a pattern, copy an entry in `PATTERNS`. Chords are `[semitones above key, roman numeral, basic, standard, altered]`.
- To add a chord quality, add a row to `Q`.
- Piano phrases are in `PHRASES` and `BOSSA`, ride patterns in `RIDE`, snare in `SNARE`, fills in `FILLS`. Other feels: `BALLAD`, `WALTZ`, `SHUF`, `MONTUNO`, `CLAVE`, `CASCARA`.
- Funk, second line and Afrobeat are written as text grids in `GROOVE`, with kick, snare, hi-hat, bass and piano side by side. Each has one laid-back groove and two or three others that take turns every eight bars.
- Instrument loudness is in `LEVEL`.
- `beatEvents()` decides what is played. `Band` decides how it sounds.

## 5. Version history

| Version | Date | Notes |
|---|---|---|
| V1 web | Sep 30, 2026 | 15 patterns, 12-key sheet, no sound |
| V2 web | Oct 2, 2026 | 6 patterns, ascending and descending variants |
| V3 web | Oct 2, 2026 | 14 patterns with both directions, three chord colors. Deceptive cadence dropped |
| iOS, AVFoundation | Oct 8, 2026 | Commit `09f8365`, "Busted before Audiokit". Jumbled, out-of-tune playback |
| iOS, AudioKit 5.7.2 | after Oct 8, 2026 | Rebuilt on a SoundFont. Built, but full band still jumbled. Cut back to organ triads |
| **V4 web** | Dec 30, 2026 | V3 content plus the iOS band, all synthesized. iOS work set aside |
| **V5 web** | Dec 30, 2026 | Smoky redesign. Recorded instruments. Three feels, three energy levels, generated bass lines, fills |
| **V6 web** | Dec 30, 2026 | Sustain pedal, new double bass, brushes, four more feels, 32-bar chorus shape, cleaner output stage |
| **V6.1 web** | Dec 30, 2026 | Rhodes rebuilt: correct loudness layers, no vibrato, two tones |
| **V6.2 web** | Dec 30, 2026 | One Rhodes (the brighter one). Home Screen app: icon, full screen, offline, screen stays on while playing. Moved to GitHub |
| **V7 web** | Dec 31, 2026 | Six song forms with lead-sheet charts. Play and tempo stay pinned to the bottom of the screen |
| **V7.1 web** | Dec 31, 2026 | End button and proper endings |
| **V7.2 web** | Dec 31, 2026 | Piano never skips a chord, including bars with two |
| **V8** | Jan 1, 2027 | Native iPhone project in `ios/`. Fonts are bundled, so nothing loads from outside |
| **V8.1** | Jan 1, 2027 | Three feels added: funk, second line, Afrobeat |
| **V8.2** | Jan 1, 2027 | First build in Xcode 27.3. Own font for flats and sharps, sound starts off the main thread |
| **V8.3** | Jan 1, 2027 | Every pattern’s theory and tune list checked and rewritten. Four patterns added: ii-V chains, II7 and the bridge to IV, iii-VI and Dameron turnarounds, minor lines. New Afrobeat groove |
| **V8.4** | Jan 1, 2027 | Afrobeat rebuilt from Kevin's description of the original drum part |
| **V9** | Jan 1, 2027 | New look: logo and app icon (keys with roots), one-line description, player bar docked at the bottom, tabs on phones (Chart, Band, Library), built-in Guide. All ten key orders. No change to how the band plays |

### V6.1 Rhodes fix
- The recording numbers its layers from hardest (1) to softest (5). V5 and V6 had them reversed, so gentle playing triggered a barky, Wurlitzer-like strike. V6.2 plays 4 for soft notes and 3 for louder ones.
- Removed the added stereo tremolo, on the synth electric piano too.
- A gentle lift around 1.5 kHz brings out the bell.

### Changes in V6 from listening notes
- **Piano and Rhodes too short:** added the pedal and Sustain slider, and more room on the piano.
- **Bass sounded canned:** the old recording had almost nothing above 1 kHz. Replaced with a brighter one that has three loudness levels and up to three takes per note. The output stage was also squashing peaks, which is fixed.

### V4 corrections to V3
- "Descending" variants of the major and minor cadences actually moved up in 4ths (I, IV, ♭VII). Now ♭VII, IV, I.
- Chord roots are spelled by scale degree. The key of C showed A♯7 and D♯7 for B♭7 and E♭7.
- Fixed broken chord symbols in the altered turnaround (`AVI7(alt)`) and in pedal chords (now `D♭Δ7/C`).
- The twelve-key sheet now follows every key order, not just two of them.
- Restored the deceptive cadence from V1.
- Ascending Coltrane motion text corrected: down a half step to the V7, then up a 4th.
- Song references corrected for the Coltrane (ascending), whole-step, and descending cadence patterns.

### Checked in V6
- Notes for every pattern, direction, key, chord color, feel, energy and chord length.
- Tuning of sampled piano, Rhodes and bass notes as played: within 4 cents. Raw bass recordings were up to 19 cents flat and are corrected.
- No clipping with every volume at maximum.

## 6. Recordings and licenses

| Instrument | Source | License |
|---|---|---|
| Grand piano | Salamander Grand Piano, Alexander Holm | CC BY 3.0, credit required |
| Rhodes | jRhodes3d, Jeff Learman (1977 Mark I Stage 73) | CC BY 4.0, credit required. The author changed it from non-commercial on Nov 22, 2026, and the license names apps as allowed |
| Double bass | 1958 Rubner double bass, D. Smolken | CC0 |
| Drums, sticks | Virtuosity Drums | CC0 |
| Drums, brushes | Swirly Drums, Karoryfer | CC0 |
| Congas, cowbell, claves | VCSL, Versilian Studios | CC0 |

Credits are in the app footer and must stay there.

## 7. Open items

1. Balance the mix by ear, feel by feel. Check the brush stirs and the Afro-Cuban percussion first.
2. Louder, brighter piano recordings for driving sections. There are two loudness levels now.
3. Ride cymbal detail: more takes, bell accents.
4. Custom progressions.
5. Review the remaining song references from V3.
