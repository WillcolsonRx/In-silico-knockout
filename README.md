# scTenifoldKnk Virtual Knockout on GitHub Codespaces

Beginner guide. You need: a GitHub account with the **GitHub Student
Developer Pack** verified (github.com/education — verify with your student
email / ID). Codespaces gives you a free cloud computer in the browser;
verified students get a monthly allowance of core-hours (enough for many
runs like this; a 2-core machine uses hours slowest, 4-core is faster
but burns hours 2x as fast — for this job pick **4-core**).

## Step 1 — Put these files on GitHub
1. Go to github.com → **+** (top right) → **New repository**.
   Name it e.g. `sctenifoldknk-pbmc3k`. Public is fine. Click **Create**.
2. On the repo page click **uploading an existing file**.
3. Drag in everything from this kit folder: `.devcontainer/`,
   `scripts/`, `data/`, and this `README.md`. Click **Commit changes**.
   (GitHub web upload: folders are preserved when you drag the whole
   folder contents at once; if a folder won't upload, use "Add file"
   folder-by-folder, or unzip locally and use github.dev — see Step 2.)

   Easier alternative: unzip the kit locally, then in the repo click
   **Code → Open with GitHub Codespaces**, and drag the files into the
   Codespaces file explorer (left sidebar) instead.

## Step 2 — Open your Codespace
1. Repo page → green **Code** button → **Codespaces** tab →
   **Create codespace on main**.
2. Machine: choose **4 cores** if offered (speed), else default 2-core.
3. First build takes ~5–10 minutes (it installs R + scTenifoldKnk for
   you). Wait until the terminal shows `scTenifoldKnk ready`.

## Step 3 — Run the knockout (one command)
In the terminal at the bottom of Codespaces, type:

```
Rscript scripts/run_knockout.R SPI1 IRF8
```

- Delete `SPI1 IRF8` to use the defaults, or add more genes:
  `Rscript scripts/run_knockout.R SPI1 IRF8 TCF7`
- The machine here is faster, so expect roughly **3–8 minutes per gene**.
  You will see steps like `QC complete`, `Building gene regulatory networks`.

## Step 4 — Get your results
1. In the left file explorer open the `results/` folder.
2. Right-click the CSV file(s) → **Download**. That's your result table:
   genes ranked by how much the knockout perturbs them (look at the
   p-value / adjusted p-value columns — smallest = most affected).

## Step 5 — Stop the machine (save your free hours!)
Codespaces keep billing your allowance while they run, even idle.
- Click the menu (hamburger) → **Codespaces** → stop/delete this one, or
- In the repo: **Code → Codespaces → ⋯ → Stop codespace**.
Next time, reopening the same codespace is instant (image is cached)
and you only re-pay for the minutes you actually compute.

## Troubleshooting
- `scTenifoldKnk ready` never appeared → rebuild: menu → Reload Window,
  or delete the codespace and create a new one (first build only).
- "gene not found" → the gene must be in `data/genes.txt`; check spelling
  (all caps, e.g. `SPI1`).
- Ran out of core-hours → wait for the monthly reset, or switch back to
  the 2-core machine type.

## Files in this kit
- `.devcontainer/` — tells Codespaces: install R 4.4 + scTenifoldKnk.
- `scripts/run_knockout.R` — the one-command runner above.
- `data/counts_genes_x_cells.mtx`, `data/genes.txt` — real PBMC3k counts
  (13,714 genes x 2,700 cells), ready for scTenifoldKnk.
- `framework_scTenifoldKnk.md` — what the method does, step by step.
