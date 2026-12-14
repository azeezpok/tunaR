# tunaR

**Access, harmonise and analyse tuna fisheries data from all five tuna RFMOs.**

`tunaR` is an open-source R package framework for discovering, downloading
where permitted, importing, documenting, validating and harmonising tuna
fisheries and scientific datasets from:

- IOTC: Indian Ocean Tuna Commission
- ICCAT: International Commission for the Conservation of Atlantic Tunas
- WCPFC: Western and Central Pacific Fisheries Commission
- IATTC: Inter-American Tropical Tuna Commission
- CCSBT: Commission for the Conservation of Southern Bluefin Tuna

It also provides a planned integration point for FAO-FIRMS Global Tuna Atlas
(GTA) harmonised data products.

## Important development status

Version 0.4.0 is a comprehensive **development framework**, not a completed
mirror of all five RFMO databases. It includes source registries, public-page
link discovery, a guarded direct-file downloader, general tabular import,
provenance helpers, basic validation, scientific data-domain access wrappers,
and FAD classification/filtering utilities.

Dataset-specific download endpoints, registration workflows, file schemas,
FAD deployment/buoy access, and harmonisation mappings must be verified and
implemented per source. Some detailed data are confidential, restricted,
or available only after registration or formal application. The package does
not bypass authentication or access restrictions.

## Install

```r
install.packages("remotes")
remotes::install_github("your-org/tunaR")
```

## Discover the five RFMOs

```r
library(tunaR)

list_rfmos()
rfmo_sources()

iotc  <- discover_iotc()
iccat <- discover_iccat()
wcpfc <- discover_wcpfc()
iattc <- discover_iattc()
ccsbt <- discover_ccsbt()

# Discover the global harmonised tuna data landing page
gta <- discover_gta()
```

Discovery extracts links visible on official public pages. It does not certify
that each link is a data file, that automated downloading is permitted, or
that the data are redistributable.

## Data domains

The package architecture covers:

- Nominal and retained catch
- Catch and effort
- Catch-at-size and size-frequency
- Biological and morphometric observations
- Tagging and movement
- Fleet, vessel and capacity
- Stock assessment outputs and reference points
- FAD catch and effort
- FAD deployment, retrieval and loss
- FAD buoy trajectories and acoustic information
- FAD design and biodegradability
- FAD-associated bycatch and ecosystem information
- Spatial grids, areas and reference codes
- Management measures, closures and FAD limits
- Socio-economic, trade and traceability information

## FAD operation categories

`tunaR` uses a conservative canonical classification:

| Code | Meaning |
|---|---|
| `DFAD` | Drifting fish aggregating device |
| `AFAD` | Anchored fish aggregating device |
| `FSC` | Free-school fishing |
| `LOG` | Natural logs or floating objects |
| `OTH` | Other operation |
| `UNK` | Unknown, unspecified or ambiguous |

A generic source label such as `FAD` is not automatically classified as
drifting or anchored. Source-specific mappings must be checked against the
original RFMO data dictionary.

```r
fad_operation_levels()

classify_fad_operation(c(
  "Drifting FAD", "Anchored FAD", "Free-school", "FAD", NA
))

# Use a source-reviewed mapping for RFMO-specific codes:
source_mapping <- c("provider_code_A" = "DFAD",
                    "provider_code_B" = "AFAD")
classify_fad_operation(c("provider_code_A", "provider_code_B"),
                       mapping = source_mapping)
```

## Data acquisition pattern

```r
# Inspect official source pages
iotc_links <- discover_iotc()
iccat_links <- discover_iccat()
wcpfc_links <- discover_wcpfc()
iattc_links <- discover_iattc()
ccsbt_links <- discover_ccsbt()

# After checking that a direct resource is public and permitted:
# local_file <- download_rfmo(
#   url = "https://official-provider-domain/path/to/file.csv",
#   rfmo = "IOTC"
# )

# Import common tabular formats
# dat <- read_rfmo_data(local_file)

# Attach source provenance to a data object
# dat <- record_provenance(
#   dat, rfmo = "IOTC", dataset = "public catch-effort",
#   source_url = "https://iotc.org/data/datasets",
#   access_date = Sys.Date()
# )
```

## Harmonisation principles

1. Preserve original source files and original field names.
2. Add harmonised fields without overwriting source variables.
3. Keep RFMO-specific codes and source-to-global code mappings.
4. Record units, temporal/spatial resolution, data version and source URL.
5. Never treat catch and effort strata as directly comparable without
   checking units, reporting coverage, raising methods and sampling design.
6. Distinguish public, registration-controlled, application-only and
   confidential datasets.
7. Never redistribute data unless the source terms explicitly allow it.

## Planned releases

- 0.4.x: architecture, registries, discovery, import, FAD classification
- 0.5.x: verified catch and catch-effort connectors for five RFMOs
- 0.6.x: size-frequency, catch-at-size, fleet and biological datasets
- 0.7.x: FAD catch/effort, deployment, buoy and bycatch connectors
- 0.8.x: tagging, stock assessment, spatial and management datasets
- 0.9.x: harmonisation, quality assurance and comparative analysis
- 1.0.0: stable release after source validation, tests and documentation

## Citation and acknowledgement

Users must cite the original RFMO dataset and follow the source organisation's
acknowledgement requirements. A future tunaR citation will be provided after
a stable release and archival DOI are established.
