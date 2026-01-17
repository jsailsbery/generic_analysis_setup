# jupyter_ex (local research notebooks)

This repo is set up to run **entirely in containers** (no Python packages installed on your laptop).

It currently includes:
- `notebooks/` – Jupyter notebooks for exploration
- `tests/` – lightweight unit tests


### Modern build (recommended)
- Python 3.12
- Focused notebook + data + viz stack
- Designed for local research/exploration

Run JupyterLab:

```bash
docker compose -f compose.yml up --build
```

Open:
- http://localhost:8888

Stop:

```bash
docker compose -f compose.yml down
```

### Legacy build (kept for compatibility)
The original files remain:
- `Dockerfile`
- `requirements.txt`

If you need the old environment exactly:

```bash
docker build -t jupyter_ex:legacy .
docker run --rm -it -p 8888:8888 -v "$(pwd)":/app jupyter_ex:legacy
```

## Data & outputs

Local-only directories (gitignored):
- `data/raw/`, `data/interim/`, `data/processed/`
- `outputs/figures/`, `outputs/tables/`

These folders are created with `.gitkeep` so the structure is preserved.

## Notes
- If you need additional libraries, prefer adding them to `requirements.txt` (modern build).
- Keep notebooks calling into `sspp/` (or other Python modules) so your work stays reusable.
