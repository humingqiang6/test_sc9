# Скрипт R для построения диаграммы рассеяния

# Генерируем случайные данные
set.seed(42)
x <- rnorm(100)
y <- rnorm(100)

# Создаём диаграмму рассеяния
png(filename = paste0(sample(letters, 8), ".png"), width = 800, height = 600)
plot(x, y, 
     main = "Диаграмма рассеяния",
     xlab = "X значения",
     ylab = "Y значения",
     pch = 19,
     col = "blue")
dev.off()

cat("Диаграмма сохранена в случайный файл\n")
