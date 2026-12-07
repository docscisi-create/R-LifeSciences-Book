# الفصل الثاني عشر: قياس التنوع الحيوي
# بيانات المروج الهولندية
# Ch12_P01

library(vegan)
data(dune); data(dune.env)
dim(dune)
dune[1:5, 1:8]
table(dune.env$Management)
