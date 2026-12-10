"use strict";

const list = document.getElementById("program-list");
const search = document.getElementById("search");
const status = document.getElementById("status");
const viewer = document.getElementById("viewer");
const title = document.getElementById("program-title");
const copyStatus = document.getElementById("copy-status");
const buttons = [...document.querySelectorAll(".copy")];
let programs = [];
let selected = null;
const timers = new WeakMap();

// Highlight text with DOM nodes, never interpret source as HTML.
const tokens = /<!--[\s\S]*?-->|\/\*[\s\S]*?\*\/|\/\/[^\r\n]*|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|<\/?[%!?]?[A-Za-z_][\w:.-]*|\b(?:using|namespace|public|private|protected|partial|class|void|string|int|bool|if|else|foreach|return|new|var|get|set|true|false|null|static|out|in)\b|\b\d+(?:\.\d+)?\b/g;

function highlight(element, source) {
    const fragment = document.createDocumentFragment();
    let offset = 0;
    for (const match of source.matchAll(tokens)) {
        fragment.append(document.createTextNode(source.slice(offset, match.index)));
        const value = match[0];
        const span = document.createElement("span");
        span.className = value.startsWith("<!--") || value.startsWith("//") || value.startsWith("/*") ? "t-comment"
            : value.startsWith('"') || value.startsWith("'") ? "t-string"
            : value.startsWith("<") ? "t-tag"
            : /^\d/.test(value) ? "t-number" : "t-keyword";
        span.textContent = value;
        fragment.append(span);
        offset = match.index + value.length;
    }
    fragment.append(document.createTextNode(source.slice(offset)));
    element.replaceChildren(fragment);
}

function renderList() {
    const term = search.value.trim().toLowerCase();
    const filtered = programs.filter(p => (p.number + " " + Number(p.number) + " " + p.title).toLowerCase().includes(term));
    list.replaceChildren();
    for (const p of filtered) {
        const b = document.createElement("button");
        b.type = "button";
        b.className = "program";
        b.setAttribute("aria-pressed", String(selected?.number === p.number));
        const n = document.createElement("span");
        n.className = "number";
        n.textContent = "PROGRAM " + p.number;
        const name = document.createElement("strong");
        name.textContent = p.title;
        const sub = document.createElement("small");
        sub.textContent = "View ASPX and C# →";
        b.append(n, name, sub);
        b.addEventListener("click", () => openProgram(p, true));
        list.append(b);
    }
    status.textContent = filtered.length ? filtered.length + " practicals available" : "No matching programs.";
}

function openProgram(program, scroll) {
    selected = program;
    document.getElementById("program-number").textContent = "PROGRAM " + program.number;
    title.textContent = program.title;
    highlight(document.getElementById("aspx-code"), program.aspx);
    highlight(document.getElementById("csharp-code"), program.csharp);
    for (const button of buttons) {
        clearTimeout(timers.get(button));
        button.textContent = "Copy code";
    }
    viewer.hidden = false;
    renderList();
    if (scroll) {
        history.replaceState(null, "", "#program-" + program.number);
        title.focus({ preventScroll: true });
        viewer.scrollIntoView({ block: "start", behavior: "smooth" });
    }
}

async function copyText(value) {
    if (navigator.clipboard && window.isSecureContext) {
        try { await navigator.clipboard.writeText(value); return; } catch (_) { /* use fallback */ }
    }
    const field = document.createElement("textarea");
    field.value = value;
    field.setAttribute("readonly", "");
    field.style.position = "fixed";
    field.style.left = "-9999px";
    document.body.append(field);
    field.select();
    let copied = false;
    try { copied = document.execCommand("copy"); } finally { field.remove(); }
    if (!copied) throw new Error("Clipboard access denied");
}

for (const button of buttons) {
    button.addEventListener("click", async () => {
        if (!selected) return;
        const value = selected[button.dataset.file];
        const filename = button.dataset.file === "aspx" ? "Default.aspx" : "Default.aspx.cs";
        const active = selected;
        clearTimeout(timers.get(button));
        try {
            await copyText(value);
            copyStatus.textContent = filename + " copied with original indentation.";
            if (active !== selected) return;
            button.textContent = "✓ Copied!";
        } catch (_) {
            copyStatus.textContent = "Clipboard unavailable. Select the code and copy manually.";
            if (active !== selected) return;
            button.textContent = "Copy manually";
        }
        timers.set(button, setTimeout(() => { button.textContent = "Copy code"; }, 2200));
    });
}

search.addEventListener("input", renderList);
document.getElementById("back").addEventListener("click", () => {
    document.getElementById("catalog-title").scrollIntoView({ behavior: "smooth" });
    search.focus({ preventScroll: true });
});

fetch("programs.json")
    .then(response => {
        if (!response.ok) throw new Error("Source unavailable");
        return response.json();
    })
    .then(data => {
        programs = data;
        renderList();
        const number = location.hash.match(/^#program-(\d{2})$/)?.[1];
        const target = programs.find(p => p.number === number);
        if (target) openProgram(target, true);
    })
    .catch(() => { status.textContent = "Could not load the source code. Please refresh the page."; });
