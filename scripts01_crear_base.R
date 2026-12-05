set.seed(20261204)
n <- 120
ID <- sprintf("P%03d", 1:n)

Edad <- sample(20:75, n, replace = TRUE)
Sexo <- sample(
  c("Femenino", "Masculino"),
  n,
  replace = TRUE
)
IMC <- round(rnorm(n, mean = 27, sd = 4.5), 1)
IMC <- pmax(17, pmin(IMC, 42))
Glucosa <- round(
  pmax(65, pmin(rnorm(n, 110, 25), 220)),
  1
)
HbA1c <- round(
  2.5 + 0.035 * Glucosa + rnorm(n, 0, 0.55),
  1
)

datos <- data.frame(
  ID,
  Edad,
  Sexo,
  Glucosa,
  HbA1c,
  IMC
)

write.csv(
  datos,
  "datos/base_glucosa_hba1c.csv",
  row.names = FALSE
)

head(datos)
str(datos)
summary(datos)
nrow(datos)

cat("Base de datos creada correctamente")