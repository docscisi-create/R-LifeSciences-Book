# الفصل الرابع: استيراد البيانات وتنظيفها
# قراءة ملفات CSV
# Ch04_P01

fish_csv <- "site,species,length_cm,weight_g,date
Upstream,Barbus,23.5,180,2025-04-02
upstream ,Barbus,25.1,205,2025-04-02
Midstream,Cyprinus,31.0,410,2025-04-03
Midstream,Cyprinus,-99,395,2025-04-03
Downstream,Barbus,21.8,,2025-04-04
Downstream,Carassius,18.2,140,2025-04-04
Downstream,carassius,19.0,152,2025-04-04"
writeLines(fish_csv, "fish.csv")
 
fish <- read.csv("fish.csv")
str(fish)
