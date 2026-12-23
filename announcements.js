(() => {
  "use strict";

  const cacheBustedDataURL = (path) => {
    const url = new URL(path, document.baseURI);
    url.searchParams.set("refresh", Date.now().toString());
    return url.href;
  };

  const typeMessageKeys = {
    project: "updates.typeProject",
    release: "updates.typeRelease"
  };

  const latestCards = document.querySelectorAll("[data-latest-announcement]");
  const list = document.querySelector("[data-announcement-list]");
  const databaseURL = cacheBustedDataURL(
    list ? "site-data/announcements-full.json" : "site-data/announcements.json"
  );
  const emptyState = document.querySelector("[data-announcement-empty]");
  const errorState = document.querySelector("[data-announcement-error]");
  let database = null;

  const site = () => window.ForgePlaySite;
  const locale = () => site()?.getLocale() || document.documentElement.lang || "en";
  const message = (key, fallback = "") => site()?.message(key) || fallback;

  const localizedText = (value, selectedLocale) => {
    if (!value) return "";
    if (typeof value === "string") return value;
    return value[selectedLocale] || value.en || value.ko || Object.values(value)[0] || "";
  };

  const localizedParagraphs = (value, selectedLocale) => {
    if (!value || typeof value !== "object") return [];
    const paragraphs = (
      value[selectedLocale]
      || value.en
      || value.ko
      || Object.values(value)[0]
    );
    return Array.isArray(paragraphs)
      ? paragraphs.filter((paragraph) => (
        typeof paragraph === "string" && paragraph.trim()
      ))
      : [];
  };

  const formatDate = (value, selectedLocale) => {
    const date = new Date(`${value}T00:00:00Z`);
    if (Number.isNaN(date.valueOf())) return value;
    return new Intl.DateTimeFormat(selectedLocale, {
      year: "numeric",
      month: "short",
      day: "numeric",
      timeZone: "UTC"
    }).format(date);
  };

  const announcementAnchorId = (identifier) => `update-${identifier}`;
  const announcementDetailHref = (identifier) => (
    `updates.html#${announcementAnchorId(identifier)}`
  );

  const localizedHref = (href, selectedLocale) => {
    if (!href || href.startsWith("#") || /^[a-z][a-z0-9+.-]*:/i.test(href)) {
      return href;
    }
    const [pathAndQuery, fragment = ""] = href.split("#", 2);
    const [path] = pathAndQuery.split("?", 1);
    return `${path}?lang=${encodeURIComponent(selectedLocale)}${fragment ? `#${fragment}` : ""}`;
  };

  const applyLinkDestination = (link, href, selectedLocale) => {
    if (!link) return;
    const destination = localizedHref(href, selectedLocale);
    link.href = destination;
    if (/^https?:/i.test(destination)) {
      link.target = "_blank";
      link.rel = "noopener noreferrer";
    } else {
      link.removeAttribute("target");
      link.removeAttribute("rel");
    }
  };

  const sortedAnnouncements = () => {
    return [...(database?.announcements || [])].sort((left, right) => {
      const featuredDifference = Number(right.featured) - Number(left.featured);
      if (featuredDifference !== 0) return featuredDifference;
      return right.publishedAt.localeCompare(left.publishedAt);
    });
  };

  const renderLatest = (announcement, selectedLocale) => {
    latestCards.forEach((card) => {
      const type = card.querySelector("[data-announcement-type]");
      const date = card.querySelector("[data-announcement-date]");
      const title = card.querySelector("[data-announcement-title]");
      const summary = card.querySelector("[data-announcement-summary]");
      const link = card.querySelector("[data-announcement-link]");
      if (type) {
        type.textContent = message(
          typeMessageKeys[announcement.type],
          announcement.type
        );
      }
      if (date) date.textContent = formatDate(announcement.publishedAt, selectedLocale);
      if (title) title.textContent = localizedText(announcement.titles, selectedLocale);
      if (summary) summary.textContent = localizedText(announcement.summaries, selectedLocale);
      applyLinkDestination(link, announcement.href, selectedLocale);
    });
  };

  const appendTextElement = (parent, tag, className, text) => {
    const element = document.createElement(tag);
    if (className) element.className = className;
    element.textContent = text;
    parent.append(element);
    return element;
  };

  const bulletLinePattern = /^(\s*)-\s+(.+)$/;

  const appendEmphasizedText = (parent, text) => {
    // A small text-only format: emphasis never permits HTML or executable markup.
    let offset = 0;
    for (const match of text.matchAll(/\*\*([^*]+)\*\*/g)) {
      parent.append(document.createTextNode(text.slice(offset, match.index)));
      appendTextElement(parent, "strong", "", match[1]);
      offset = match.index + match[0].length;
    }
    parent.append(document.createTextNode(text.slice(offset)));
  };

  const imageLocales = ["en", "ko", "de", "es", "fr", "ja", "zh-Hans", "zh-Hant"];
  const imageMatchesLocale = (asset, selectedLocale) => {
    if (!Array.isArray(asset.locales)) return true;
    const effective = imageLocales.includes(selectedLocale) ? selectedLocale : "en";
    return asset.locales.includes(effective);
  };

  const appendImage = (parent, asset, selectedLocale, className = "") => {
    if (!imageMatchesLocale(asset, selectedLocale)) return;
    if (!/^site-assets\/announcements\/[a-z0-9-]+\.(?:jpg|png|gif)$/.test(asset.src)) return;
    const figure = document.createElement("figure");
    figure.className = className;
    const caption = localizedText(asset.caption, selectedLocale);
    const link = document.createElement("a");
    link.href = asset.src;
    link.target = "_blank";
    link.rel = "noopener noreferrer";
    const image = document.createElement("img");
    image.src = asset.src;
    image.alt = localizedText(asset.alt, selectedLocale) || caption;
    image.loading = "lazy";
    image.width = asset.width || 1280;
    image.height = asset.height || 831;
    link.append(image);
    figure.append(link);
    appendTextElement(figure, "figcaption", "", caption);
    parent.append(figure);
  };

  const appendAction = (parent, action, selectedLocale) => {
    const releaseDownload = /^https:\/\/github\.com\/Facta-Leopard\/ForgePlay\/releases\/download\/v([0-9]+\.[0-9]+\.[0-9]+)\/ForgePlay-\1-[0-9]+\.dmg$/;
    if (!["https://github.com/Facta-Leopard/ForgePlay/issues", "site-assets/guide.html", "https://facta-leopard.github.io/ForgePlayVP/", "https://store.steampowered.com/subscriber_agreement/", "https://github.com/Sikarugir-App/Sikarugir", "updates.html#update-forgeplay-2-1-0-released", "updates.html#update-forgeplay-graphics-optimization-research", "updates.html#update-forgeplay-fopla-development-20261111", "updates.html#update-forgeplay-fopla-optimization-20261127", "updates.html#update-forgeplay-fopla-final-stretch-20261215", "https://x.com/asha_shar/status/2110083127741702241", "https://github.com/Facta-Leopard/ForgePlay/releases/tag/v2.3.0", "https://support.apple.com/en-us/149521", "https://www.microsoft.com/en-us/security/blog/2026/10/30/inside-malicious-claude-code-branded-cursor-extension-persistent-ssh-backdoor/", "https://apps.apple.com/us/app/forgeplayvp/id6821667893"].includes(action.href)
      && !releaseDownload.test(action.href)) return;
    const link = appendTextElement(parent, "a", "update-feedback-button", localizedText(action.label, selectedLocale));
    const href=action.href==='https://facta-leopard.github.io/ForgePlayVP/'?action.href+selectedLocale+'/':action.href;
    applyLinkDestination(link, href, selectedLocale);
    link.setAttribute("aria-label", localizedText(action.accessibilityLabel, selectedLocale));
  };

  const appendBulletList = (parent, lines) => {
    const rootList = document.createElement("ul");
    rootList.className = "update-card-list";
    const stack = [{ indentation: 0, list: rootList, lastItem: null }];

    lines.forEach((line) => {
      const match = bulletLinePattern.exec(line);
      if (!match) return;
      const indentation = match[1].replaceAll("\t", "  ").length;

      while (stack.length > 1 && indentation < stack.at(-1).indentation) {
        stack.pop();
      }

      let context = stack.at(-1);
      if (indentation > context.indentation && context.lastItem) {
        const nestedList = document.createElement("ul");
        context.lastItem.append(nestedList);
        context = { indentation, list: nestedList, lastItem: null };
        stack.push(context);
      }

      const item = appendTextElement(context.list, "li", "", "");
      appendEmphasizedText(item, match[2]);
      context.lastItem = item;
    });

    parent.append(rootList);
  };

  // A deliberately small, text-only table format. Invalid shapes remain prose;
  // cell contents use the same safe emphasis renderer as ordinary paragraphs.
  const appendTable = (parent, lines) => {
    if (lines.length < 3 || !lines.every(line => /^\|.*\|$/.test(line.trim()))) return false;
    const rows = lines.map(line => line.trim().slice(1, -1).split("|").map(cell => cell.trim()));
    const [headers, separators, ...body] = rows;
    if (!headers.length || rows.some(row => row.length !== headers.length)
      || !separators.every(cell => /^:?-{3,}:?$/.test(cell))) return false;
    const wrapper = document.createElement("div");
    wrapper.className = "update-card-table-wrap";
    wrapper.tabIndex = 0;
    wrapper.setAttribute("role", "region");
    wrapper.setAttribute("aria-label", headers.join(" · "));
    const table = document.createElement("table");
    table.className = "update-card-table";
    const head = document.createElement("thead");
    const headRow = document.createElement("tr");
    const appendCell = (row, tag, value, index) => {
      const cell = document.createElement(tag);
      if (tag === "th") cell.setAttribute("scope", "col");
      if (separators[index].endsWith(":")) cell.className = "update-card-table-number";
      appendEmphasizedText(cell, value);
      row.append(cell);
    };
    headers.forEach((value, index) => appendCell(headRow, "th", value, index));
    head.append(headRow);
    const tbody = document.createElement("tbody");
    body.forEach(values => {
      const row = document.createElement("tr");
      values.forEach((value, index) => appendCell(row, "td", value, index));
      tbody.append(row);
    });
    table.append(head, tbody);
    wrapper.append(table);
    parent.append(wrapper);
    return true;
  };

  const appendStructuredParagraph = (parent, paragraph) => {
    const trimmed = paragraph.trim();
    if (trimmed.startsWith("## ")) {
      appendTextElement(parent, "h3", "update-card-section-title", trimmed.slice(3));
      return;
    }
    if (trimmed === "---") {
      const divider = document.createElement("hr");
      divider.className = "update-card-divider";
      parent.append(divider);
      return;
    }

    const lines = trimmed.split(/\r?\n/);
    if (appendTable(parent, lines)) return;
    if (lines.length && lines.every((line) => bulletLinePattern.test(line))) {
      appendBulletList(parent, lines);
      return;
    }

    const element = appendTextElement(
      parent,
      "p",
      trimmed.startsWith("※") ? "update-card-note" : "",
      ""
    );
    appendEmphasizedText(element, trimmed);
  };

  const renderList = (announcements, selectedLocale) => {
    if (!list) return;
    const previousOpenStates = new Map(
      [...list.querySelectorAll(".update-card")].map((article) => [
        article.id,
        article.querySelector("details")?.open
      ])
    );
    const fragment = document.createDocumentFragment();
    announcements.forEach((announcement, index) => {
      const article = document.createElement("article");
      article.className = "update-card";
      article.id = announcementAnchorId(announcement.id);
      article.dataset.type = announcement.type;
      if (index === 0) article.classList.add("update-card-latest");

      const disclosure = document.createElement("details");
      disclosure.className = "update-card-disclosure";
      disclosure.open = previousOpenStates.get(article.id) ?? index === 0;
      const heading = document.createElement("summary");
      heading.className = "update-card-summary";

      const meta = document.createElement("span");
      meta.className = "update-card-meta";
      appendTextElement(meta, "span", "update-card-index", String(index + 1).padStart(2, "0"));
      appendTextElement(
        meta,
        "span",
        "update-card-type",
        message(typeMessageKeys[announcement.type], announcement.type)
      );
      appendTextElement(
        meta,
        "time",
        "update-card-date",
        formatDate(announcement.publishedAt, selectedLocale)
      ).dateTime = announcement.publishedAt;

      const copy = document.createElement("span");
      copy.className = "update-card-copy";
      const title = appendTextElement(
        copy, "span", "update-card-title", localizedText(announcement.titles, selectedLocale)
      );
      title.setAttribute("role", "heading");
      title.setAttribute("aria-level", "2");
      appendTextElement(
        copy, "span", "update-card-excerpt", localizedText(announcement.summaries, selectedLocale)
      );
      const indicator = appendTextElement(heading, "span", "update-card-toggle", "+");
      indicator.setAttribute("aria-hidden", "true");
      heading.prepend(meta, copy);

      const content = document.createElement("div");
      content.className = "update-card-content";
      const paragraphs = localizedParagraphs(announcement.paragraphs, selectedLocale);
      if (paragraphs.length) {
        const body = document.createElement("div");
        body.className = "update-card-body";
        paragraphs.forEach((paragraph, index) => {
          appendStructuredParagraph(body, paragraph);
          (announcement.images || []).filter(asset => asset.afterParagraph === index)
            .forEach(asset => appendImage(body, asset, selectedLocale, "update-inline-image"));
          if (announcement.video?.afterParagraph === index) {
            const video=window.ForgePlayVideo?.create(announcement.video);
            if(video)body.append(video);
          }
          if (announcement.action?.afterParagraph === index) appendAction(body, announcement.action, selectedLocale);
          (announcement.actions || []).filter(action => action.afterParagraph === index)
            .forEach(action => appendAction(body, action, selectedLocale));
        });
        content.append(body);
      }

      const galleryImages = (announcement.images || []).filter(asset => asset.afterParagraph === undefined);
      if (galleryImages.length) {
        const gallery = document.createElement("div");
        gallery.className = "update-images";
        galleryImages.forEach(asset => appendImage(gallery, asset, selectedLocale));
        content.append(gallery);
      }

      if (announcement.href !== announcementDetailHref(announcement.id)) {
        const link = appendTextElement(
          content,
          "a",
          "text-link update-card-link",
          message("updates.openLink", "Open update ↗")
        );
        applyLinkDestination(link, announcement.href, selectedLocale);
      }

      disclosure.append(heading, content);
      article.append(disclosure);
      fragment.append(article);
    });

    list.replaceChildren(fragment);
    list.setAttribute("aria-busy", "false");
    if (emptyState) emptyState.hidden = announcements.length !== 0;

    openRequestedAnnouncement();
  };

  const openRequestedAnnouncement = () => {
    const requestedCard = document.getElementById(window.location.hash.slice(1));
    if (!requestedCard?.classList.contains("update-card")) return;
    const disclosure = requestedCard.querySelector("details");
    if (disclosure) disclosure.open = true;
    window.requestAnimationFrame(() => requestedCard.scrollIntoView({ block: "start" }));
  };

  const render = () => {
    if (!database) return;
    const selectedLocale = locale();
    const announcements = sortedAnnouncements();
    if (announcements[0]) renderLatest(announcements[0], selectedLocale);
    renderList(announcements, selectedLocale);
  };

  const load = async () => {
    try {
      const response = await fetch(databaseURL, {
        cache: "no-store",
        headers: { Accept: "application/json" }
      });
      if (!response.ok) throw new Error(`HTTP ${response.status}`);
      database = await response.json();
      render();
    } catch {
      if (list) {
        list.replaceChildren();
        list.setAttribute("aria-busy", "false");
      }
      if (errorState) {
        errorState.hidden = false;
        errorState.textContent = message(
          "updates.dataError",
          "Updates could not be loaded."
        );
      }
    }
  };

  document.addEventListener("forgeplay:localechange", render);
  window.addEventListener("hashchange", openRequestedAnnouncement);
  load();
})();
