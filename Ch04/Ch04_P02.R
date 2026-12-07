# الفصل الرابع: استيراد البيانات وتنظيفها
# قراءة ملفات Excel
# Ch04_P02

library(readxl)
excel_sheets("field_data.xlsx")                 # أسماء الأوراق
soil <- read_excel("field_data.xlsx", sheet = "soil", na = c("", "NA", "-"))
