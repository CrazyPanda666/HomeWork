#!/usr/bin/env nextflow
nextflow.enable.dsl=2

/* =========================================
   1. ПАРАМЕТРЫ
   ========================================= */
params.samplesheet = null
params.genome      = null
params.outdir      = './results'
params.min_mapq    = 20

/* =========================================
   2. ПРОЦЕССЫ
   ========================================= */

process FASTQC {
    publishDir "${params.outdir}/fastqc", mode: 'copy'
    
    input:
    tuple val(sample_id), path(reads)
    
    output:
    path '*.html', emit: html
    path '*.zip', emit: zip
    
    script:
    """
    fastqc ${reads}
    """
}

process MULTIQC {
    publishDir "${params.outdir}/multiqc", mode: 'copy'
    
    input:
    // MultiQC лучше всего работает с zip-архивами от FastQC
    path fastqc_zips
    
    output:
    path 'multiqc_report.html'
    
    script:
    """
    multiqc ${fastqc_zips}
    """
}

process BWA_INDEX {
    publishDir "${params.outdir}/bwa_index", mode: 'copy'
    
    input:
    path genome
    
    output:
    path 'bwa_idx'
    
    script:
    """
    mkdir bwa_idx
    bwa-mem2 index -p bwa_idx/genome ${genome}
    """
}

process ALIGNMENT {
    publishDir "${params.outdir}/bam", mode: 'copy'
    
    input:
    tuple val(sample_id), path(reads)
    path index
    
    output:
    tuple val(sample_id), path('*.bam')
    
    script:
    """
    bwa-mem2 mem -t 4 ${index}/genome ${reads} | samtools view -bS - > ${sample_id}.bam
    """
}

process FILTER_BAM {
    publishDir "${params.outdir}/filtered_bam", mode: 'copy'
    
    input:
    tuple val(sample_id), path(bam)
    
    output:
    tuple val(sample_id), path('*.bam'), path('*.bai')
    
    script:
    """
    samtools view -b -q ${params.min_mapq} ${bam} > ${sample_id}.filtered.bam
    samtools index ${sample_id}.filtered.bam
    """
}

/* =========================================
   3. WORKFLOW
   ========================================= */
workflow {
    if (!params.samplesheet || !params.genome) {
        error "Нужно обязательно указать --samplesheet и --genome!"
    }

    read_pairs_ch = Channel.fromPath(params.samplesheet)
        .splitCsv(header: true)
        .filter { row -> row.sample && row.fastq_1 && row.fastq_2 }
        .map { row -> tuple(row.sample, [file(row.fastq_1), file(row.fastq_2)]) }

    genome_ch = Channel.fromPath(params.genome)

    FASTQC(read_pairs_ch)
    BWA_INDEX(genome_ch)
    
    // Передаем в MultiQC именно ZIP-архивы, собранные в один список
    MULTIQC(FASTQC.out.zip.collect())
    
    ALIGNMENT(read_pairs_ch, BWA_INDEX.out)
    
    FILTER_BAM(ALIGNMENT.out)
}
