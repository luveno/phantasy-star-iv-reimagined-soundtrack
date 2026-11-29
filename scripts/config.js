/*
 * Project settings
 * Edit the values in this file when the final distribution links, channel URL,
 * YouTube video IDs and MP3 files are ready. No other source file needs to change.
 */
window.PSIV_CONFIG = {
  downloads: {
    // Paste the public release URLs here, for example GitHub Releases asset links.
    installer: "https://github.com/luveno/phantasy-star-iv-reimagined-soundtrack/releases/download/0.1.0/PSIV-Reimagined-Soundtrack-Setup.exe",
    audioOnly: "https://github.com/luveno/phantasy-star-iv-reimagined-soundtrack/releases/download/0.1.0/PSIV_Reimagined_Soundtrack_WAV.zip",
	mp3: "https://github.com/luveno/phantasy-star-iv-reimagined-soundtrack/releases/download/0.1.0/PSIV_Reimagined_Soundtrack_MP3.zip"
  },

  // Direct URL to the prebuilt Windows DLL for the project-tested core revision.
  coreBinaryUrl: "https://github.com/luveno/phantasy-star-iv-reimagined-soundtrack/releases/download/0.1.0/genesis_plus_gx.zip",

  // Use the final public channel URL. Example: https://www.youtube.com/@ChannelHandle
  youtubeChannelUrl: "https://www.youtube.com/@ascronicasdeluveno9136",

  // Add the 11-character YouTube video IDs when each feature video is ready.
  // Leave an empty string to keep the designed 'pending' card visible.
  videoIds: {
    opening: "DOePv2xuUNY",
    motavia: "yvJhDkfthVk",
    electronic: "ueapFCMEmTE",
    acoustic: "zcStkY_PO_M",
    rykros: "hmZN3R62svc",
    finale: "JVFfKZJq5cw"
  },

  // MP3 paths are relative to the website root. Add matching files under assets/audio/.
  // File names below are examples and can be changed here without editing main.js.
  audioBasePath: "assets/audio/",
  tracks: {
    "the-end-of-the-millennium": { title: "The End of the Millennium", file: "psiv-02 - The End of the Millennium.mp3" },
    "motavia-town": { title: "Motavia Town", file: "psiv-03 - Motavia Town.mp3" },
    "field-motavia": { title: "Field Motavia", file: "psiv-06 - Field Motavia.mp3" },
    "motavian-village": { title: "Motavia Village", file: "psiv-09 - Motavia Village.mp3" },
    "meet-them-head-on": { title: "Meet Them Head-On!", file: "psiv-07 - Meet Them Head-On!.mp3" },
    "winners": { title: "Winners!", file: "psiv-08 - Winners!.mp3" },
    "suspicion": { title: "Suspicion", file: "psiv-04 - Suspicion.mp3" },
    "in-the-cave": { title: "In The Cave", file: "psiv-14 - In the Cave.mp3" },
    "terrible-sight": { title: "Terrible Sight", file: "psiv-11 - Terrible Sight.mp3" },
    "now-for-sale": { title: "Now For Sale", file: "psiv-10 - Now on Sale.mp3" },
    "pao-pao": { title: "Pao-Pao!", file: "psiv-49 - Pao-Pao!.mp3" },
    "a-happy-settlement": { title: "A Happy Settlement", file: "psiv-16 - A Happy Settlement.mp3" },
    "tonoe-de-pon": { title: "Tonoe de Pon", file: "psiv-13 - Tonoe de Pon.mp3" },
    "behind-the-circuit": { title: "Behind the Circuit", file: "psiv-17 - Behind the Circuit.mp3" },
    "organic-beat": { title: "Organic Beat", file: "psiv-21 - Organic Beat.mp3" },
    "machine-center": { title: "Machine Center", file: "psiv-24 - Machine Center.mp3" },
    "her-last-breath": { title: "Her Last Breath", file: "psiv-20 - Her Last Breath.mp3" },
    "the-black-blood": { title: "The Black Blood", file: "psiv-27 - The Black Blood.mp3" },
    "laughter": { title: "Laughter", file: "psiv-28 - Laughter.mp3" },
    "dezolis-field-1": { title: "Dezolis Field 1", file: "psiv-31 - Dezolis Field 1.mp3" },
    "dezolis-field-2": { title: "Dezolis Field 2", file: "psiv-34 - Dezolis Field 2.mp3" },
    "dezolis-town-1": { title: "Dezolis Town 1", file: "psiv-32 - Dezolis Town 1.mp3" },
    "dezolis-town-2": { title: "Dezolis Town 2", file: "psiv-35 - Dezolis Town 2.mp3" },
    "rykros-field": { title: "Rykros Field", file: "psiv-40 - Rykros Field.mp3" },
    "tower": { title: "Tower", file: "psiv-41 - Tower.mp3" },
    "the-age-of-fables": { title: "The Age of Fables", file: "psiv-42 - The Age of Fables.mp3" },
    "the-king-of-terrors": { title: "The King of Terrors", file: "psiv-39 - The King of Terrors.mp3" },
    "abyss": { title: "Abyss", file: "psiv-44 - Abyss.mp3" },
    "ooze": { title: "Ooze", file: "psiv-45 - Ooze.mp3" },
    "the-promising-future": { title: "The Promising Future 1", file: "psiv-46 - The Promising Future 1.mp3" },
    "staff-roll": { title: "Staff Roll", file: "psiv-48 - Staff Roll.mp3" }
  }
};
