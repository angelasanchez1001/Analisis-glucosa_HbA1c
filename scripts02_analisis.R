datos <- read.csv("datos/base_glucosa_hba1c.csv")

str(datos)
dim(datos)
colSums(is.na(datos))
sum(duplicated(datos))

summary(datos)
variables <- datos[, c("Edad", "Glucosa", "HbA1c", "IMC")]

estadisticas <- data.frame(
  Variable = names(variables),
  Media = sapply(variables, mean),
  Desviacion = sapply(variables, sd),
  Minimo = sapply(variables, min),
  Maximo = sapply(variables, max)
)

print(estadisticas)

table(datos$Sexo)
grafico <- ggplot(
  datos,
  aes(x = Glucosa, y = HbA1c)
) +
  geom_point(color = "steelblue", size = 2) +
  geom_smooth(method = "lm", se = TRUE, color = "red") +
  labs(
    title = "Relacion entre glucosa basal y HbA1c",
    x = "Glucosa basal (mg/dL)",
    y = "Hemoglobina glicosilada (%)"
  ) +
  theme_minimal()

print(grafico)

ggsave(
  "figuras/dispersion_glucosa_hba1c.png",
  grafico,
  width = 8,
  height = 5
)

correlacion <- cor.test(
  datos$Glucosa,
  datos$HbA1c,
  method = "pearson"
)

print(correlacion)


modelo <- lm(
  HbA1c ~ Glucosa,
  data = datos
)
summary(modelo)
confint(modelo)


par(mfrow = c(2, 2))
plot(modelo)
par(mfrow = c(1, 1))

shapiro.test(residuals(modelo))

plot(
  fitted(modelo),
  residuals(modelo),
  main = "Residuos frente a valores ajustados",
  xlab = "Valores ajustados",
  ylab = "Residuos"
)

abline(h = 0, col = "red")


capture.output(
  summary(modelo),
  file = "figuras/resumen_modelo.txt"
)

cat("Analisis estadistico finalizado")