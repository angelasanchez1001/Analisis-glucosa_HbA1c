dir.create("datos", showWarnings = FALSE)
dir.create("scripts", showWarnings = FALSE)
dir.create("informe", showWarnings = FALSE)
dir.create("figuras", showWarnings = FALSE)

paquetes <- c("rmarkdown", "knitr", "ggplot2")

instalados <- rownames(installed.packages())

for (p in paquetes) {
  if (!p %in% instalados) {
    install.packages(p)
  }
}

library(ggplot2)
library(knitr)

cat("Estructura del proyecto creada correctamente")