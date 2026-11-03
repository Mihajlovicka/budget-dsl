= Прилог 3. Граматика језика CoinGlithc <dodatak-3>

#set text(size: 9pt)
#for grupa in read("../listinzi/coinglithc.tx").replace("\r\n", "\n").trim().split("\n\n") {
  block(
    breakable: false, above: 3pt, below: 3pt,
    raw(grupa, lang: "tx", block: true, syntaxes: "../textx.sublime-syntax",
      theme: "../textx-light.tmTheme"),
  )
}
