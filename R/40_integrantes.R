# PÁGINA INTEGRANTES

integrantes <- tribble(
  ~nome,        ~curso,                    ~foto,
  "Shirley",    "Estudante de Estatística", "fotos/shirley.jpg",
  "Emanuelle", "Estudante de Estatística", "fotos/emmanuelly.jpg",
  "Emily",      "Estudante de Estatística", "fotos/emily.jpg",
  "Kelly",      "Estudante de Estatística", "fotos/kelly.jpg",
  "Eduardo",    "Estudante de Estatística", "fotos/eduardo.jpg"
)

cartao_integrante <- function(nome, curso, foto) {
  # as fotos ficam em css/fotos/ (ex.: css/fotos/shirley.jpg)
  tem_foto <- file.exists(file.path("css", foto))

  card(
    class = "cartao-integrante",
    if (tem_foto) {
      img(src = paste0("css/", foto), alt = paste("Foto de", nome), class = "foto-integrante")
    } else {
      div(class = "foto-integrante sem-foto", substr(nome, 1, 1))
    },
    h4(nome),
    p(class = "curso-integrante", curso)
  )
}

# ---- TELA ----
ui_integrantes <- function() {
  pagina("integrantes", "Integrantes", "Quem fez este projeto",
    layout_column_wrap(
      width = "200px",
      !!!pmap(integrantes, cartao_integrante)
    )
  )
}

# ---- SERVER ----
server_integrantes <- function(input, output, session) {
  # (não tem nada para calcular)
}
