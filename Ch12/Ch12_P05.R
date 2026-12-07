# الفصل الثاني عشر: قياس التنوع الحيوي
# تكافؤ بيلو (Pielou's Evenness)
# Ch12_P05

J <- H / log(S)
 
alpha <- data.frame(Management = dune.env$Management,
                    S = S, H = round(H, 2), Simpson = round(D, 2),
                    InvSimpson = round(iD, 2), J = round(J, 2))
head(alpha, 8)
