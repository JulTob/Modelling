# Ejecutar desde GLM/C3 con Rscript R/analisis.R.
leer_datos <- function() {
  base <- paste0("https://raw.githubusercontent.com/asunmayoral/GLM/",
                 "1c004b9462a380044803dd110df760d3adf40780/caso2/datos_equipos_auto/equipo_07/")
  leer <- function(nombre) read.csv(paste0(base, nombre, ".csv"))
  cartera <- leer("cartera")
  panel <- leer("panel")
  partes <- leer("siniestros")
  clave <- c("id_poliza", "anio")
  stopifnot(!anyDuplicated(cartera$id_poliza), !anyDuplicated(panel[clave]),
            !anyDuplicated(partes[c("id_poliza", "k")]), all(partes$coste_k > 0),
            all(panel$expo_anual > 0))
  ficha <- cartera[c("id_poliza", "tipo_vehiculo", "zona_circulacion", "uso", "km_anuales")]
  anual <- merge(panel, ficha, by = "id_poliza")
  detalle <- merge(partes, anual, by = clave)
  totales <- aggregate(coste_k ~ id_poliza + anio, partes, sum)
  anual <- merge(anual, totales, by = clave, all.x = TRUE)
  anual$coste <- ifelse(is.na(anual$coste_k), 0, anual$coste_k)
  anual$coste_k <- NULL
  stopifnot(nrow(anual) == nrow(panel), nrow(detalle) == nrow(partes),
            sum(anual$n_partes_anual) == nrow(partes),
            isTRUE(all.equal(sum(anual$coste), sum(partes$coste_k))))
  list(cartera = cartera, anual = anual, partes = detalle)
}

evaluar_severidad <- function(datos, semilla = 20252026) {
  set.seed(semilla)
  ids <- datos$cartera$id_poliza
  ids_ajuste <- sample(ids, floor(0.75 * length(ids)))
  ajuste <- subset(datos$partes, id_poliza %in% ids_ajuste)
  reserva <- subset(datos$partes, !id_poliza %in% ids_ajuste)
  modelo <- glm(coste_k ~ tipo_vehiculo + zona_circulacion + uso +
                  I(edad_t / 10) + I(antig_veh_t / 10) + I(km_anuales / 10000),
                family = Gamma(link = "log"), data = ajuste)
  reserva$estimado <- predict(modelo, reserva, type = "response")
  stopifnot(modelo$converged, all(is.finite(reserva$estimado)))
  list(modelo = modelo, reserva = reserva,
       mae = mean(abs(reserva$coste_k - reserva$estimado)))
}

if (sys.nframe() == 0L) {
  datos <- leer_datos()
  resultado <- evaluar_severidad(datos)
  print(c(polizas = nrow(datos$cartera), anualidades = nrow(datos$anual),
          partes = nrow(datos$partes), partes_reserva = nrow(resultado$reserva),
          MAE_euros = resultado$mae))
}
