# Configuration de l'accès S3

bucket_name <- "justineguimard"
S3_INPUT_FILE_PATH <- "diffusion/projet/input/stu_qqq.rds"


#Import des données

df_raw <-  aws.s3::s3read_using(
  FUN = readRDS,
  object = S3_INPUT_FILE_PATH,
  bucket = bucket_name,
  opts = list("region" = "")
)
