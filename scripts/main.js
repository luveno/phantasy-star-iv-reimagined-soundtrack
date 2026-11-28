(() => {
  "use strict";

  const config = window.PSIV_CONFIG || {};
  const audioBasePath = config.audioBasePath || "assets/audio/";
  const audio = document.getElementById("track-audio");
  const player = document.getElementById("audio-player");
  const titleNode = document.querySelector(".player-track-title");
  const statusNode = document.querySelector(".player-status");
  const playButton = document.querySelector(".player-play");
  const stopButton = document.querySelector(".player-stop");
  const muteButton = document.querySelector(".player-mute");
  const seek = document.querySelector(".player-seek");
  const volume = document.querySelector(".player-volume");
  const timeNode = document.querySelector(".player-time");
  const toast = document.getElementById("site-toast");
  const nav = document.getElementById("primary-navigation");
  const menuToggle = document.querySelector(".menu-toggle");

  let toastTimer = null;
  let activeTrackId = null;
  let seekIsDragging = false;

  function showToast(message) {
    if (!toast) return;
    toast.textContent = message;
    toast.classList.add("visible");
    window.clearTimeout(toastTimer);
    toastTimer = window.setTimeout(() => toast.classList.remove("visible"), 4200);
  }

  function formatTime(seconds) {
    if (!Number.isFinite(seconds) || seconds < 0) return "0:00";
    const mins = Math.floor(seconds / 60);
    const secs = Math.floor(seconds % 60).toString().padStart(2, "0");
    return `${mins}:${secs}`;
  }

  function setPlayerStatus(message) {
    if (statusNode) statusNode.textContent = message;
  }

  function updatePlayButton() {
    const playing = audio && !audio.paused && !audio.ended;
    if (playButton) {
      playButton.textContent = playing ? "Ⅱ" : "▶";
      playButton.setAttribute("aria-label", playing ? "Pause" : "Play");
    }
  }

  function getTrack(trackId) {
    return config.tracks && config.tracks[trackId];
  }

  function playTrack(trackId) {
    const track = getTrack(trackId);
    if (!track || !audio || !player) {
      showToast("This track is not configured yet.");
      return;
    }

    activeTrackId = trackId;
    titleNode.textContent = track.title;
    player.hidden = false;
    setPlayerStatus("Loading audio…");
    audio.src = `${audioBasePath}${track.file}`;
    audio.load();
    audio.play().then(() => {
      setPlayerStatus("Playing");
      updatePlayButton();
    }).catch((error) => {
      updatePlayButton();
      if (error && error.name === "NotSupportedError") {
        setPlayerStatus("Audio file not available");
        showToast(`Add ${track.file} to ${audioBasePath} to enable this track.`);
      } else if (error && error.name === "NotAllowedError") {
        setPlayerStatus("Press play to start");
      } else {
        setPlayerStatus("Could not start playback");
        showToast(`Could not play ${track.title}. Check that the MP3 file exists.`);
      }
    });
  }

  document.addEventListener("click", (event) => {
    const trackControl = event.target.closest("[data-track]");
    if (trackControl) {
      event.preventDefault();
      playTrack(trackControl.dataset.track);
      return;
    }

    const navLink = event.target.closest(".primary-nav a");
    if (navLink && nav.classList.contains("open")) closeMobileNav();
  });

  function closeMobileNav() {
    if (!nav || !menuToggle) return;
    nav.classList.remove("open");
    menuToggle.setAttribute("aria-expanded", "false");
  }

  if (menuToggle && nav) {
    menuToggle.addEventListener("click", () => {
      const isOpen = menuToggle.getAttribute("aria-expanded") === "true";
      menuToggle.setAttribute("aria-expanded", String(!isOpen));
      nav.classList.toggle("open", !isOpen);
    });
  }

  if (playButton && audio) {
    playButton.addEventListener("click", () => {
      if (!audio.src) {
        if (activeTrackId) playTrack(activeTrackId);
        else showToast("Choose a track to begin listening.");
        return;
      }
      if (audio.paused) {
        audio.play().then(() => setPlayerStatus("Playing")).catch(() => setPlayerStatus("Audio unavailable"));
      } else {
        audio.pause();
        setPlayerStatus("Paused");
      }
      updatePlayButton();
    });
  }

  if (stopButton && audio) {
    stopButton.addEventListener("click", () => {
      audio.pause();
      audio.currentTime = 0;
      setPlayerStatus("Stopped");
      updatePlayButton();
      if (seek) seek.value = "0";
      if (timeNode) timeNode.textContent = "0:00";
    });
  }

  if (muteButton && audio) {
    muteButton.addEventListener("click", () => {
      audio.muted = !audio.muted;
      muteButton.textContent = audio.muted ? "Unmute" : "Mute";
      muteButton.setAttribute("aria-label", audio.muted ? "Unmute audio" : "Mute audio");
    });
  }

  if (volume && audio) {
    audio.volume = Number(volume.value);
    volume.addEventListener("input", () => {
      audio.volume = Number(volume.value);
      if (audio.volume > 0 && audio.muted) {
        audio.muted = false;
        if (muteButton) muteButton.textContent = "Mute";
      }
    });
  }

 if (seek && audio) {
  const commitSeek = () => {
    if (Number.isFinite(audio.duration) && audio.duration > 0) {
      const percentage = Math.min(100, Math.max(0, Number(seek.value) || 0));
      audio.currentTime = (percentage / 100) * audio.duration;
    }
    seekIsDragging = false;
  };

  seek.addEventListener("pointerdown", () => {
    seekIsDragging = true;
  });

  seek.addEventListener("input", () => {
    if (!seekIsDragging && Number.isFinite(audio.duration) && audio.duration > 0) {
      audio.currentTime = (Number(seek.value) / 100) * audio.duration;
    }
  });

  seek.addEventListener("change", commitSeek);
  seek.addEventListener("pointercancel", () => {
    seekIsDragging = false;
    if (Number.isFinite(audio.duration) && audio.duration > 0) {
      seek.value = String((audio.currentTime / audio.duration) * 100);
    }
  });
}

  if (audio) {
    audio.addEventListener("timeupdate", () => {
    if (!seekIsDragging && !audio.seeking) {
      if (Number.isFinite(audio.duration) && audio.duration > 0 && seek) {
        seek.value = String((audio.currentTime / audio.duration) * 100);
      }

      if (timeNode) timeNode.textContent = formatTime(audio.currentTime);
    }
    });

    audio.addEventListener("seeked", () => {
    if (Number.isFinite(audio.duration) && audio.duration > 0 && seek) {
      seek.value = String((audio.currentTime / audio.duration) * 100);
    }

    if (timeNode) timeNode.textContent = formatTime(audio.currentTime);
    });
  }

  const closePlayer = document.querySelector(".player-close");
  if (closePlayer && player && audio) {
    closePlayer.addEventListener("click", () => {
      audio.pause();
      audio.removeAttribute("src");
      audio.load();
      player.hidden = true;
      setPlayerStatus("Ready");
      updatePlayButton();
    });
  }

  // Downloads remain inactive until the real release URLs are entered in config.js.
  document.querySelectorAll("[data-download]").forEach((link) => {
    const key = link.dataset.download;
    const url = config.downloads && config.downloads[key];
    const status = document.querySelector(`[data-download-status="${key}"]`);
    if (url && /^https?:\/\//i.test(url)) {
      link.href = url;
      link.target = "_blank";
      link.rel = "noopener noreferrer";
      link.removeAttribute("aria-disabled");
      if (status) status.textContent = "Opens the project release download.";
    } else {
      link.href = "#downloads";
      link.setAttribute("aria-disabled", "true");
      if (status) status.textContent = "The project maintainer will add the public download link here.";
    }
  });

  const coreDownloadLink = document.querySelector("[data-core-download]");
  const coreDownloadStatus = document.querySelector("[data-core-download-status]");
  if (coreDownloadLink && config.coreBinaryUrl && /^https?:\/\//i.test(config.coreBinaryUrl)) {
    coreDownloadLink.href = config.coreBinaryUrl;
    coreDownloadLink.target = "_blank";
    coreDownloadLink.rel = "noopener noreferrer";
    coreDownloadLink.removeAttribute("aria-disabled");
    if (coreDownloadStatus) coreDownloadStatus.textContent = "";
  } else if (coreDownloadLink) {
    coreDownloadLink.addEventListener("click", (event) => {
      event.preventDefault();
      showToast("Add the tested core binary URL in scripts/config.js.");
    });
  }

  const youtubeLink = document.querySelector("[data-youtube-link]");
  if (youtubeLink && config.youtubeChannelUrl && /^https:\/\//i.test(config.youtubeChannelUrl)) {
    youtubeLink.href = config.youtubeChannelUrl;
  } else if (youtubeLink) {
    youtubeLink.addEventListener("click", (event) => {
      event.preventDefault();
      showToast("Add the YouTube channel URL in scripts/config.js.");
    });
  }

  // Replace the designed pending cards with privacy-enhanced YouTube embeds when IDs are set.
  document.querySelectorAll("[data-video]").forEach((card) => {
    const videoKey = card.dataset.video;
    const videoId = config.videoIds && config.videoIds[videoKey];
    if (!videoId || !/^[a-zA-Z0-9_-]{11}$/.test(videoId)) return;

    const iframe = document.createElement("iframe");
    iframe.src = `https://www.youtube-nocookie.com/embed/${videoId}`;
    iframe.title = `${videoKey} feature video`;
    iframe.loading = "lazy";
    iframe.referrerPolicy = "strict-origin-when-cross-origin";
    iframe.allow = "accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share";
    iframe.allowFullscreen = true;
    card.replaceChildren(iframe);
  });

  // Highlight the chapter link currently visible in the reading column.
  const chapterSections = document.querySelectorAll(".chapter");
  const chapterLinks = document.querySelectorAll(".chapter-nav a");
  if ("IntersectionObserver" in window && chapterSections.length && chapterLinks.length) {
    const observer = new IntersectionObserver((entries) => {
      entries.forEach((entry) => {
        if (!entry.isIntersecting) return;
        chapterLinks.forEach((link) => {
          const active = link.getAttribute("href") === `#${entry.target.id}`;
          link.classList.toggle("active", active);
        });
      });
    }, { rootMargin: "-25% 0px -60% 0px" });
    chapterSections.forEach((chapter) => observer.observe(chapter));
  }

  // Keep the current top-level section subtly indicated in the main navigation.
  const pageSections = document.querySelectorAll("main > section[id]");
  if ("IntersectionObserver" in window && pageSections.length) {
    const sectionObserver = new IntersectionObserver((entries) => {
      entries.forEach((entry) => {
        if (!entry.isIntersecting) return;
        document.querySelectorAll(".primary-nav a").forEach((link) => {
          link.classList.toggle("active", link.getAttribute("href") === `#${entry.target.id}`);
        });
      });
    }, { rootMargin: "-35% 0px -55% 0px" });
    pageSections.forEach((section) => sectionObserver.observe(section));
  }
})();
