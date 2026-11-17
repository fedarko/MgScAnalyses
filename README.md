# MgScAnalyses

Analysis code for the MetagenomeScope paper.

Some information about the stuff in this repository:

## Datasets (`data/`)

This directory contains some of the example assembly graphs used in the paper.
(All of these graphs are GFA files, because all of the visualization tools
against which we benchmark support GFA files.)

Of the 5 GFA files used in the paper:

- Three of these GFA files are provided in this repository, since
  they are relatively small files.

- Two of these GFA files are not provided in this repository, since they
  are really big files. You can download them from
  [the hifiasm-meta paper's Zenodo dataset](https://zenodo.org/records/6330282)
  as `ATCCmock.hifiasm-meta.p_ctg.gfa.gz` and `chicken.metaflye.fa.gz`.


### 1. `BFO17_3alldata_filt_with_canucorr_001_best_spades_graph.gfa`

SPAdes / Unicycler assembly of _Bacteroides fragilis_ strain BFO17.

- **Citation:** [Sydenham et al. 2019](https://pmc.ncbi.nlm.nih.gov/articles/PMC6927303/)

- **Downloaded from:** [Zenodo dataset here](https://zenodo.org/records/2661704); the exact
  graph used is in the `BFO17_assembly_stages.zip` archive, at
  `3alldata_filt_with_canucorr/BFO17_3alldata_filt_with_canucorr_001_best_spades_graph.gfa`

- **Note:** This GFA file includes `LB:z` and `CL:z` tags that GfaViz does not recognize,
  which causes it to crash.

  So, the benchmarking code in this repository includes some code that produces an alternate
  version of this graph with these tags removed (stored in the `data/` directory as `BFO17-cleaned.gfa`).


### 2. `HG002.assembly.homopolymer-compressed.add_telo.noseq.gfa`

Verkko assembly of the human genome, sample HG002.

- **Citation:** [Liao/Asri/Ebler et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10172123/)

- **Downloaded from:** [S3 bucket here](https://s3-us-west-2.amazonaws.com/human-pangenomics/index.html?prefix=submissions/6807247E-4F71-45D8-AECE-9E5813BA1D9F--verkko-v2.2.1-release2_asms/HG002/verkko-thic/analysis/)


### 3. `ATCCmock.hifiasm-meta.p_ctg.gfa`

hifiasm-meta assembly of an ATCC mock community (MSA-1003).

- **Citation:** [Feng et al. 2022](https://pmc.ncbi.nlm.nih.gov/articles/PMC9343089/) (assembly) and
  [Hon et al. 2020](https://pmc.ncbi.nlm.nih.gov/articles/PMC7673114/) (data)

- **You can download this from:** [hifiasm-meta's Zenodo dataset here](https://zenodo.org/records/6330282) (make sure to `gunzip` it after downloading)


### 4. `chicken.metaflye.gfa`

metaFlye assembly of a chicken gut metagenome.

- **Citation:** [Feng et al. 2022](https://pmc.ncbi.nlm.nih.gov/articles/PMC9343089/) (assembly) and
  [Zhang/Jiang/Yang et al. 2022](https://pmc.ncbi.nlm.nih.gov/articles/PMC9673493/) (superset of the data used in this assembly)

- **You can download this from:** [hifiasm-meta's Zenodo dataset here](https://zenodo.org/records/6330282) (make sure to `gunzip` it after downloading)


### 5. `sharon.gfa`

metaSPAdes coassembly of infant gut metagenome samples.

- **Citation:** [Mallawaarachchi & Lin 2022](https://doi.org/10.1089/cmb.2022.0262) (assembly) and [Sharon et al. 2013](https://pmc.ncbi.nlm.nih.gov/articles/PMC3530670/) (data)

- **Downloaded from:** [figshare here](https://figshare.com/projects/MetaCoAG/121014); the exact
  graph used is in the `Sharon (Co-assembly) dataset and binning results` dataset, as
  `assembly_graph_with_scaffolds.gfa`.

- **Corresponding sequence data:** also included in `data/` as `sharon.fa`. This is just the same
  sequence data that was in the GFA file.

## Figures (`figures/`)

Contains exported screenshots and scripts used to create figures in the paper.
