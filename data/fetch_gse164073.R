# GSE164073 -- SARS-CoV-2 enfeksiyonu: kornea, limbus, sklera (insan donör dokusu)
#   GEO  : GSE164073   https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE164073
#   SRA  : SRP299835   https://www.ncbi.nlm.nih.gov/sra?term=SRP299835
#   BioProject: PRJNA688734
# 18 örnek = 3 doku x 2 grup (mock / SARS-CoV-2, MOI = 1.0) x 3 tekrar, 24 saat
#
# Çalıştırma (bir kez, internet gerekir):
#   Rscript data/fetch_gse164073.R
# Çıktı: data/gse164073.rds  (SummarizedExperiment: 39376 gen x 18 örnek)
#
# Count'lar GEO'ya yüklenen dosyalardan DEĞİL, NCBI'nin SRA run'larından
# tek tip pipeline ile hesapladığı quantifikasyonlardan gelir.

library(GEOquery)

stopifnot(hasRNASeqQuantifications("GSE164073"))

se <- getRNASeqData("GSE164073")

saveRDS(se, "data/gse164073.rds")
