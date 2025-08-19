#import "./style/style.typ": *
#show: init.with(title: "実験名", author: "1234567 苗字 名前", organisation: "なんとか大学 なんとか学科")

#import "@preview/roremu:0.1.0": roremu
#show "、": "，"
#show "。": "．"

#import "src/lib.typ": *

= 目的

#roremu(100)

= 原理

文字$a$, $b$、@eq
$ m a = F $<eq>
$ integral_(a)^(b) f(x) dif x $

#v(5pt)
#figure(
  image("image.png", width: 40%),
  caption: "テスト画像"
)

= 方法
以下は表のサンプル。

#show figure.where(
  kind: table
): set figure.caption(position: top)

#v(5pt)
#figure(
  caption: "表のサンプル",
  table(
    columns: 3,
    table.hline(),
    table.header(
      [回数],
      [質量 $m$#unit("/g", per-mode: "symbol")],
      [密度 $rho$/#unit($units.kg m^(-3)$)],
    ),
    table.hline(),
    [1], [5.3], [8.7],
    [2], [9.4], [3.2],
    [3], [7.6], [5.8],
    table.hline(),
    [平均], [0.1], [2.3],
    table.hline(),
  )
)

単位は、#qty(1.23, "kelvin")みたいに書く。

= 結果

#figure(
  {
  gp.exec(
    // Set the width of the graph
    width: 70%,
    ```gnuplot
    reset
    set term svg size 500,400
    set term svg font "Times New Roman,15"
    set mono

    set nokey
    set xrange[-2.5*pi:2.5*pi]
    set yrange[-1.3:1.3]
    
    plot sin(x), cos(x)
    ```
  )
  place(
    bottom + center,
    dx: 0em,
    dy: -1.2em,
    text(font: serif, size: 9pt)[
      横軸ラベル $x$#unit("/mm", per-mode: "symbol")
    ],
  )
  place(
    left + horizon,
    dx: -3.0em,
    dy: 0em,
    rotate(-90deg)[
    #text(font: serif, size: 9pt)[
      縦軸ラベル $x$#unit("/mm", per-mode: "symbol")
    ]]

  )
  },
  caption: "Gnuplotのサンプル",
)

= 考察

参考文献 @harry と @electronic

#bibliography("hayagriva.yml")