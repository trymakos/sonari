<p align="center">
  <img src="media/icon.png" alt="" width="112">
</p>

<h1 align="center">Sonari</h1>

<p align="center">
  A web browser for Windows 11, made of Liquid Glass and written in Rust.
</p>

<p align="center">
  <a href="https://github.com/trymakos/sonari/releases/latest/download/Sonari-Setup.exe"><img src="media/download.png" alt="Download Sonari for Windows" height="48"></a>
</p>

<p align="center">
  <a href="https://github.com/trymakos/sonari/releases/latest"><img src="https://img.shields.io/github/v/release/trymakos/sonari?label=version&color=0a7aff" alt="Latest version"></a>
  <img src="https://img.shields.io/badge/Windows%2011-64--bit-0a7aff" alt="Windows 11, 64-bit">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0-0a7aff" alt="License: GPL-3.0"></a>
</p>

<p align="center">
  <a href="README.pt-BR.md">Leia em português</a>
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="media/start-dark.webp">
    <img src="media/start-light.webp" alt="Sonari's Start Page: a clock, the date, Favorites and a to-do list, all of glass, over a photograph" width="100%">
  </picture>
</p>

Sonari draws its own window, tabs, menus and pages. Websites run on WebView2, the Chromium engine that Windows 11 already
has and keeps up to date, so the download is only a few megabytes.

## What it does

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="media/shield.webp" alt="The shield's panel over a page, with the trackers that were kept out" width="100%">
      <p><b>No ads, no trackers</b><br>Blocked from the first page, with nothing to install. The shield shows who was kept out, and the report stays on your PC.</p>
    </td>
    <td width="50%" valign="top">
      <img src="media/tabs.webp" alt="The card of a tab, with a picture of its page and the memory it takes" width="100%">
      <p><b>Tabs your way</b><br>In a row, compact, as drops or down the sidebar. Rest the pointer on one to see its page and how much memory it takes.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="media/translate.webp" alt="A page in English, now in Portuguese, with the translation's card open" width="100%">
      <p><b>Translation on your PC</b><br>Read websites in your language with the translator of Firefox. Nothing of what you read is sent to anyone.</p>
    </td>
    <td width="50%" valign="top">
      <img src="media/extensions.webp" alt="The popup of an extension, open under its button in the toolbar" width="100%">
      <p><b>Chrome extensions</b><br>Installed from the Chrome Web Store, each with its button in the toolbar.</p>
    </td>
  </tr>
</table>

### Everything in the sidebar

Tabs one under the other, Tab Groups, Favorites, the Reading List and History. In light, dark, or a darker dark that is nearly black.

<img src="media/sidebar.webp" alt="Sonari in the dark theme, with its tabs, Tab Groups and what was saved in the sidebar" width="100%">

### And also

- **A Start Page of your own:** 40 widgets wherever you put them, over your wallpaper or any picture you like. Favorites,
  tasks and the rest go in your order by dragging.
- **Profiles** for work, school and home, each with its own cookies, history, Favorites and extensions.
- **Websites as apps:** any site can have a window and an icon of its own, with the same account or another.
- **Downloads in parts:** files of 10 MB or more come in up to eight pieces at once, on websites that allow it. Pause, close
  Sonari, and resume where it stopped.
- **Torrents:** magnet links and `.torrent` files, with no other program. You see what is in them and say yes before anything starts.
- **A toolbar of your own:** drag in what you use, each extension included, and leave out the rest.
- **Spelling and translation in the right click:** correct a word, or translate only the ones you chose.
- **Printing** with the pages in sight, and saving them as a PDF.
- **Picture in Picture:** a right click on a video keeps it in a small window over everything.
- **Web Inspector:** WebKit's own, with a mode that shows a page at the size of a phone. Turn it on in *Settings → Advanced*.
- **Reader:** the article alone, without what is around it.
- **Files of your PC:** PDFs, pictures, videos and text open here too.
- **Passwords** kept on your PC, sealed with your Windows account.
- **Import** open tabs, favorites, history and passwords from Chrome, Edge, Brave, Vivaldi, Opera and Firefox.
- **What you closed comes back** with `Ctrl+Shift+T`, even after you turned off the PC.
- **Six languages:** English, Portuguese, Spanish, French, German and Italian.

## Install

1. Download [**Sonari-Setup.exe**](https://github.com/trymakos/sonari/releases/latest/download/Sonari-Setup.exe).
2. Open it. It installs Sonari for you alone, without administrator rights.

You need Windows 11, 64-bit. On Windows 10 (version 2004 or newer) Sonari is totally experimental: the glass may be missing or look
wrong, and it may be slow or close by itself.

> [!NOTE]
> Sonari does not have a Windows certificate yet, so SmartScreen may show a warning the first time. Choose
> *More info*, then *Run anyway*. To be sure the file is ours, compare it with the `SHA256SUMS.txt` of its
> [release](https://github.com/trymakos/sonari/releases/latest).

Opening `mako-sonari.exe` on its own offers to install Sonari once (Start menu shortcut and Windows uninstall entry, no extra download or administrator rights), or you can keep using it where it is.

## Updates

They come by themselves. Sonari looks for a new version when it opens and once a day, by asking GitHub for the latest
release here. It downloads it, checks that it is signed with Sonari's own key, and waits for you to restart: your
windows and tabs come back. *Settings → About* shows how it stands and turns that off.

## Your data

It is kept on your PC, in `%APPDATA%\MakoShell` and `%LOCALAPPDATA%\MakoShell`. Uninstalling asks whether to erase it.

## Problems and ideas

[Open an issue](https://github.com/trymakos/sonari/issues/new/choose). Everyone can read it, so leave passwords and addresses you would not share
out of it.

## Source code

It is all here, and it is Rust:

| Folder | What is in it |
| --- | --- |
| [`shell/platform-windows/src/sonari`](shell/platform-windows/src/sonari) | The browser: its window, tabs, pages, menus, settings, downloads and ad blocker |
| [`shell/shell-core/src/sonari`](shell/shell-core/src/sonari) | What it does without Windows: history, favorites, passwords, Tab Groups, Reader |
| [`shell/sonari-torrents`](shell/sonari-torrents) | Torrents, in a process of their own |
| [`shell/sonari-bin`](shell/sonari-bin) | The program |
| [`installer`](installer), [`scripts`](scripts) | The installer, and how a version is packed and signed |

The glass, the menus, the text in each language and the drawing are shared with
[Mako](https://github.com/trymakos/mako), a desktop shell for Windows 11, and stay there. To build Sonari, with Git, Rust and the Visual
Studio C++ build tools:

```powershell
git clone https://github.com/trymakos/sonari
cd sonari
.\build.ps1 -Release
```

It fetches the commit of Mako that this code goes with. You do not need Mako to use Sonari.

## License

[GPL-3.0-only](LICENSE), the same as Mako.

Ads and trackers are recognized with [EasyList and EasyPrivacy](https://easylist.to), the
[uBlock filters](https://github.com/uBlockOrigin/uAssets) and the
[AdGuard Spanish/Portuguese filter](https://github.com/AdguardTeam/AdguardFilters). The downloads in parts follow the
engine of [AB Download Manager](https://github.com/amir1376/ab-download-manager), written anew in Rust. Pages are translated with
[the translator of Firefox](https://github.com/mozilla/translations), by Mozilla and the Bergamot Project
([MPL 2.0](https://www.mozilla.org/MPL/2.0/)). Torrents come with [librqbit](https://github.com/ikatson/rqbit), by Igor Katson and its
contributors ([Apache 2.0](https://github.com/ikatson/rqbit/blob/main/LICENSE)). The Web Inspector is [WebKit](https://webkit.org)'s
([its notices](shell/platform-windows/src/sonari/inspector/NOTICES.txt)). The typeface is Mako iPanema, made from
[Inter](https://github.com/rsms/inter) ([OFL 1.1](https://openfontlicense.org)), and the icons are
[Cupertino Icons](https://pub.dev/packages/cupertino_icons). The photographs, here
and on the page that tells what is new, are from [Unsplash](https://unsplash.com/license).

The websites and extensions in the pictures are made up.

Sonari is an independent project. It is not made by, or connected with, Apple, Google, Microsoft or NASA.
