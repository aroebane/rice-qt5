# Credits

rice-qt5 is distributed under GPL-3.0-or-later (see `LICENSE`, `NOTICE`).

The style and the platform theme are written from scratch. No code, stylesheet text, icon or
other asset of the projects below is copied into rice-qt5. They were read as references, and they
inspired measurements, state behaviour and structure. They are credited here with thanks to
their authors. The licence of each is listed so that a reader can see what it is; none of those
licences applies to rice-qt5.

Each entry gives the upstream repository, the commit that was read and the licence as stated in
that commit.

## Main inspirations

### Qt 5.15 (`qtbase`, `qtquickcontrols2`)
- Upstream: https://code.qt.io/qt/qtbase.git (commit `c68297f6`, 2025-11-25) and
  https://code.qt.io/qt/qtquickcontrols2.git (commit `00c6214`, 2025-11-19).
- Licence: LGPL-3.0, GPL-2.0 or GPL-3.0, or a commercial licence; each commit holds
  `LICENSE.LGPL3`, `LICENSE.GPL3` and the related texts.
- Inspired: the `QStyle` and platform theme interface, how Qt Quick Controls 2 selects a style,
  and the structure of its Basic style, which the QML types follow.

### Breeze (KDE)
- Upstream: https://github.com/KDE/breeze (commit `3d03086`, 2026-11-12).
- Licence: chosen per file. Its `LICENSES/` folder holds `BSD-3-Clause`, `CC0-1.0`,
  `GPL-2.0-only`, `GPL-2.0-or-later`, `GPL-3.0-only`, `LicenseRef-KDE-Accepted-GPL` and `MIT`; the
  `kstyle/` sources carry `GPL-2.0-or-later` and `MIT` tags.
- Inspired: the colours per control state, computed from the palette roles with `KColorUtils::mix`
  style blending, the metric constants, and the animation duration setting.

### Darkly
- Upstream: https://github.com/Bali10050/Darkly (commit `473e799`, 2026-11-11).
- Licence: GPL-2.0-or-later (a source header and an SPDX tag; `COPYING` is the GPL 2 text).
- Inspired: the colours per control state, computed from the palette roles with fixed blend
  factors, and the per-widget animation engines.

## Also studied

These were read for the Qt 5 engine work. The licence line is what the commit states.

| Project | Upstream | Commit | Licence |
|---|---|---|---|
| Kvantum | https://github.com/tsujan/Kvantum | `7ffda1b` | GPL-3.0-or-later (source headers) |
| QtCurve | https://github.com/KDE/qtcurve | `4d8fc76` | LGPL (`COPYING` is the LGPL 2.1 text) |
| qtstyleplugins | https://github.com/qt/qtstyleplugins | `335dbec` | LGPL 2.1 or 3, or commercial (source headers) |
| qtengine | https://github.com/kossLAN/qtengine | `1a8b9c5` | BSD-2-Clause (`LICENSE`) |
| qt5ct-kde | https://aur.archlinux.org/qt5ct-kde.git | `6ca1388` | not examined (a patch only) |

## Dependencies

Linked, not bundled; see `NOTICE`: rice-colors (GPL-3.0-or-later), rice-ini (GPL-3.0-or-later),
Qt 5 (LGPL-3.0-only, or GPL-2.0-only / GPL-3.0-only).
