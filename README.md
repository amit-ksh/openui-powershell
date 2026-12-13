# OpenUI for PowerShell

**Native Windows desktop UI (WPF) driven from PowerShell.** One cmdlet, `Show-OpenUI`, turns an OpenUI Lang answer, or the objects in your pipeline, into a real WPF window that fills in live while the model streams; `Register-OpenUITool` adds safe tools the model can call. Works on Windows PowerShell 5.1 and PowerShell 7, with no .NET SDK, no build step and no binaries in the package.

[![CI](https://github.com/amit-ksh/openui-powershell/actions/workflows/ci.yml/badge.svg)](https://github.com/amit-ksh/openui-powershell/actions/workflows/ci.yml)
![Conformance](https://img.shields.io/badge/OpenUI%20conformance-59%2F59%20%C2%B7%2012%2F12-brightgreen)
![PowerShell](https://img.shields.io/badge/PowerShell-5.1%20%7C%207.x%20(Windows)-5391fe)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

> Unofficial. Not affiliated with Thesys. The C# core ports the logic of the MIT-licensed [OpenUI](https://github.com/thesysdev/openui) language runtime. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

Built for the Burn The Chat buildathon, Renderer track.

## Install

Windows PowerShell 5.1 or PowerShell 7: `Expand-Archive openui-powershell-0.1.0.zip`, then `Import-Module .\OpenUI\OpenUI.psd1`.

```powershell
Get-Process | ConvertTo-OpenUI -Property Name, Id, CPU, WS | Show-OpenUI -Prompt 'Dashboard of the heaviest processes'
```

The entry has an offline mode (recorded streams, no key, no network) so you can try it straight after installing, and live presets for OpenAI-compatible endpoints (Nebius DeepSeek V4.1 Flash is the default preset).

Full details, usage and the "For judges" section: [powershell/README.md](powershell/README.md). User guide (install, first UI, tools, safety, connecting a model): [hosted guide](https://amit-ksh.github.io/openui-connector/guide.html).

## Conformance

The C# core runs the official OpenUI 1.0 fixtures, pinned and unedited in [`spec-fixtures/1.0/`](spec-fixtures/PINNED.md), and its system prompt is byte-compared against reference output. Observed in this repository:

| Core | Language | Level 1, program | Level 2, interactions | Prompt goldens |
|---|---|---:|---:|---:|
| PowerShell | C# | 59/59 | 12/12 | 5/5 |

Level 2 runs against a headless fake renderer, as the fixture README describes; the host's real widget wiring has its own tests (counts are in [powershell/README.md](powershell/README.md)).

## Run the tests

```
powershell -NoProfile -File powershell\tools\test.ps1   # Windows PowerShell 5.1
pwsh -NoProfile -File powershell\tools\test.ps1         # PowerShell 7
```

## Release archives

```
pwsh -NoProfile -File powershell\tools\package.ps1   # dist/openui-powershell-<v>.zip
```

| Archive | Contents |
|---|---|
| `openui-powershell-<v>.zip` | the `OpenUI/` module folder (no tests) |

## Repository layout

| Folder | What is in it |
|---|---|
| `powershell/` | `OpenUI/` (the module), `tests/`, `tools/` |
| `tools/` | Sample-stream generator and the opt-in live test |
| `spec-fixtures/` | Official OpenUI conformance fixtures, never edited |
| `docs/` | Design notes, decisions and handoff |
| `.github/workflows/ci.yml` | PowerShell tests on Windows PowerShell 5.1 and PowerShell 7, and packaging |

Design notes: [architecture](docs/02-architecture.md), [PowerShell adapter](docs/07-powershell-adapter.md), [security](docs/09-security.md), [testing](docs/10-testing-and-conformance.md), [decisions](docs/12-decisions.md), [submission checklist](docs/11-submission-checklist.md), [handoff](docs/HANDOFF.md).

## Sibling renderers

The same OpenUI design for other hosts: [Godot](https://github.com/amit-ksh/openui-godot) and [Blender](https://github.com/amit-ksh/openui-blender).

## License

[MIT](LICENSE), Copyright (c) 2026 Amit Sharma. Third-party notices: [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). Unofficial; not affiliated with Thesys.
