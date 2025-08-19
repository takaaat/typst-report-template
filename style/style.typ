#import "@preview/neoplot:0.0.3" as gp
#import "../src/lib.typ";

#let serif = ("New Computer Modern", "Harano Aji Mincho");
#let sans = ("New Computer Modern","Harano Aji Gothic");

#let bold(body) = {
  set text(weight: "extrabold", font: "New Computer Modern")
  show regex("[\p{scx:Han}\p{scx:Hira}\p{scx:Kana}]"): set text(font: "Harano Aji Gothic", weight: "medium")
  body
}

#let init(title: "タイトル", author: "名前を入力", organisation: "大学と所属", body) = {
  set page(
    paper: "a4",
    numbering: "1",
    margin: (left: 25mm, right: 25mm, top: 30mm, bottom: 30mm),
  )
  set text(
    font: serif,
    size: 9pt,
    lang: "ja"
  )

  set par(first-line-indent: 1em, leading: 0.8em)
  show heading: it => {
      it
      par(text(size: 0pt, ""))
  }

  set heading(numbering: "1.1    ")
  set math.equation(numbering: numbering.with("(1.1)"), supplement: "式")

  show heading: h => {
    set text(size: 9pt)
    v(15pt)
    bold(h)
  }

  set table(inset: (x: 0.8em, y: 0.5em), stroke: none)
  set table.hline(stroke: 0.5pt)
  set table.vline(stroke: 0.5pt)

  v(20pt)
  align(center, text(14pt)[
     #set text(font: sans, weight: "medium")
      #title
  ])
  v(10pt)

  align(center, bold[
      #organisation \
      #author \
      #datetime.today().display("[year]年[month]月[day]日 作成") \
  ])
  v(10pt)
  body
}
