# =============================================================================
# Proyecto 4 - GSE160299
# Ejecutar todo el análisis en orden
# =============================================================================

get_script_dir <- function() {
  args <- commandArgs(trailingOnly = FALSE)
  file_arg <- grep("^--file=", args, value = TRUE)
  if (length(file_arg) > 0) {
    return(dirname(normalizePath(sub("^--file=", "", file_arg[1]))))
  }
  if (requireNamespace("rstudioapi", quietly = TRUE)) {
    if (rstudioapi::isAvailable()) {
      path <- rstudioapi::getActiveDocumentContext()$path
      if (!is.null(path) && nzchar(path)) {
        return(dirname(normalizePath(path)))
      }
    }
  }
  return(getwd())
}

PROJECT_DIR <- get_script_dir()
setwd(PROJECT_DIR)
message("Directorio de trabajo: ", getwd())

scripts <- c(
  "01_Configuracion.R",
  "02_Load_packages.R",
  "03_Plot_helpers.R",
  "04_Descarga_Inspeccion.R",
  "05_Metadata_Parsing.R",
  "06_Count_Matrix_Parsing.R",
  "07_QC_Metadata_Libreria.R",
  "08_DESeq2_Modelo.R",
  "09_QC_GEO2R_PCA_UMAP.R",
  "10_Expresion_Diferencial_Volcano.R",
  "11_Heatmap_Perfiles.R",
  "12_Exportar_Resultados.R"
)

for (s in scripts) {
  message("\n==============================")
  message("Ejecutando: ", s)
  message("==============================")
  source(file.path(PROJECT_DIR, s), local = globalenv(), encoding = "UTF-8")
}

message("\nLISTO. Revisa la carpeta: ", file.path(PROJECT_DIR, "GSE160299_DESeq2_analysis"))
message("Gráfica de volcán PNG: ", file.path(PROJECT_DIR, "GSE160299_DESeq2_analysis", "figures", "15_geo2r_style_volcano.png"))
message("Gráfica de volcán PDF: ", file.path(PROJECT_DIR, "GSE160299_DESeq2_analysis", "figures", "15_geo2r_style_volcano.pdf"))
