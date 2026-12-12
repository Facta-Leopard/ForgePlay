(() => {
  "use strict";

  const statusMessageKeys = {
    playable: "compat.statusPlayable",
    testing: "compat.statusTesting",
    blocked: "compat.statusBlocked",
    unknown: "compat.statusUnknown"
  };
  const sourceMessageKeys = {
    "project-test": "compat.verificationProject",
    "github-issue": "compat.verificationGitHubIssue",
    "community-report": "compat.verificationCommunityReport"
  };
  const verificationMessageKey = (report) => (
    report.websiteDeveloperNote || report.reporter === "ForgePlay 개발자"
      ? "compat.verificationDeveloperNote"
      : sourceMessageKeys[report.source]
  );
  const forgePlayVersionMessageKeys = {
    development: "compat.versionDevelopment"
  };
  const blockerMessageKeys = {
    "anti-cheat": "compat.blockerAntiCheat",
    launcher: "compat.blockerLauncher",
    graphics: "compat.blockerGraphics",
    runtime: "compat.blockerRuntime",
    "security-module": "compat.blockerSecurityModule",
    unknown: "compat.blockerUnknown"
  };

  const list = document.querySelector("[data-compatibility-list]");
  const search = document.querySelector("[data-compatibility-search]");
  const statusFilter = document.querySelector("[data-compatibility-status]");
  const platformFilter = document.querySelector("[data-compatibility-platform]");
  const emptyState = document.querySelector("[data-compatibility-empty]");
  const errorState = document.querySelector("[data-compatibility-error]");
  let database = null;

  const site = () => window.ForgePlaySite;
  const catalog = () => window.ForgePlayWebCatalog;
  const locale = () => site()?.getLocale() || document.documentElement.lang || "en";
  const message = (key, fallback = "") => site()?.message(key) || fallback;

  const localizedText = (value, selectedLocale) => {
    if (!value) return "";
    if (typeof value === "string") return value;
    return value[selectedLocale] || value.en || value.ko || Object.values(value)[0] || "";
  };

  const formatNumber = (value, selectedLocale = locale()) => (
    new Intl.NumberFormat(selectedLocale).format(value)
  );

  const formatCountMessage = (key, count, fallback) => (
    message(key, fallback).replace("{count}", formatNumber(count))
  );

  const formatProfile = (profile) => {
    if (!profile) return message("compat.deviceNotReported", "Not provided");
    const memory = Number.isInteger(profile.unifiedMemoryGB)
      ? " · " + profile.unifiedMemoryGB + "GB"
      : "";
    return profile.chip + memory;
  };

  const formatProfilePlatform = (profile) => (
    profile && typeof profile.platform === "string"
      ? profile.platform.trim()
      : ""
  );

  const formatMacOSVersion = (profile) => (
    profile
    && typeof profile.macOSVersion === "string"
    && profile.macOSVersion.trim()
      ? profile.macOSVersion.trim()
      : message("compat.versionNotReported", "Version not provided")
  );

  const formatDate = (value, selectedLocale) => {
    if (!value) return "";
    const date = new Date(value + "T00:00:00Z");
    if (Number.isNaN(date.valueOf())) return value;
    return new Intl.DateTimeFormat(selectedLocale, {
      year: "numeric",
      month: "short",
      day: "numeric",
      timeZone: "UTC"
    }).format(date);
  };

  const appendTextElement = (parent, tag, className, text) => {
    const element = document.createElement(tag);
    if (className) element.className = className;
    element.textContent = text;
    parent.append(element);
    return element;
  };

  const appendPlatformBadge = (parent, platform) => {
    const label = catalog().platformLabel(platform, message);
    const badge = appendTextElement(parent, "span", "chip c-platform", label);
    badge.dataset.launchPlatform = platform;
    badge.setAttribute("aria-label", message("compat.platformLabel", "Launch platform") + ": " + label);
  };

  const reportNote = (report, selectedLocale) => {
    const localizedNote = localizedText(report.notes, selectedLocale);
    return localizedNote
      || (report.blocker
        ? message(blockerMessageKeys[report.blocker], report.blocker)
        : message(
          report.status === "playable" ? "compat.notePlayable" : "compat.notePending",
          "No additional note."
        ));
  };

  const sortRecords = (records) => {
    const recordsByReport = new Map(records.map((record) => [record.report, record]));
    return catalog().sortReports(records.map(({ report }) => report))
      .map((report) => recordsByReport.get(report));
  };

  const reportVersion = (report) => {
    const version = typeof report.forgePlayVersion === "string"
      ? report.forgePlayVersion.trim()
      : "";
    if (!version) {
      return message("compat.versionNotReported", "Version not provided");
    }
    const versionMessageKey = forgePlayVersionMessageKeys[version];
    return versionMessageKey
      ? message(versionMessageKey, "Development build")
      : version;
  };

  const gameVersion = (report) => (
    typeof report.gameVersion === "string" && report.gameVersion.trim()
      ? report.gameVersion.trim()
      : message("compat.gameVersionNotReported", "Game version not provided")
  );

  const appendVersionBadges = (cell, records, resolveVersion) => {
    const seenVersions = new Set();
    records.forEach((record) => {
      const version = resolveVersion(record);
      if (seenVersions.has(version)) return;
      seenVersions.add(version);
      appendTextElement(cell, "span", "c-ver", version);
    });
    if (!seenVersions.size) {
      appendTextElement(cell, "span", "c-ver", "—");
    }
  };

  const verificationDetails = (report, selectedLocale) => {
    const details = [
      report.reporter ? "@" + report.reporter : null,
      report.testedAt
        ? formatDate(report.testedAt, selectedLocale)
        : report.reporter
          ? null
          : message("compat.verificationInitial", "Initial verification")
    ].filter(Boolean);
    return details.join(" · ");
  };

  // One fact in the details window: a label over its value.
  const makeRecordCell = (className, label) => {
    const fact = document.createElement("div");
    if (className) fact.className = className;
    appendTextElement(fact, "dt", "", label);
    const value = document.createElement("dd");
    fact.append(value);
    fact.value = value;
    return fact;
  };

  const statusChipClass = {
    playable: "ok",
    testing: "warn",
    blocked: "bad",
    unknown: "warn"
  };
  const toneChipClass = { green: "ok", yellow: "warn", red: "bad" };
  const shortStatusText = (summary) => {
    if (summary.status === "playable") return message("compat.shortPlayable", "Playable");
    if (summary.status === "testing") return message("compat.shortTesting", "Testing");
    if (summary.status === "blocked") {
      return summary.tone === "red"
        ? message("compat.shortBlocked", "Blocked")
        : message("compat.shortLegacyBlocked", "Earlier failure");
    }
    return message("compat.shortUnknown", "Needs check");
  };

  const makeReportRecord = ({ report, profile }, selectedLocale) => {
    const record = document.createElement("div");
    record.className = "c-rec";
    record.dataset.status = report.status;
    record.dataset.reportId = report.id;
    const facts = document.createElement("dl");

    const statusCell = makeRecordCell("", message("compat.columnStatus", "Status"));
    const status = appendTextElement(
      statusCell.value,
      "span",
      "chip " + (statusChipClass[report.status] || "warn"),
      message(statusMessageKeys[report.status], report.status)
    );
    status.dataset.status = report.status;
    appendPlatformBadge(statusCell.value, catalog().platformOf(report));

    const forgePlayVersionCell = makeRecordCell("", message("compat.columnForgePlayVersion", "ForgePlay version"));
    forgePlayVersionCell.value.append(reportVersion(report));

    const gameVersionCell = makeRecordCell("", message("compat.columnGameVersion", "Game version"));
    gameVersionCell.value.append(gameVersion(report));

    const deviceCell = makeRecordCell("", message("compat.columnDevice", "Tested device"));
    deviceCell.value.append(formatProfile(profile));
    const profilePlatform = formatProfilePlatform(profile);
    if (profilePlatform) appendTextElement(deviceCell.value, "span", "sub", profilePlatform);

    const macOSVersionCell = makeRecordCell("", message("compat.columnMacOSVersion", "macOS version"));
    macOSVersionCell.value.append(formatMacOSVersion(profile));

    const verificationCell = makeRecordCell("", message("compat.columnVerification", "Verification"));
    verificationCell.value.append(message(verificationMessageKey(report), report.source));
    const details = verificationDetails(report, selectedLocale);
    if (details) appendTextElement(verificationCell.value, "span", "sub", details);
    if (database.websiteReportIds.includes(report.id)) {
      appendTextElement(
        verificationCell.value,
        "span",
        "sub",
        message("compat.webReportsLabel", "Website community report")
      );
    }

    const notesFact = makeRecordCell("wide", message("compat.columnNotes", "Notes"));
    const notesCell = appendTextElement(notesFact.value, "span", "c-rec-note", "");
    catalog().renderNote(notesCell, reportNote(report, selectedLocale));

    facts.append(
      statusCell,
      forgePlayVersionCell,
      gameVersionCell,
      deviceCell,
      macOSVersionCell,
      verificationCell,
      notesFact
    );
    record.append(facts);
    return record;
  };

  // ---- Details window -------------------------------------------------------
  const modal = document.querySelector("[data-compatibility-modal]");
  const modalBody = document.querySelector("[data-compatibility-modal-body]");
  const modalClose = document.querySelector("[data-compatibility-modal-close]");
  let modalOpener = null;
  let openGameId = null;

  const openDetails = (group, selectedLocale) => {
    if (!modal || !modalBody) return;
    const { game, records, summary } = group;
    const sortedRecords = sortRecords(records);
    const blockedRecords = sortedRecords.filter(({ report }) => (
      report.status === "blocked"
    ));
    const headlineReports = new Set(summary.headlineReports);
    const headlineRecords = sortedRecords.filter(({ report }) => (
      headlineReports.has(report)
    ));
    const description = catalog().describe(summary, message);

    const head = document.createElement("div");
    const displayTitle = localizedText(game.titles, selectedLocale);
    const title = appendTextElement(head, "h3", "", displayTitle);
    title.id = "compatibility-detail-title";
    if (game.titles.en && displayTitle !== game.titles.en) {
      appendTextElement(head, "span", "c-en", game.titles.en);
    }

    const chips = document.createElement("div");
    chips.className = "c-chips";
    appendTextElement(chips, "span", "chip " + (toneChipClass[summary.tone] || "warn"), description.statusText);
    group.platformResults.forEach(({ launchPlatform }) => appendPlatformBadge(chips, launchPlatform));

    const facts = document.createElement("dl");
    facts.className = "c-facts";
    const versionFact = makeRecordCell("", message("compat.columnTestedForgePlayVersions", "Tested ForgePlay versions"));
    appendVersionBadges(versionFact.value, sortedRecords, ({ report }) => reportVersion(report));
    const macOSFact = makeRecordCell("", message("compat.columnMacOSVersion", "macOS version"));
    appendVersionBadges(macOSFact.value, headlineRecords, ({ profile }) => formatMacOSVersion(profile));
    const recordsFact = makeRecordCell("", message("compat.columnRecords", "Records"));
    recordsFact.value.append(formatCountMessage("compat.recordsCount", records.length, "{count} records"));
    facts.append(versionFact, macOSFact, recordsFact);

    const versionSummary = document.createElement("p");
    versionSummary.className = "c-sum";
    versionSummary.textContent = description.versionText;
    const parts = [head, chips, versionSummary, facts];
    if (description.warningText) {
      const warning = document.createElement("p");
      warning.className = "c-warn";
      warning.textContent = description.warningText;
      parts.push(warning);
    }
    const summaryRecord = headlineRecords[0] || sortedRecords[0];
    const summaryNote = document.createElement("p");
    summaryNote.className = "c-note";
    catalog().renderNote(summaryNote, reportNote(summaryRecord.report, selectedLocale));
    parts.push(summaryNote);

    const recordsBox = document.createElement("div");
    recordsBox.className = "c-recs";
    const recordsHead = document.createElement("div");
    recordsHead.className = "c-recs-head";
    const panelTitle = appendTextElement(recordsHead, "p", "c-panel-title", "");
    const panelBody = document.createElement("div");
    let blockedButton = null;
    if (blockedRecords.length && blockedRecords.length < sortedRecords.length) {
      blockedButton = document.createElement("button");
      blockedButton.type = "button";
      blockedButton.className = "compatibility-blocked-button";
      blockedButton.setAttribute("aria-pressed", "false");
      blockedButton.textContent = formatCountMessage(
        "compat.blockedRecords",
        blockedRecords.length,
        "Blocked records · {count}"
      );
      recordsHead.append(blockedButton);
    }
    recordsBox.append(recordsHead, panelBody);
    parts.push(recordsBox);

    let activeMode = "all";
    const updatePanelState = (mode) => {
      activeMode = activeMode === mode ? "all" : mode;
      const visibleRecords = activeMode === "blocked" ? blockedRecords : sortedRecords;
      panelTitle.textContent = activeMode === "blocked"
        ? formatCountMessage("compat.blockedRecords", visibleRecords.length, "Blocked records · {count}")
        : formatCountMessage("compat.allRecordsPanel", visibleRecords.length, "All records · {count}");
      blockedButton?.setAttribute("aria-pressed", String(activeMode === "blocked"));
      panelBody.replaceChildren(
        ...visibleRecords.map((record) => makeReportRecord(record, selectedLocale))
      );
    };
    updatePanelState("all");
    blockedButton?.addEventListener("click", () => updatePanelState("blocked"));

    modalBody.replaceChildren(...parts);
    openGameId = game.id;
    if (!modal.open) {
      modalOpener = document.activeElement;
      document.body.classList.add("c-modal-open");
      modal.showModal();
    }
    const card = modal.querySelector(".c-m-card");
    if (card) card.scrollTop = 0;
  };

  modalClose?.addEventListener("click", () => modal.close());
  modal?.addEventListener("click", (event) => {
    if (event.target === modal) modal.close();
  });
  modal?.addEventListener("close", () => {
    openGameId = null;
    document.body.classList.remove("c-modal-open");
    if (modalOpener && typeof modalOpener.focus === "function") modalOpener.focus();
  });

  // ---- Filter buttons ---------------------------------------------------------
  // The hidden lists hold the values and translated labels; these buttons drive them.
  const buildSegment = (select, kind, values) => {
    const segment = document.querySelector('[data-compatibility-seg="' + kind + '"]');
    if (!segment || !select) return;
    const options = [...select.options];
    const known = new Set(options.map((option) => option.value));
    if (!values.includes(select.value)) select.value = "all";
    const entries = [
      ...options.filter((option) => values.includes(option.value))
        .map((option) => [option.value, option.textContent.trim()]),
      ...values.filter((value) => !known.has(value))
        .map((value) => [value, catalog().platformLabel(value, message)])
    ];
    segment.replaceChildren(...entries.map(([value, label]) => {
      const button = document.createElement("button");
      button.type = "button";
      button.dataset.value = value;
      button.textContent = label;
      button.setAttribute("aria-pressed", String(select.value === value));
      return button;
    }));
  };

  const bindSegment = (select, kind) => {
    const segment = document.querySelector('[data-compatibility-seg="' + kind + '"]');
    segment?.addEventListener("click", (event) => {
      const button = event.target.closest("button[data-value]");
      if (!button || !select) return;
      if (![...select.options].some((option) => option.value === button.dataset.value)) {
        select.append(new Option(button.textContent, button.dataset.value));
      }
      select.value = button.dataset.value;
      segment.querySelectorAll("button[data-value]").forEach((other) => {
        other.setAttribute("aria-pressed", String(other === button));
      });
      render();
    });
  };

  const buildSegments = () => {
    if (!database) return;
    const present = new Set(catalog().platformGroups(database, "all").map((group) => group.launchPlatform));
    const platformValues = ["all", ...catalog().platforms.filter((platform) => present.has(platform)),
      ...[...present].filter((platform) => !catalog().platforms.includes(platform))];
    buildSegment(platformFilter, "platform", platformValues);
    buildSegment(statusFilter, "status", [...statusFilter.options].map((option) => option.value));
  };

  const updateSummary = () => {
    if (!database) return;
    const playableCount = new Set(catalog().gameGroups(database, platformFilter?.value || "all")
      .filter(group => group.status === "playable").map(group => group.game.id)).size;
    document.querySelectorAll("[data-compatibility-count]").forEach((element) => {
      element.textContent = String(playableCount);
    });

    // The publisher's M4 Pro / 24GB example is fixed in the HTML, not tied to report order.
    document.querySelectorAll("[data-compatibility-updated]").forEach((element) => {
      element.textContent = formatDate(database.updatedAt, locale());
    });
  };

  // ---- Card grid ----------------------------------------------------------------
  const cardCache = new Map();
  const reducedMotion = () => window.matchMedia?.("(prefers-reduced-motion: reduce)").matches;

  const render = () => {
    if (!database) return;
    updateSummary();
    if (!list) return;

    const selectedLocale = locale();
    const query = (search?.value || "").trim().toLocaleLowerCase(selectedLocale);
    const selectedStatus = statusFilter?.value || "all";
    const profiles = new Map(
      database.testProfiles.map((profile) => [profile.id, profile])
    );
    const selectedPlatform = platformFilter?.value || "all";
    const platformGames = catalog().gameGroups(database, selectedPlatform);
    const groups = platformGames
      .map(group => ({...group, records:group.reports.map(report => ({report, profile:profiles.get(report.testProfileId)}))}))
      .filter(({ game, records, status }) => {
        if (!records.length) return false;
        if (selectedStatus !== "all" && status !== selectedStatus) return false;
        if (!query) return true;
        return Object.values(game.titles).some((title) => (
          typeof title === "string" && title.toLocaleLowerCase(selectedLocale).includes(query)
        ));
      })
      .sort((left, right) => {
        const displayOrder = catalog().compareGameGroups(left, right);
        return displayOrder || left.gameIndex - right.gameIndex;
      });

    const before = new Map();
    list.querySelectorAll(".c-card").forEach((card) => {
      before.set(card.dataset.gameId, card.getBoundingClientRect());
    });

    const cards = groups.map((group) => {
      const { game, status, summary, records } = group;
      let entry = cardCache.get(game.id);
      if (!entry) {
        entry = document.createElement("button");
        entry.type = "button";
        entry.className = "c-card gcard";
        entry.dataset.gameId = game.id;
        entry.setAttribute("aria-haspopup", "dialog");
        entry.addEventListener("click", () => openDetails(entry.group, locale()));
        cardCache.set(game.id, entry);
      }
      entry.group = group;
      entry.dataset.status = status;
      entry.dataset.tone = summary.tone;
      entry.dataset.launchPlatform = group.launchPlatform;

      const sortedRecords = sortRecords(records);
      const description = catalog().describe(summary, message);
      const titleWrap = document.createElement("div");
      const displayTitle = localizedText(game.titles, selectedLocale);
      appendTextElement(titleWrap, "h3", "", displayTitle);
      if (game.titles.en && displayTitle !== game.titles.en) {
        appendTextElement(titleWrap, "span", "c-en", game.titles.en);
      }
      const platformRow = document.createElement("div");
      platformRow.className = "c-plats";
      const platformNames = group.platformResults.map(({ launchPlatform }) => (
        catalog().platformLabel(launchPlatform, message)
      ));
      platformNames.forEach((name) => appendTextElement(platformRow, "span", "c-plat", name));
      const statusRow = document.createElement("div");
      statusRow.className = "c-row";
      const headlineVersion = summary.versions[0] || sortedRecords[0]?.report.forgePlayVersion;
      const versionText = reportVersion({ forgePlayVersion: headlineVersion });
      appendTextElement(statusRow, "span", "c-ver", versionText);
      appendTextElement(statusRow, "span", "chip " + (toneChipClass[summary.tone] || "warn"), shortStatusText(summary));
      entry.replaceChildren(titleWrap, platformRow, statusRow);
      entry.setAttribute("aria-label", [displayTitle, ...platformNames, "ForgePlay " + versionText, description.statusText].join(", "));
      return entry;
    });

    list.replaceChildren(...cards);
    if (before.size && !reducedMotion() && typeof Element.prototype.animate === "function") {
      cards.forEach((card) => {
        const start = before.get(card.dataset.gameId);
        const end = card.getBoundingClientRect();
        if (start) {
          const dx = start.left - end.left;
          const dy = start.top - end.top;
          if (dx || dy) {
            card.animate(
              [{ transform: "translate(" + dx + "px," + dy + "px)" }, { transform: "none" }],
              { duration: 460, easing: "cubic-bezier(.2,.8,.2,1)" }
            );
          }
        } else {
          card.animate(
            [{ opacity: 0, transform: "scale(.9)" }, { opacity: 1, transform: "none" }],
            { duration: 340, easing: "cubic-bezier(.2,.8,.2,1)" }
          );
        }
      });
    }

    list.setAttribute("aria-busy", "false");
    document.querySelectorAll("[data-compatibility-results]").forEach((element) => {
      element.textContent = formatCountMessage("compat.gameCount", groups.length, "{count} games");
    });
    if (emptyState) {
      emptyState.hidden = groups.length !== 0;
      emptyState.textContent = message(selectedPlatform !== "all" && !platformGames.length ? "compat.platformEmpty" : "compat.empty");
    }
    if (openGameId && modal?.open) {
      const openGroup = groups.find(({ game }) => game.id === openGameId);
      if (openGroup) openDetails(openGroup, selectedLocale);
    }
  };

  const load = async () => {
    try {
      database = await catalog().load();
      document.querySelectorAll("[data-website-reports-scope]").forEach((element) => {
        element.hidden = database.websiteReportIds.length === 0;
      });
      buildSegments();
      render();
    } catch {
      if (list) {
        list.replaceChildren();
        list.setAttribute("aria-busy", "false");
      }
      if (errorState) {
        errorState.hidden = false;
        errorState.textContent = message(
          "compat.dataError",
          "The compatibility database could not be loaded."
        );
      }
    }
  };

  bindSegment(platformFilter, "platform");
  bindSegment(statusFilter, "status");
  search?.addEventListener("input", render);
  statusFilter?.addEventListener("change", render);
  platformFilter?.addEventListener("change", render);
  document.addEventListener("forgeplay:localechange", () => {
    buildSegments();
    render();
  });
  load();
})();
