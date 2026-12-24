# Exercio — final candidate manual checklist

Everything below is **PENDING**. None of it may be marked PASS until it has been
done on real hardware, by hand. Automated tests and static review cannot
substitute for any single line here — that is the whole reason this file exists.

Install `Exercio-arm64-v8a.apk` yourself. Do **not** uninstall the existing
app and do **not** clear its data: the first thing to prove is that the upgrade
kept everything.

## 0. New in 0.4.0

- [ ] Installs over the version you have without uninstalling, and routines,
      history and Guitar DNA are still there
- [ ] With the phone in Arabic the app opens in Arabic, mirrored, and nothing
      is cut off. Back arrows point right; timers and tempo read left to right
- [ ] Settings > Language > English changes it at once, and it stays after
      closing the app
- [ ] Your own routine and exercise names are unchanged in every language
- [ ] Start the metronome in Arabic: the notification is in Arabic, and Stop
      works
- [ ] Look at Russian, Hindi, Chinese and Japanese: no empty boxes instead of
      letters, in all six themes
- [ ] Android 13 or newer: the phone's settings for Exercio list the languages
- [ ] Search a topic by its Arabic name, then by its English name

## 0a. New in 0.3.0

- [ ] Installs over 0.2.1 without uninstalling. Routines, history and Guitar
      DNA are still there, and the routine it suggests has not changed
- [ ] Settings > Guitar DNA > Change answers: ten questions, the old answers
      still chosen, and the two new screens can be skipped
- [ ] Search "bb king" and "paco de lucia"; type "hendrix" and add it: Jimi
      Hendrix is chosen
- [ ] Fine-tune: choose a way to practise, type a song and save. The result
      shows them, and the new routine has the song in Repertoire
- [ ] Practise that routine: the tempo starts where the draft said
- [ ] Practise for 45 minutes without a pause: one line suggests a break, and
      the timer keeps running. It goes after a five-minute pause
- [ ] Settings > Suggest breaks turns it off

## 0b. New in 0.2.1

- [ ] `Exercio-universal.apk` installs over the arm64 version, without
      uninstalling, and everything is still there
- [ ] Practise for two minutes, press Home, then close Exercio from Settings >
      Apps > Force stop. Open it: "Your session was interrupted" appears with
      about the right time
- [ ] Continue: practice is paused at that time, and Resume carries on
- [ ] Do it again and choose Save and finish: the session is in History once
- [ ] Export data, then cancel the file picker: no empty file is left behind

The "couldn't open your practice data" screen can't be reached on a healthy
phone. Automated tests cover it, including with a damaged file.

## 1. Upgrade and startup

- [ ] Installs over the existing app without uninstalling
- [ ] Launcher icon now reads **Exercio**
- [ ] Opens to the routine list, no crash, no first-run questionnaire
- [ ] Every routine that existed before is still there
- [ ] Every section, exercise and slot inside them is unchanged
- [ ] History still shows previous sessions, with their ratings and notes
- [ ] Settings kept the theme, completion mode and keep-awake choices
- [ ] Metronome tempo and sound pack are the ones that were set before

## 2. Routines

- [ ] Create a routine manually
- [ ] Rename it; delete it; the delete offers undo where it did before
- [ ] Add Section from the catalog; add a section by typing a name
- [ ] Reorder sections; change a section's duration

## 3. Add Exercise — the Stage 11 change

- [ ] `+ Add Exercise` in a **classified** section (e.g. Technique) shows
      "Recommended for Technique" first
- [ ] Below it, "Recent in Technique" shows **at most 3** rows — never 19
- [ ] The three are Technique-related where Technique-related ones exist
- [ ] Any row that is not from this category is marked "From your other practice"
- [ ] "Show all N" expands; "Show less" collapses back to 3
- [ ] Close and reopen the picker — it is collapsed again
- [ ] Typing in the search box finds an exercise **without** expanding first
- [ ] Search finds an exercise that was not in the first three
- [ ] Search also finds catalog topics, not only your own exercises
- [ ] Typing a new name offers `Create "…"`
- [ ] Picking an existing exercise adds that exercise, not a copy
- [ ] The sheet stays smooth to scroll

## 4. Practice Library

- [ ] Add Section search finds categories and topics
- [ ] A topic under two categories (e.g. "Triads") resolves to the right one
- [ ] Optional practice fields still show and hide per Settings

## 5. Guitar DNA

- [ ] "Build my routine" starts the questionnaire
- [ ] Back preserves every answer already given
- [ ] Up to 3 inspirations; a 4th is refused rather than replacing one
- [ ] A guitarist that is not built in can be typed and keeps its name
- [ ] "Why them" traits appear for both built-in and typed guitarists
- [ ] Result card shows a path name, a summary and the radar chart
- [ ] The eight dimensions are also readable as words
- [ ] Generated routine's sections add up to the length that was chosen
- [ ] Edit a section's duration, remove one, reorder, change category/topic
- [ ] "Why this?" explains a section in words
- [ ] Regenerate returns to what the answers suggest
- [ ] Save creates a normal routine that practises like any other
- [ ] Settings → Guitar DNA can view, edit answers, generate another
- [ ] Reset asks first, then forgets the answers — routines and history remain

## 6. Practice mode

- [ ] Start a session; the timer runs
- [ ] Select an exercise; tap it again to deselect; select another
- [ ] Start Focus, Finish Focus, rate the attempt
- [ ] Next and Previous move one section
- [ ] Previous is disabled on the first section
- [ ] Next is disabled on the last section
- [ ] The section strip navigates to any section
- [ ] Rapid repeated taps on Next/Previous do not corrupt anything
- [ ] Pause then Resume; the timer stops and continues correctly
- [ ] A section overrunning its target behaves as expected
- [ ] End Session finishes promptly, with no freeze
- [ ] The session appears in History with the right totals

## 7. Metronome

- [ ] Turns on and is audible
- [ ] Off, on, off, on repeatedly — still audible every time
- [ ] Minimum BPM, 60, 120, 200, maximum
- [ ] The slider changes tempo smoothly
- [ ] Press and hold `+`; press and hold `−`
- [ ] "Use recommended BPM" applies the exercise tempo
- [ ] Every sound pack previews, and each sounds different
- [ ] Changing pack while running does not stop the beat
- [ ] Changing section does not stop or restart the beat oddly
- [ ] Pause/Resume behaves sensibly with the metronome on

## 8. Background and interruptions

- [ ] Metronome on, lock the screen → **still audible**
- [ ] A "Metronome / Playing" notification appears with a Stop action
- [ ] Stop from the notification stops it
- [ ] Swipe the app away → playback stops, no orphan notification
- [ ] Metronome on, receive a call or play other audio → recovers afterwards
- [ ] Unplug headphones mid-beat → keeps playing on the speaker, no crash
- [ ] Connect Bluetooth mid-beat → keeps playing, no crash
- [ ] Background the app and return → practice state is correct

## 9. Target cues

Settings → Background target cues.

- [ ] With permission **granted**: metronome off, screen locked, a section
      target arrives → the cue sounds
- [ ] With permission granted: metronome on, screen locked → the cue sounds
      mixed with the beat and does not disturb the beat
- [ ] With permission **denied**: foreground practice still cues normally
- [ ] With permission denied and the screen locked, note what actually happens.
      On Android 17 the cue is expected to be **silent** unless the metronome
      is running — the Settings text says so. Confirm the app does not crash,
      lose state, or double-cue when it resumes.
- [ ] Revoke the permission in system settings while the app is open, then
      practise again → no crash, Settings reflects the change

## 10. Screen, layout, accessibility

- [ ] Keep-awake on → the screen stays on during practice
- [ ] Keep-awake off → the screen sleeps normally
- [ ] Leaving practice releases the wake lock (screen sleeps again)
- [ ] Rotate the phone on each main screen — nothing is cut off
- [ ] System font size at largest → every screen is still usable
- [ ] Display size / smallest width at largest → nothing overflows
- [ ] With TalkBack on: buttons are announced, chosen answers say "selected",
      the radar chart reads out its eight dimensions

## 11. Themes

- [ ] Each theme renders Practice mode correctly
- [ ] **Practice Cartridge** — the segmented progress bar is smooth, no lag
- [ ] Switching theme mid-session does not disturb the metronome

## 12. Stability

- [ ] Enter and leave Practice mode ten times → no slowdown
- [ ] Preview sound packs repeatedly → no slowdown, no stuck audio
- [ ] Leave the app in the background for a while and return
- [ ] Force-stop and reopen → previous data intact
