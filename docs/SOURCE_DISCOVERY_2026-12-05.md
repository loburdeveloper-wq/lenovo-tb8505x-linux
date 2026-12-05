# Discovered source tree — 2026-12-05

This inventory is based on the developer's **local PowerShell and WSL output**. These directories are not yet copied into this GitHub repository.

## WSL workspace

`/home/Windows-is-shit/m8-build/`

- `port-tb8505x/` — device port, scripts, configurations and generated directories
- `kernel/` — Git-tracked Linux/Android kernel source tree
- `logs/` — build logs
- `output-tb8505x/` — output images

## Device port top-level content

| Item | Observed | Import policy |
|---|---|---|
| `build.sh` | 156 bytes | Review and import source |
| `customizelk.py` | 2,483 bytes | Review and import source |
| `README.md` | 5,927 bytes | Review and import |
| `deviceinfo` | 1,330 bytes | Review and import |
| `deviceinfo.original` | 1,364 bytes | Preserve as reference, review provenance |
| `TB8505X_PORT_PREP_REPORT.json` | 868 bytes | Review before import |
| `.gitlab-ci.yml` | 1,015 bytes | Review before import |
| `NEXT_STEPS_UA.txt` | 1,275 bytes | Review before import |
| `overlay/` | Directory, contents not inventoried yet | Inspect and select |
| `build/`, `out/`, `workdir/` | Directories | Do not upload blindly (generated artefacts likely) |

## Kernel Git state

- Current branch: **`halium-10-4.9`**.
- `git status --short -uno` produced no output. This means **no displayed tracked-file changes**; it does **not** check untracked files, nor whether custom changes are already committed.
- `origin` is a **local** path, not a public upstream Git URL:
  `/mnt/c/Users/bohdan/Downloads/Lenovo_TB8505X_Kernel_Source_Audit_v2/kernel_source`.
- The origin directory might have been moved or removed during cleanup; current existence has **not been verified**.
- Kernel commit SHA, actual upstream provenance, branch history, licenses, patches and build configuration **remain to be inspected**.

## Next source-import action

Export and share the eight small source/config/documentation files from `port-tb8505x/` for review. Do not publish `kernel/`, `overlay/`, binary blobs or personal device dumps until reviewed.

When importing the kernel, preserve license notices and provenance, and publish only original/redistributable source or reproducible patches with upstream links.
