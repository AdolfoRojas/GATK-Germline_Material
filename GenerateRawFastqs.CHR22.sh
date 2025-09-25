# Inside adolforojas/lib:General  DockerImage
# bwa mem -v 1 -M -t ${task.cpus} ${x} ${reads[0]} ${reads[1]} | samtools view --threads ${task.cpus} -bS > ${sample_id}_aligned.bam ## SRR34148691_aligned.bam generation
samtools sort -o SRR34148691.sorted.bam SRR34148691_aligned.bam --threads 70
samtools index SRR34148691.sorted.bam
samtools view SRR34148691.sorted.bam chr22 | awk '{print $1}' | sort | uniq > SRR34148691.CHR22_read_ids.txt
micromamba activate LIB
micromamba install bioconda::seqtk -y
seqtk subseq RawData/SRR34148691_1.fastq.gz SRR34148691.CHR22_read_ids.txt | gzip > SRR34148691.CHR22_R1.fastq.gz
seqtk subseq RawData/SRR34148691_2.fastq.gz SRR34148691.CHR22_read_ids.txt | gzip > SRR34148691.CHR22_R2.fastq.gz

samtools faidx /home/Adolfo/PipelinesDatabase/VariantCalling/HomoSapiens/genome.fasta chr22 > GRCh38.CHR22.fa