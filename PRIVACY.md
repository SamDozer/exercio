# Privacy policy

**Exercio 0.2.1.** Last updated: 24 December 2026.

## Summary

Exercio collects nothing. It has no account, no server, no ads and no analytics.

Your practice data is stored on your phone. It leaves the phone in two cases, and you control both: Android's own Google backup, and files you export yourself.

## What is stored on your phone

One database in the app's private storage, which other apps can't read:

- routines, sections and exercises
- practice history: sessions, attempts and tempos
- the session you are in, saved every few seconds and removed when it ends
- ratings and notes
- Guitar DNA answers
- settings

## Google backup

Android can back up app data to the user's own Google account. If backup is switched on in your phone's settings, Exercio's data is part of it, and it can come back when you reinstall the app or set up a new phone.

- The backup goes to your Google account. Exercio's developer can't see it.
- Google encrypts it. On Android 9 or newer with a screen lock, the key is one Google doesn't have.
- To stop it, turn off backup in your phone's settings, usually under **Google > Backup** or **System > Backup**.

Google's [backup documentation](https://developer.android.com/identity/data/autobackup) describes how this works.

**Correction:** the policy for version 0.1.0 said that data never leaves the phone. That was wrong for anyone with Google backup switched on, because that version could be backed up too.

## Files you export

**Settings > System > Export data** saves everything above to one file, in a place you choose. The file isn't encrypted, so anyone who can open it can read your notes and history. Import only reads the file you pick.

If Exercio can't open your data, it offers **Save a copy of my data**. That file holds the whole database, notes included, and isn't encrypted either. Please don't attach it to a bug report, because reports are public.

## Deleting your data

**Settings > System > Delete everything** erases all of it from the phone. Uninstalling the app does too. A Google backup copy, or a file you exported, isn't affected by either one. You can delete the backup from your Google account.

## Links

These open your browser, and from then on that website's privacy policy applies:

- **Report a bug** opens GitHub, with your Exercio version and Android version already filled in. If your data couldn't be opened, the database's error number is added too. Nothing is posted until you submit it.
- **Enjoying the app?**, the source code and this policy open GitHub.

## Permissions

| Permission | Why |
|---|---|
| `FOREGROUND_SERVICE` and `FOREGROUND_SERVICE_MEDIA_PLAYBACK` | Keep the metronome playing when the screen is locked |
| `POST_NOTIFICATIONS` | Shows the metronome's notification, with a Stop button. Asked the first time you start the metronome. If you refuse, the metronome still works |
| `SCHEDULE_EXACT_ALARM` | Plays a target sound at the right moment while the screen is locked. You turn it on in Settings, and the app works without it |

Exercio doesn't ask for internet, storage, contacts, location, microphone or camera access.

## Changes

If a later version sends data anywhere, it will be optional, and this policy will be updated before that version is released.

## Contact

Open an issue at https://github.com/SamDozer/exercio/issues. For something you don't want to post publicly, see [SECURITY.md](SECURITY.md).
