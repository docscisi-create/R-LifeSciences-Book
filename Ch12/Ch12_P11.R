# الفصل الثاني عشر: قياس التنوع الحيوي
# مؤشرات المسافة
# Ch12_P11

bray <- vegdist(dune, method = "bray")
jac  <- vegdist(dune, method = "jaccard", binary = TRUE)
round(as.matrix(bray)[1:5, 1:5], 2)
