<h1 align="center">floret</h1>

<div align="center">

<center><b><i>"The reasonable man adapts himself to the world: the unreasonable one persists in trying to adapt the world to himself. Therefore all progress depends on the unreasonable man."</i></b></center> <a href="https://de.wikipedia.org/wiki/George_Bernard_Shaw">-George Bernard Shaw</a>

<br>

![Built with](https://img.shields.io/badge/Built%20with-C%2B%2B20-informational?style=flat-square&logo=cplusplus)
![macOS · Windows](https://img.shields.io/badge/macOS%20%C2%B7%20Windows%20%C2%B7%20-support-blue?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-inactive?style=flat-square)
![status](https://img.shields.io/badge/status-early%20alpha-yellow?style=flat-square)
<br>
![Version](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square)
![built without](https://img.shields.io/badge/built%20without-AI-lightgrey?style=flat-square)

| [The Pitch](#the-pitch) - [Features](#features) - [Getting Started](#getting-started) - [How it works](#how-it-works) - [The Goal](#the-goal) |
:----------------------------------------------------------: |
| [Releases & Changelogs](#releases--changelogs) - [Documentation](#documentation) - [Support & FAQ](#support--faq) - [Gallery](#gallery) - [Credits](#credits) - [License](#license)

</div>

<table style="border: none; border-collapse: collapse;">
<tr>
<td width="45%" align="center" valign="middle" style="border: none;">
<img src="./docs/assets/floret1_logo.png" width="100%" alt="floret logo">
</td>
<td width="55%" valign="middle" style="border: none;">


**An open-source, light-weight and speed optimized drawing application for sketching, creating, modifying and exporting images while relying entirly on keyboard controls and commands to navigate.**

Floret integrates essential drawing tools and editing features into a cohesive workspace, providing a consistent and efficient approach to working with visual compositions. Its streamlined interface and carefully designed workflows prioritize simplicity and precision, avoiding the unnecessary complexity often found in traditional graphics software.

</td>
</tr>
</table>

<div align="center">

### The Pitch
floret is a light-weight, bloat-free drawing application written in c++. Navigation, object property specification, object placement and other features are all controllable through either keyboard shortcuts or context commands. It allows users to draw complex constillations that would otherwise require repetitive mouse movements and more complicated software.

floret is best suited for people creating title pages, presentation pages and geometry-focused drawings. Using raylib to render and export, the image is updated in realtime (read more in [How it works](#how-it-works)).

### Features
*coming soon*


</div>

### Getting Started
Getting started is easy. No need to compile or build anything from source. Choose one of the public release builds in the [Release](https://github.com/schmalzl/floret/releases) tab, which is either a portable executable or a installer based release. Simply follow the installation instructions (also explained in detail in docs.md) and launch floret.


### How it works
Upon creating objects in floret, these will be stored in a vectors which are read by the renderer and displayed / updated in realtime.
*More detailed information coming soon*

### The Goal


### Releases & Changelogs
Stable, pre-tested and pre-compiled executables and installers are available under the [Releases](https://github.com/schmalzl/floret/releases) tab.

Reading the changelogs is a good way to keep up to date with the things floret has to offer, and maybe will give you ideas of some features that you've been ignoring until now!
<br> See: [changelog.txt](./docs/changelog.txt).

### Documentation
A fully fletched and decorated documentation (Markdown Format) about floret is available [here](./docs/docs.md).
<br><sub>I will try to always keep the docs updated to the current version. Looking at the [Changelogs](./docs/changelogs.txt) is also always a good a idea to keep yourself updated.</sub>

### Support & FAQ
New here? For first-time users and users having trouble installing and working with floret,
<br>See: [Getting Started](#getting-started) and [docs.md](./docs/docs.md) for many tutorials and references.
<br>See: Changes in [changelog.txt](./docs/changelog.txt).
<br>See: [Issues](https://github.com/schmalzl/floret/issues) for open and closed issues other community members are having.

### Gallery
*coming soon*

### Credits
Developed and published by Kian Schmalzl on GitHub.

"I started taking notes for my classes back in grade seven. From that point on I hated the idea of using a trackpad for drawing and sketching on a computer. And since I didn't always carry around a mouse to get repetitive movements done faster, I needed a program that is able to do everything with text commands and key controls. I believe that the core mechanics of floret which I've worked out in spanish class seem to solve these problems."

Embeds [raylib](https://github.com/raysan5/raylib) rendering library by Ramon Santamaria (zlib license).
<br> Embeds [toml++](https://github.com/marzer/tomlplusplus) TOML config parser and serializer by Mark Gillard (MIT License).
<br> Uses [Inter](https://fonts.google.com/specimen/Inter) Variable Font for UI by Rasmus Andersson (SIL Open Font License, Version 1.1).


### License
floret is licensed under the MIT License. View [LICENSE.txt](./LICENSE.txt) for more information.

floret used several internal libraries and assets for rendering, file management and UI. All these libraries and assets are included in the [vendor](./vendor/) and [assets](./assets/) folder of this GitHub Repository. See Credits for more information about licensing and usage of external tools.