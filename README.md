# Spatial dynamics and price determinants in the local gasoline retail market: evidence from Greater Santiago

Replication code and data for:

> Henríquez, P. A., Acuña, J., & Apablaza, V. (2025). Spatial dynamics and price determinants in the local gasoline retail market: evidence from Greater Santiago. *Spatial Economic Analysis*, 20(3), 534–557. https://doi.org/10.1080/17421772.2025.2474514

The paper analyses the 93-octane gasoline retail market in Greater Santiago, Chile, using panel data from 371 gas stations collected over 164 days. It estimates spatial price reaction functions and models the determinants of price levels across the metropolitan area.

## Contents

| File / folder | Description |
|---|---|
| `BASE_REGRESIONES_PAPER_G93.dta` | Panel dataset of 93-octane gasoline prices and station characteristics for Greater Santiago (Stata format). |
| `Regressions_Paper_do.do` | Stata do-file that builds the variables, constructs the inverse-distance spatial weight matrices, and reproduces Tables 2, 3, 5 and 6 of the paper. |
| `GEODA/SHP/` | Shapefile of the gas stations (`SHP_Paper_Spatial_Gasoline_93.*`) for spatial analysis in GeoDa or any GIS software. |
| `GEODA/W/B93PCS.gwt` | Spatial weights file (GWT format) used in the GeoDa analysis. |

## Requirements

- **Stata 17+** with the `sp` suite (`spmatrix`, `spxtregress`) and the community-contributed package `estout` (`ssc install estout`).
- **GeoDa** (optional) to explore the shapefile and the spatial weights file.

## How to run

1. Clone or download this repository.
2. Open Stata and set the working directory to the repository folder (see the `cd` line at the top of the do-file).
3. Run `Regressions_Paper_do.do`. The script:
   - generates the auxiliary variables (station density, eastern-sector dummy, payment methods, etc.);
   - creates inverse-distance spatial weight matrices with truncation radii between 1,000 and 2,000 metres;
   - estimates the spatial panel price reaction functions (Table 3);
   - estimates the random-effects model of price-level determinants (Table 6).

## Citation

If you use this code or data, please cite:

```bibtex
@article{henriquez2025spatial,
  author  = {Henr{\'i}quez, Pablo A. and Acu{\~n}a, Jos{\'e} and Apablaza, V.},
  title   = {Spatial dynamics and price determinants in the local gasoline retail market: evidence from Greater Santiago},
  journal = {Spatial Economic Analysis},
  volume  = {20},
  number  = {3},
  pages   = {534--557},
  year    = {2025},
  doi     = {10.1080/17421772.2025.2474514}
}
```
