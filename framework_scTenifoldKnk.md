# scTenifoldKnk Virtual Knockout — Framework (as run)

Tool: **scTenifoldKnk 2.0.0** (real R package, CRAN, installed in sandbox `Rlib`)
Data: real 10x PBMC3k raw counts, 2,700 cells x 32,738 genes
(`data/pbmc3k_raw.h5ad` → `data/counts_genes_x_cells.mtx`, genes detected in
>=3 cells: 13,714 x 2,700). KO genes run: `SPI1`, `IRF8`.
Entry point: `scripts/run_scTenifoldKnk.R` (run from sandbox root)

## Computational pipeline (inside scTenifoldKnk)
1. **QC** (`qc=TRUE`): drop cells with library size <1000 or mito ratio >0.1,
   drop genes in <5% of cells (`qc_minPCT`), remove outlier cells.
2. **Network construction** (`nc_*`, via scTenifoldNet): subsample
   `nc_nCells=500` cells, build `nc_nNet=10` gene networks (ensemble).
   Each network: PCA of the expression matrix (3 components, `nc_nComp`) +
   gene–gene similarity → adjacency matrix. Built once for WT.
3. **Knockout network**: delete the KO gene, rebuild the same networks.
4. **Tensor decomposition** (`td_*`): stack WT+KO networks into a tensor,
   decompose (rank `td_K=3`, up to 1000 iterations) to denoise/embed them.
5. **Manifold alignment** (`ma_*`): align WT and KO embeddings into a common
   2-D space (`ma_nDim=2`, heat kernel `ma_heatT=10`) so each gene has a
   WT position and a KO position.
6. **Differential regulation** (`dr_*`): per-gene displacement distance
   between WT/KO positions → chi-square test → p-value; fold-change and
   direction (up/down, `dr_direction`) computed per gene.

Actual call used:
```r
scTenifoldKnk(countMatrix = counts, gKO = "SPI1", qc = TRUE,
              nc_nCells = 500, nc_nNet = 10, seed = 42)
# (same with gKO = "IRF8"); all other parameters are package defaults
```

## Outputs
All data-frame/matrix components of the result list are written to
`results/sctenifoldknk_<GENE>_<component>.csv` — the key one is the
differential-regulation table (gene, distance/statistic, fold change,
p-value, adjusted p-value). Log: `sctkf_run_log.txt`.

## Reading the results
- Significant perturbed genes: small p-value / adjusted p-value.
- Direction column: predicted up- or down-regulation after KO.
- Cross-check vs the earlier Ridge/CellOracle-style run
  (`results/ko_SPI1_all_genes.csv`): genes predicted by *both* methods are
  higher-confidence. For SPI1 both should point at the monocyte program
  (LYZ, S100A8/9, CST3, TYROBP...).

## Limitations
- In-silico prediction from observational data, not a wet-lab knockout.
- Network built from 500-cell subsamples (package default/ensemble design);
  results can vary slightly with seed.
- Validate top hits experimentally before biological claims.
