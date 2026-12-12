(function () {
  "use strict";

  // --- Theme toggle (initial theme is set pre-paint in the layout head) ---
  var toggle = document.querySelector(".theme-toggle");
  if (toggle) {
    toggle.addEventListener("click", function () {
      var next = document.documentElement.getAttribute("data-theme") === "dark" ? "light" : "dark";
      document.documentElement.setAttribute("data-theme", next);
      try { localStorage.setItem("tf-theme", next); } catch (e) {}
    });
  }

  // Follow OS theme changes unless the user picked one explicitly
  var mq = window.matchMedia("(prefers-color-scheme: dark)");
  mq.addEventListener("change", function (e) {
    var stored = null;
    try { stored = localStorage.getItem("tf-theme"); } catch (err) {}
    if (!stored) {
      document.documentElement.setAttribute("data-theme", e.matches ? "dark" : "light");
    }
  });

  // --- Solutions dropdown: grace period so crossing the gap to the panel
  // doesn't instantly close it (plain CSS :hover has no forgiveness here) ---
  document.querySelectorAll(".nav-dropdown").forEach(function (dd) {
    var closeTimer = null;

    function open() {
      if (closeTimer) {
        clearTimeout(closeTimer);
        closeTimer = null;
      }
      dd.classList.add("open");
    }

    function scheduleClose() {
      if (closeTimer) clearTimeout(closeTimer);
      closeTimer = setTimeout(function () {
        dd.classList.remove("open");
        closeTimer = null;
      }, 400);
    }

    dd.addEventListener("mouseenter", open);
    dd.addEventListener("mouseleave", scheduleClose);
    dd.addEventListener("focusin", open);
    dd.addEventListener("focusout", function (e) {
      if (!dd.contains(e.relatedTarget)) scheduleClose();
    });
  });

  // --- Code tabs on the home page (arrow keys move between tabs) ---
  document.querySelectorAll("[data-tabs]").forEach(function (box) {
    var tabs = Array.prototype.slice.call(box.querySelectorAll('[role="tab"]'));
    function select(tab) {
      tabs.forEach(function (t) {
        var on = t === tab;
        t.setAttribute("aria-selected", on ? "true" : "false");
        t.tabIndex = on ? 0 : -1;
        document.getElementById(t.getAttribute("aria-controls")).hidden = !on;
      });
    }
    tabs.forEach(function (tab, i) {
      tab.addEventListener("click", function () { select(tab); });
      tab.addEventListener("keydown", function (e) {
        var step = e.key === "ArrowRight" ? 1 : e.key === "ArrowLeft" ? -1 : 0;
        if (!step) return;
        var next = tabs[(i + step + tabs.length) % tabs.length];
        select(next);
        next.focus();
      });
    });
  });

  // --- Docs: collapse the page list on narrow screens, so content comes first ---
  if (window.matchMedia("(max-width: 900px)").matches) {
    var pages = document.querySelector(".doc-pages");
    if (pages) pages.removeAttribute("open");
  }

  // --- Docs: copy button on every code block ---
  document.querySelectorAll(".doc-content pre").forEach(function (pre) {
    var box = pre.closest(".highlighter-rouge, figure.highlight") || pre;
    if (box.parentNode.classList.contains("doc-code")) return;
    var wrap = document.createElement("div");
    wrap.className = "doc-code";
    box.parentNode.insertBefore(wrap, box);
    wrap.appendChild(box);
    var btn = document.createElement("button");
    btn.type = "button";
    btn.textContent = "Copy";
    btn.addEventListener("click", function () {
      navigator.clipboard.writeText(pre.textContent).then(function () {
        btn.textContent = "Copied";
        setTimeout(function () { btn.textContent = "Copy"; }, 1800);
      });
    });
    wrap.appendChild(btn);
  });

  // --- Docs: "On this page", built from the headings, following the scroll ---
  var toc = document.querySelector(".doc-toc");
  if (toc) {
    var headings = Array.prototype.slice.call(document.querySelectorAll(".doc-content h2[id], .doc-content h3[id]"));
    if (headings.length > 1) {
      var links = headings.map(function (h) {
        var li = document.createElement("li");
        var a = document.createElement("a");
        li.className = "toc-" + h.tagName.toLowerCase();
        a.href = "#" + h.id;
        a.textContent = h.textContent;
        li.appendChild(a);
        toc.querySelector("ul").appendChild(li);
        return a;
      });
      toc.hidden = false;
      var mark = function () {
        var current = 0;
        headings.forEach(function (h, i) {
          if (h.getBoundingClientRect().top < 120) current = i;
        });
        links.forEach(function (a, i) {
          if (i === current) a.setAttribute("aria-current", "true");
          else a.removeAttribute("aria-current");
        });
      };
      window.addEventListener("scroll", mark, { passive: true });
      mark();
    }
  }

  // --- Mobile nav ---
  var navToggle = document.querySelector(".nav-toggle");
  if (navToggle) {
    navToggle.addEventListener("click", function () {
      var open = document.body.classList.toggle("nav-open");
      navToggle.setAttribute("aria-expanded", open ? "true" : "false");
      navToggle.setAttribute("aria-label", open ? "Close menu" : "Open menu");
    });
  }

  // --- Copy buttons (any element with [data-copy]) ---
  document.querySelectorAll("[data-copy]").forEach(function (btn) {
    btn.addEventListener("click", function () {
      var text = btn.getAttribute("data-copy");
      navigator.clipboard.writeText(text).then(function () {
        var label = btn.querySelector(".copy-label");
        var original = label ? label.textContent : null;
        btn.classList.add("copied");
        if (label) label.textContent = "Copied";
        setTimeout(function () {
          btn.classList.remove("copied");
          if (label && original) label.textContent = original;
        }, 1800);
      });
    });
  });
})();
