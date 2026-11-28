# Modern Command-Line Utilities Guide

A curated list of fast, modern, and user-friendly replacements for standard UNIX/C utilities. Most of these are written in Rust or Go and offer features like colorized output, syntax highlighting, and smart defaults.

---

## 📂 File Listing & Navigation

### 1. eza (replaces `ls`)
* **Core Advantages:** Vibrant color-coding by file type, built-in Git status tracking, and an integrated tree-view layout.
* **Documentation:** `man eza` (if installed via package manager) or `eza --help`.
* **Example Usage:** `eza -la --git` (Long format, including hidden files and Git status).

### 2. bat (replaces `cat`)
* **Core Advantages:** Syntax highlighting for dozens of programming languages, automatic paging (like `less`), and Git modification markers in the gutter.
* **Documentation:** `man bat` or `bat --help`.
* **Example Usage:** `bat README.md`

### 3. zoxide (replaces `cd`)
* **Core Advantages:** A smarter navigation tool that remembers your most frequently visited directories so you can jump to them using short abbreviations.
* **Documentation:** `zoxide --help`.
* **Example Usage:** `z cse` (Jumps instantly to your complex CSE path).

---

## 🔍 Searching & Text Processing

### 4. ripgrep / rg (replaces `grep`)
* **Core Advantages:** Outperforms standard grep by magnitudes. It respects your `.gitignore` files by default and intelligently skips hidden files and binaries.
* **Documentation:** `man rg` or `rg --help`.
* **Example Usage:** `rg "ControlMaster" ~/.ssh/`

### 5. fd (replaces `find`)
* **Core Advantages:** Replaces the convoluted syntax of `find -name "*test*"` with a simpler, faster default search syntax that features colorized outputs.
* **Documentation:** `man fd` or `fd --help`.
* **Example Usage:** `fd config`

### 6. fzf (replaces Ctrl+R / Interactive Search)
* **Core Advantages:** A command-line fuzzy finder that lets you visually search through your command history, files, or processes interactively as you type.
* **Documentation:** `man fzf` or `fzf --help`.
* **Example Usage:** `history | fzf`

---

## 💾 System Monitoring & Disk Space

### 7. btop / htop (replaces `top`)
* **Core Advantages:** Beautiful, interactive, and mouse-clickable system monitors that show real-time CPU, memory, disk, and network stats.
* **Documentation:** `man btop`.
* **Example Usage:** `btop`

### 8. duf (replaces `df`)
* **Core Advantages:** Displays a clean, colorized, and well-organized table of your disk usage instead of the messy, hard-to-read layout of standard `df`.
* **Documentation:** `duf --help`.
* **Example Usage:** `duf`

### 9. dust (replaces `du`)
* **Core Advantages:** An instant, visual breakdown of exactly which folders and files are taking up the most space on your hard drive.
* **Documentation:** `dust --help`.
* **Example Usage:** `dust`

---

## 💡 Documentation Cheat Sheet

* **`man <command>`**: Exhaustive technical reference (handles exit codes, environment variables, deep edge cases).
* **`<command> --help`**: Built-in developer guide with full flag descriptions.
* **`tldr <command>`**: Community-driven practical cheat sheet showing only the top 5-8 real-world copy-pasteable examples.
