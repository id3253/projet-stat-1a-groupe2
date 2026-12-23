# ==============================================================================
# 03_nettoyage.R
# Ce script transforme les données brutes en données exploitables.
# ==============================================================================

# Nettoyage des données
df <- df_raw |>
  filter(CNT == "FRA") |> 
  select(where(~ !all(is.na(.x))))
#Ce code ne fonctionne pas: R ne trouve pas la fonction select et je ne sais pas pourquoi...

# Exportation des données nettoyées vers S3
MY_BUCKET <- "justineguimard"
FILE_KEY_OUT_S3 <- "diffusion/projet/input/donnees_france_pisa.csv"

aws.s3::s3write_using(
  df,
  FUN = readr::write_csv2,
  object = FILE_KEY_OUT_S3,
  bucket = MY_BUCKET,
  opts = list("region" = "")
)
