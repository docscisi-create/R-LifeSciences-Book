# الفصل الخامس: أساسيات البرمجة: الشروط والحلقات والدوال
# حلقة while
# Ch05_P06

pop <- 10; gen <- 0
while (pop < 900) {
  pop <- pop + 0.4 * pop * (1 - pop / 1000)
  gen <- gen + 1
}
gen
