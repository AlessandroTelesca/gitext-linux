# Notice

**gitext-linux**, a Linux build of the Avalonia port of Git Extensions by begota98
(https://github.com/begota98/gitextensions), based on Git Extensions
(https://github.com/gitextensions/gitextensions), GPL-3.0.

The project as a whole is licensed under the GNU General Public License v3.0; see
[LICENSE.md](LICENSE.md). The third-party material below keeps its own licence.

## Icons

Icon sources are recorded file by file in
[`src/app/GitUI/Resources/Icons/originals/_Icon Sources.txt`](src/app/GitUI/Resources/Icons/originals/_Icon%20Sources.txt).
Only the PNG and ICO files directly in `src/app/GitUI/Resources/Icons/` are shipped; the
`originals/` and `artwork/` folders are source material and are not part of the build.

| Icon set | Author | Licence | Link |
| --- | --- | --- | --- |
| Fugue Icons (shadowless set) | Yusuke Kamiyamane | CC BY 3.0 | https://p.yusukekamiyamane.com/ |
| FatCow Free Icons | FatCow Web Hosting | CC BY 3.0 US | https://www.fatcow.com/free-icons |
| Octicons (`PullRequest`, `GitHub32`, `github`) | GitHub, Inc | MIT | https://primer.style/foundations/icons |
| LED icon set (`branch-led-orig`, source of the branch icons) | LED24 (led24.de) | Free to use; credit appreciated; the icons must not be passed off as your own | http://led24.de/iconset/ |
| Boolean icon set (`1359436327_Manual`) | Prax08 (The Pixel Icon City) | CC BY 3.0 | http://creativecommons.org/licenses/by/3.0/ |
| Clean 3D icons (hourglass status badge) | Mysitemyway | CC BY 4.0 (as stated on the IconArchive page) | https://www.iconarchive.com/show/clean-3d-icons-by-mysitemyway/glossy-3d-blue-hourglass-icon.html |

Credit as required by CC BY 3.0: "Fugue Icons, (C) 2013 Yusuke Kamiyamane,
https://p.yusukekamiyamane.com/, licensed under CC BY 3.0
(http://creativecommons.org/licenses/by/3.0/)". Several Fugue icons were recoloured or
combined, so some shipped files are modified versions.

Backgrounds (`src/app/GitUI/Resources/Backgrounds/`): rhinestone abstract background by
noodledoodle, Vecteezy
(https://www.vecteezy.com/vector-art/136250-rhinestone-abstract-background-vector).
Illustration credit: www.Vecteezy.com.

Third-party logos (GitHub, GitLab, Bitbucket, Azure DevOps, Visual Studio, PuTTY,
PowerShell, Git and similar) are trademarks of their owners and are used only to identify
the matching feature or tool.

### Icons replaced to keep the icon set licence-clean

These icons came from a non-commercial licence or from a source with no named licence. They
were replaced by shadowless Fugue icons under the same file name.

| File | Replaced by (Fugue) |
| --- | --- |
| `EyeOpened.png` | `eye.png` |
| `EyeClosed.png` | `eye-close.png` |
| `CherryPick.png` | `fruit.png` |
| `SubmodulesSync.png` | `arrow-circle-double.png` |
| `Key.png` | `key.png` |
| `GotoCurrentRevision.png` | `arrow-stop.png` |
| `Merge.png` | `arrow-merge.png` |
| `PullMerge.png` | `arrow-merge-270.png` |
| `PullRebase.png` | `arrow-return-270.png` |

## Fonts

(added in a later step)

## Libraries

Only the main third-party libraries are named here; this is not a full dependency inventory.

- Avalonia (MIT): https://github.com/AvaloniaUI/Avalonia
- AvaloniaEdit (MIT): https://github.com/AvaloniaUI/AvaloniaEdit

Everything else comes in through NuGet packages and the git submodules under `externals/`,
each with its own licence.
