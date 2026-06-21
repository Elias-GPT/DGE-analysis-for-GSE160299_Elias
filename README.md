# Proyecto 4: Análisis de expresión diferencial GSE160299

Este repositorio contiene un flujo de trabajo en **R/RStudio** para realizar un análisis de expresión diferencial con **DESeq2** usando la cohorte **GSE160299**. El contraste principal del script es:

**PD vs NC**  
- `PD`: muestras de Parkinson  
- `NC`: controles normales

El análisis descarga los datos desde GEO, organiza metadatos y matriz de conteos, ejecuta DESeq2, genera controles de calidad y produce la gráfica de volcán solicitada.

## Estructura del repositorio

```text
00_Ejecutar_Todo.R
01_Configuracion.R
02_Load_packages.R
03_Plot_helpers.R
04_Descarga_Inspeccion.R
05_Metadata_Parsing.R
06_Count_Matrix_Parsing.R
07_QC_Metadata_Libreria.R
08_DESeq2_Modelo.R
09_QC_GEO2R_PCA_UMAP.R
10_Expresion_Diferencial_Volcano.R
11_Heatmap_Perfiles.R
12_Exportar_Resultados.R
README.md
.gitignore
```

## Cómo correr el proyecto en RStudio

1. Descarga o clona este repositorio.
2. Abre RStudio.
3. Abre el archivo `00_Ejecutar_Todo.R`.
4. Presiona **Source** o **Run All**.
5. Espera a que termine. La primera ejecución puede tardar porque instala paquetes y descarga archivos de GEO.

## Paquetes principales usados

- `GEOquery`
- `DESeq2`
- `limma`
- `AnnotationDbi`
- `org.Hs.eg.db`
- `apeglm`
- `tidyverse`
- `ggrepel`
- `pheatmap`
- `uwot`
- `matrixStats`
- `scales`
- `janitor`
- `ggvenn`

## Salidas principales

Después de correr `00_Ejecutar_Todo.R`, se crea la carpeta:

```text
GSE160299_DESeq2_analysis/
```

Dentro de esa carpeta estarán:

```text
data_raw/   # datos descargados desde GEO
results/    # tablas de resultados, metadatos, conteos normalizados y sessionInfo
figures/    # gráficas generadas en PNG y PDF
```

## Gráfica de volcán solicitada

La gráfica de volcán se genera automáticamente al correr el análisis completo. Se guarda en:

```text
GSE160299_DESeq2_analysis/figures/15_geo2r_style_volcano.png
GSE160299_DESeq2_analysis/figures/15_geo2r_style_volcano.pdf
```

La versión `.png` es la más práctica para subir a la plataforma de la tarea.

## Archivos de resultados importantes

```text
GSE160299_DESeq2_analysis/results/GSE160299_DESeq2_PD_vs_NC_all_genes.csv
GSE160299_DESeq2_analysis/results/GSE160299_DESeq2_PD_vs_NC_significant_FDR0.05_absLFC1.csv
GSE160299_DESeq2_analysis/results/GSE160299_DEG_summary.csv
GSE160299_DESeq2_analysis/results/run_summary.csv
GSE160299_DESeq2_analysis/results/sessionInfo.txt
```

## Nota sobre `.gitignore`

El archivo `.gitignore` evita subir archivos temporales de R y datos crudos descargados desde GEO. Esto ayuda a mantener el repositorio limpio y ligero. Las figuras generadas no están ignoradas para que puedas subir la gráfica de volcán al repositorio si así lo deseas.
