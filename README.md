# Vovney — a skeptical DevOps pet for Codex

> Production was fine before your revolutionary AI deployment.

![Vovney character gallery](assets/gallery.png)

**Vovney** is a custom animated desktop companion for the Codex app: a tiny, stern guardian of production with an oversized bald head, black glasses, a substantial gray beard, and a dramatically serious leather coat.

This repository contains the finished pet, nine animation states, sixteen gaze directions, and preview images. It is an asset package: no server, API key, model download, or build step is needed to install it. The pet itself does not run an AI model or review code; Codex chooses its animations as a visual companion.

## Meet the character

| “I told you so” | Suspicious review | Watching the cursor |
| --- | --- | --- |
| ![Facepalm animation](assets/previews/failed.gif) | ![Review animation](assets/previews/review.gif) | ![Gaze animation](assets/previews/look-loop.gif) |

The joke is a battle-tested administrator confronting yet another promise that a new tool will fix everything. He greets you reluctantly, asks for approval with impatient open palms, inspects results with a skeptical squint, and delivers a theatrical facepalm when things go wrong. His tiny legs and enormous beard make the seriousness deliberately ridiculous.

### Inspiration and history

The supplied portrait and memes identify the intended inspiration as **Evgeniy Vovney (Евгений Вовней)**, an IT professional with a public presence in Russian-language technology discussions. His [public LinkedIn profile](https://kz.linkedin.com/in/evgeniy-vovney) lists VK. In his [first-person career retrospective](https://ru.linkedin.com/posts/evgeniy-vovney_career-engineering-devops-activity-7440738827159134208-Yatf), he describes moving from on-premises infrastructure toward DevOps in 2020, joining EPAM in 2021, and joining Sber in August 2022.

The commission described him as a meme-like figure in the Russian-speaking IT community, skeptical of AI and new technology. That characterization is the creative brief for this caricature, not an independently verified statement about every view held by the real person. The provided memes supplied the exaggerated expressions, old-school administrator attitude, and long black coat. The final toy-like artwork was generated with ImageGen and assembled into an animation atlas.

**Wikipedia reference:** no dedicated English- or Russian-language Wikipedia biography of Evgeniy Vovney was found during research on September 7, 2026. The links above are the available primary references; this project does not invent a Wikipedia biography. For background, see Wikipedia on [DevOps](https://en.wikipedia.org/wiki/DevOps), [Sberbank](https://en.wikipedia.org/wiki/Sberbank), and [VK (company)](https://en.wikipedia.org/wiki/VK_(company)). These are context links, not biographies of Vovney.

This is an unofficial caricature project. It does not imply endorsement by Evgeniy Vovney, OpenAI, Sber, or VK.

## Install

You need a Codex desktop app build that supports custom **v2 pets**. This package was installed and validated on macOS on September 7, 2026. The custom-pet layout below follows the local hatch-pet workflow used to create this package; it is not presented as a documented, stable public OpenAI API.

1. Download this repository as a ZIP, extract it, and open a terminal in its root folder.
2. Run:

```sh
sh scripts/install.sh
```

The script copies only `pet.json` and `spritesheet.webp` into `${CODEX_HOME:-$HOME/.codex}/pets/vovney/`. It does not modify application settings, install dependencies, or access the network. If Vovney is already installed, it stops. To replace an existing installation while preserving a timestamped backup:

```sh
sh scripts/install.sh --force
```

3. Relaunch Codex if the new pet is not discovered immediately. In your build's pet selection controls, choose **Vovney**. Installation makes the asset available; it does not automatically select it. Menu names and feature availability can vary between app builds.

### Manual installation

Copy these two files together into the pet directory:

```text
~/.codex/pets/vovney/
├── pet.json
└── spritesheet.webp
```

If `CODEX_HOME` is set, use `$CODEX_HOME/pets/vovney/` instead. Do not install only the image, rename `spritesheet.webp`, or omit `spriteVersionNumber: 2` from the manifest. Preview files are not required at runtime.

### Uninstall

Select a different pet, then remove the `vovney` directory from your Codex pets folder. Keep a copy of any customized files first. Backups made by the installer are separate sibling directories.

## How it works

`pet.json` supplies the identifier, display name, description, sprite version, and relative image path. `spritesheet.webp` is an RGBA atlas: **1536 × 2288 pixels**, arranged as **8 columns × 11 rows** of **192 × 208 pixel cells**. Codex selects cells and plays the state animations. The asset contains no executable behavior or audio.

| Row | State | Frames | Personality |
| --- | --- | ---: | --- |
| 0 | Idle | 6 | Breathing and a skeptical blink |
| 1 | Running right | 8 | Determined movement on tiny legs |
| 2 | Running left | 8 | Matching leftward movement |
| 3 | Waving | 4 | A compact greeting |
| 4 | Jumping | 5 | Crouch, lift, peak, descent, settle |
| 5 | Failed | 8 | Disbelief, facepalm, resignation |
| 6 | Waiting | 6 | An impatient request for approval |
| 7 | Working (`running`) | 6 | Stationary typing mime, not locomotion |
| 8 | Review | 6 | Suspicious inspection and beard stroking |
| 9–10 | Look directions | 16 | A clockwise gaze sweep |

The gaze sequence starts at **up (000°)** and advances in **22.5°** steps through right, down, and left. The neutral resting view is distinct from the upward gaze. The packaged atlas also includes a neutral cell at row 0, column 6; all other unused cells are transparent.

![All animation states and gaze frames](assets/contact-sheet.png)

<details>
<summary>See the labeled gaze-direction sheet</summary>

![Sixteen gaze directions](assets/look-directions.png)

</details>

## Images and screenshots

The gallery at the top is a presentation of exact frames extracted from the packaged atlas. GIFs show actual animation frames; the contact sheet shows the complete asset layout. These are asset previews, **not screenshots of the Codex application**. A browser screenshot could not be captured because the environment blocked local-page browser access. The [local preview page](docs/preview.html) is included so you can open it on your own computer and capture screenshots if desired.

## Repository layout

```text
pet.json                  Runtime manifest (English metadata)
spritesheet.webp          Finished transparent v2 atlas
README.md                 Overview, story, installation and gallery
CREDITS.md                Provenance and source notes
SHA256SUMS                Runtime-file checksums
scripts/install.sh        Local installer with optional backup
assets/                   PNG stills, screenshots and animated GIFs
docs/preview.html         Standalone local gallery, no dependencies
docs/validation.md        Validation results and known minor limitations
```

To publish, put the contents of this folder at the root of a new GitHub repository. All README image links are relative and work without an external image host. No repository URL or owner name is hardcoded.

## Validation and limitations

The installed sprite passed v2 dimensions/layout, transparency, and independent visual checks. All four cardinal directions passed blind review. Some intermediate gaze axes are subtle in isolated frames, and small bow-depth differences remain between poses; these were accepted as minor warnings in the full loop. See [validation notes](docs/validation.md).

## Credits and rights

The maintainer confirms that Evgeniy Vovney authorized the use of his likeness for this character and that the rights holders authorized the use of the reference photographs to create the published artwork. To the best of the maintainer’s knowledge, this use complies with the agreed terms and infringes no copyright, likeness, privacy or other third-party rights. These permissions do not authorize others to reuse the likeness or photographs.

Vovney is a fictional character inspired by a real person. His lines and reactions satirize the everyday frustrations of software deployment. They are invented for the character and should not be attributed to the person who inspired him. The humor is intended to be free of discrimination and personal insult.

See [CREDITS.md](CREDITS.md). No blanket license applies to the artwork or package. Publishing a repository does not itself grant an open-source license or rights to the real person's likeness. The original supplied photographs and memes are not redistributed here.

The [MIT License](scripts/LICENSE) covers only the shell installer in `scripts/`. It grants no rights to the character, name, likeness, sprite sheet, previews or other artwork.
