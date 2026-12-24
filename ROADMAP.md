# Roadmap

What might come next, and how confident that is.

**No dates.** This is a one-person open-source project. Anything here may be
built next month, built differently, or never built at all. Sections are
ordered by how likely they are, not by when.

Two rules constrain everything below:

1. **The app keeps working fully offline.** Every feature here is either local,
   or optional on top of a local app that works without it.
2. **No account is ever required to practise.** If an account ever exists it
   buys sync, and nothing else.

---

## CURRENT — v0.2

Released.

- [x] Permanent release signing
- [x] Export and import all data as one JSON file
- [x] About, What's new, Report a bug and Delete everything in Settings
- [x] Interrupted sessions are offered back (0.2.1)
- [ ] Bug fixes from real use on phones that are not the one it was tested on
- [ ] Accessibility review with a real screen reader

---

## NEXT — v0.3 Guitar DNA

- 20 more guitarists, for 34 in total
- Signature moves for each one, opening exercises written for this app. No
  copied riffs, and no guitarist is involved with or endorses Exercio
- Seven more questions, each of which changes the routine: your guitar, pick or
  fingers, what you can already play, what usually goes wrong, what is coming
  up, the song you are learning, and hands that need an easier start

---

## THEN — v0.4 Languages

The most used languages first, right-to-left ones included. This comes after
Guitar DNA so that its new text is translated once.

---

## THEN — v0.5 Routine Sharing

You build a good routine and there is
currently no way to give it to anyone.

Sharing must work **locally first** — a file you can send however you like —
and must not require an account, a server, or a sign-in.

A shared routine would look like this on arrival, before you accept it:

```
Fusion Warmup

Chromatics                  5 min
Triads                     10 min
Legato                     15 min
Improvisation              20 min
```

Planned:

- Export a routine to a portable Exercio file
- Import a shared routine
- Share through the Android share sheet
- Preview before importing — you see what you are about to accept
- Duplicate and conflict handling: importing "Fusion Warmup" twice must not
  silently overwrite the one you already changed
- Custom exercises and their metadata survive the round trip
- QR / link sharing — exploring, not committed

Design question still open: how much of an exercise's *history* travels with
it. Probably none. A shared routine is a plan, not someone else's progress.

---

## LATER — v0.6 Optional Cloud Sync

Only worth doing after sharing, because sharing solves the smaller problem
first and teaches us the data format.

**Optional, permanently.** The app continues to work completely offline for
anyone who never signs in.

Planned:

- Optional user account
- Encrypted backup
- Sync routines across devices
- Sync history and settings
- Conflict handling that does not lose practice
- Offline-first synchronization — the local database stays the source of truth
- Account deletion and full data export
- Privacy controls

No provider is chosen. Adding cloud sync would require a new privacy policy
before a single byte leaves a device, and that policy would ship *with* the
feature, not after it.

---


## LATER — More Themes and Sound Packs

The theme system was built so this is cheap: adding a theme changes no feature
code.

- Additional visual themes
- Community theme ideas
- Additional original metronome sound packs
- Better theme previewing
- Theme export / import — exploring

---

## LATER — Web and Additional Platforms

- Flutter web version
- Responsive web layout
- Import / export between Android and web
- Desktop — possible
- iOS — possible, and gated on someone having a Mac and a developer account

---

## LATER — Reviews and Crash Reporting

Both are about learning what actually happens on other people's phones.

**Rate the app**, asked *inside* the app and only after something good happens
— ten sessions, a five-day streak, a hundred minutes. Never on first launch,
never mid-practice, and never twice if declined.

**Crash reporting** — likely Firebase Crashlytics, so "it crashed" becomes a
stack trace. This is the one item here that would send data off the device, so
it would be **opt-in**, announced clearly, and covered by an updated privacy
policy before it ships.

---

## FUTURE / EXPLORING

Genuinely uncertain. Listed because they keep coming up, not because they are
planned.

**Community**

- Import and export routines between players
- Weekly challenges
- Featured practice plans
- A library of user-created exercises
- Public and private routine sharing
- Collaborative routine templates

**Practice tools**

- Tuner
- Recording
- Backing tracks
- Richer analytics
- Practice reminders

---

## Not planned

Stated so nobody has to ask.

- Ads
- Selling data — there is no data to sell and no server to sell it from
- A subscription to practise
- An AI that decides what you should play. The routine generator is a
  deterministic function you can read, test and argue with. That is the point.

---

Something here matter to you? Open an issue, or comment on an existing one.
Concrete use cases move things up this list faster than votes do.
