<p align="center">
  <img src="media/icon.png" alt="" width="128">
</p>

<h1 align="center">Sonari</h1>

<p align="center">
  A web browser for Windows 11 with a Liquid Glass interface, written in Rust.
</p>

<p align="center">
  <a href="https://github.com/trymakos/sonari/releases/latest"><img src="https://img.shields.io/github/v/release/trymakos/sonari?label=version&color=0a7aff" alt="Latest version"></a>
  <img src="https://img.shields.io/badge/Windows%2011-64--bit-0a7aff" alt="Windows 11, 64-bit">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0-0a7aff" alt="License: GPL-3.0"></a>
</p>

<p align="center">
  <a href="https://github.com/trymakos/sonari/releases/latest/download/Sonari-Setup.exe"><b>Download Sonari</b></a>
  &nbsp;&nbsp;|&nbsp;&nbsp;
  <a href="README.pt-BR.md">Leia em português</a>
</p>

<p align="center">
  <img src="media/hero.webp" alt="Sonari's Start Page: glass widgets over the Carina Nebula" width="900">
</p>

Sonari draws its own window, tabs, menus and pages. Websites run on WebView2, the Chromium engine that
Windows 11 already has and keeps up to date, so the download is only a few megabytes.

It comes from the family of [Mako 27 Carina](https://github.com/trymakos/mako), named after the Carina Nebula, and works on its own.

## What it does

**Security from the first page.** Ads and trackers are blocked without installing anything. The shield beside the
address shows which trackers were kept out, and the Privacy Report adds them up. The report stays on your computer.

**Tabs your way.** Separate, compact, vertical, as drops on a glass island, in the sidebar or in an overview. Pull a tab off
to give it a window of its own, or drop it on another window. The page goes on without loading again.
Rest the pointer on a tab to see how much memory it is using.

<table>
  <tr>
    <td width="50%"><img src="media/shield.webp" alt="The shield's panel, with the trackers kept out of a page"></td>
    <td width="50%"><img src="media/drops.webp" alt="Tabs as drops on a glass island"></td>
  </tr>
  <tr>
    <td align="center">The shield</td>
    <td align="center">Tabs as drops</td>
  </tr>
</table>

**A Start Page of your own.** 24 widgets wherever you put them, over your wallpaper, a picture of space from NASA's
library, or any picture you like.

<table>
  <tr>
    <td width="50%"><img src="media/light.webp" alt="The Start Page in the light theme"></td>
    <td width="50%"><img src="media/dark.webp" alt="The Start Page in the dark theme"></td>
  </tr>
  <tr>
    <td align="center">Light</td>
    <td align="center">Dark</td>
  </tr>
</table>

**And also:**

- **Translation on your PC:** read websites in your language, for free, with the translator of Firefox. Nothing of what you read is
  sent to anyone.
- **Downloads in parts:** files of 10 MB or more come in up to eight pieces at once, on websites that allow it. That is
  faster where the website limits each connection, and the usual speed elsewhere. Pause, close Sonari, and resume
  where it stopped.
- **Profiles** for work, school and home, each with its own cookies, history, Favorites and extensions.
- **Picture in Picture:** a right click on a video keeps it in a small window over everything, and changes its speed and subtitles.
- **Chrome extensions,** installed from the Chrome Web Store, each with its button in the toolbar.
- **Websites as apps:** any site can have a window and an icon of its own, with the same account or another.
- **Web Inspector:** WebKit's own, with a mode that shows a page at the size of a phone. Turn it on in *Settings → Advanced*.
- **Files of your PC:** PDFs, pictures, videos and text open here too.
- **Favorites with folders:** in the bar, the sidebar, the Start Page and a page of their own.
- **Reader:** the article alone, without what is around it.
- **Passwords** kept on your PC, sealed with your Windows account.
- **Import** open tabs, favorites, history and passwords from Chrome, Edge, Brave, Vivaldi, Opera and Firefox.
- **What you closed comes back** with `Ctrl+Shift+T`, even after you turned off the PC. Or have your tabs there every time Sonari opens.
- **Light, dark, and a darker dark that is nearly black,** in English, Portuguese, Spanish, French, German and Italian.

## Install

1. Download [**Sonari-Setup.exe**](https://github.com/trymakos/sonari/releases/latest/download/Sonari-Setup.exe).
2. Open it. It installs Sonari for you alone, without administrator rights.

You need Windows 11, 64-bit. On Windows 10 (version 2004 or newer) Sonari is totally experimental: the glass may be missing or look
wrong, and it may be slow or close by itself.

> [!NOTE]
> Sonari does not have a Windows certificate yet, so SmartScreen may show a warning the first time. Choose
> *More info*, then *Run anyway*. To be sure the file is ours, compare it with the `SHA256SUMS.txt` of its
> [release](https://github.com/trymakos/sonari/releases/latest).

There is nothing to install in `mako-sonari.exe`, the program alone: put it in a folder you will keep and open it.

## Updates

They come by themselves. Sonari looks for a new version when it opens and once a day, by asking GitHub for the latest
release here. It downloads it, checks that it is signed with Sonari's own key, and waits for you to restart: your
windows and tabs come back. *Settings → Updates* shows how it stands and turns that off.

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
([MPL 2.0](https://www.mozilla.org/MPL/2.0/)). The Web Inspector is [WebKit](https://webkit.org)'s
([its notices](shell/platform-windows/src/sonari/inspector/NOTICES.txt)). The typeface is Mako iPanema, made from
[Inter](https://github.com/rsms/inter) ([OFL 1.1](https://openfontlicense.org)), and the icons are
[Cupertino Icons](https://pub.dev/packages/cupertino_icons). The photographs that tell what is new are from
[Unsplash](https://unsplash.com/license).

The picture behind the Start Page above is [Cosmic Cliffs in the Carina Nebula](https://webbtelescope.org/contents/media/images/2022/031/01G77PKB8NKR7S8Z6HBXMYATGJ). Image: NASA, ESA, CSA, STScI.
The websites in the pictures are made up.

Sonari is an independent project. It is not made by, or connected with, Apple, Google, Microsoft or NASA.
