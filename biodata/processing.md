# Data 

## Porcine Circovirus Data

`porcine_circovirus_1.fasta` is the refseq assembly downloaded from NCBI genome database on the 04-Mar-2026 (`GCF_000837765.1_ViralProj14053_genomic.fna`)


Short, paired-end reads were simulated from the reference genome using ART. 

```
art_illumina -ss HS25 -i porcine_circovirus_1.fasta --paired --len 50 --fcov 20 --mflen 100 --noALN --sdev 10 -o circovirus_fcov20.R
```

We also generated lower coverage readsets

```
art_illumina -ss HS25 -i porcine_circovirus_1.fasta --paired --len 50 --fcov 1 --mflen 100 --noALN --sdev 10 -o circovirus_fcov1.R
```

We aligned the reads to the reference genome with bowtie2

```
# Create index 
bowtie2-build porcine_circovirus_1.fasta porcine_circovirus_1.fasta

# Align reads and produce coordinate sorted bam
bowtie2 -x porcine_circovirus_1.fasta  -1 circovirus_fcov20.R1.fq -2 circovirus_fcov20.R2.fq | samtools sort -O BAM > porcine_circovirus_1.fcov20.bam
```

We then index the bam file and compute stats with mosdepth

```
# Index Bam files
samtools index porcine_circovirus_1.fcov20.bam

# Compute Coverage Stats
mosdepth --no-per-base porcine_circovirus_1.fcov20 porcine_circovirus_1.fcov20.bam
```
