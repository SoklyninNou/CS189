#set math.equation(numbering: "(1)")
#set math.vec(delim: "[", align: right)
#set math.mat(delim: "[", column-gap: 1em)
#set page(
  paper: "us-letter",
  header: [
    #smallcaps[_CS 189_]
    #h(1fr)
    #link(<toc>)[Back to TOC]
    #h(1fr)
    _Soklynin Nou_
    #line(length: 100%)
  ],
  numbering: "1",
)
#set par(
  justify: true,
)
#set text(
  font: "Libertinus Serif",
  size: 11pt,
)
#set heading(numbering: "1.")
#set list(indent: 1.2em)
#set enum(indent: 1.2em)

#let topic(title, lecture, date) = {
  align(center, text(17pt)[
    #rect(width: 80%, inset: 20pt)[
      *#title* \
      #set text(size: 12pt)
      Lecture #lecture \
      #date/26
]
])
}

#let dis(dis, date) = {
  align(center, text(12pt)[
      *Discussion #dis* \
      #date/26
])
}

#include "cover.typ"
#pagebreak()

#include "contents.typ"
#pagebreak()

#topic("Introduction", "1", "1/20")
#include "lectures/lecture-1.typ"
#linebreak()

#topic("Data Tools", "2", "1/22")
#include "lectures/lecture-2.typ"
#linebreak()

#topic("", "3", "1/27")
#include "lectures/lecture-3.typ"
#linebreak()

#topic("", "4", "1/29")
#include "lectures/lecture-4.typ"
#linebreak()

#topic("", "5", "2/03")
#include "lectures/lecture-5.typ"
#linebreak()

#topic("", "6", "2/05")
#include "lectures/lecture-6.typ"
#linebreak()

#topic("", "7", "2/10")
#include "lectures/lecture-7.typ"
#linebreak()

#topic("", "8", "2/12")
#include "lectures/lecture-8.typ"
#linebreak()

#topic("", "9", "2/17")
#include "lectures/lecture-9.typ"
#linebreak()

#topic("", "10", "2/19")
#include "lectures/lecture-10.typ"
#linebreak()

#topic("", "11", "2/24")
#include "lectures/lecture-11.typ"
#linebreak()

#topic("", "12", "2/26")
#include "lectures/lecture-12.typ"
#linebreak()

#topic("", "13", "03/03")
#include "lectures/lecture-13.typ"
#linebreak()

#topic("", "14", "03/05")
#include "lectures/lecture-14.typ"
#linebreak()

#topic("", "15", "03/10")
#include "lectures/lecture-15.typ"
#linebreak()

#topic("", "16", "03/12")
#include "lectures/lecture-16.typ"
#linebreak()

#topic("", "17", "03/17")
#include "lectures/lecture-17.typ"
#linebreak()

#topic("", "18", "03/19")
#include "lectures/lecture-18.typ"
#linebreak()

#topic("", "19", "03/24")
#include "lectures/lecture-19.typ"
#linebreak()

#topic("", "20", "03/26")
#include "lectures/lecture-20.typ"
#linebreak()

#topic("", "21", "03/31")
#include "lectures/lecture-21.typ"
#linebreak()

#topic("", "22", "04/02")
#include "lectures/lecture-22.typ"
#linebreak()

#topic("", "23", "04/07")
#include "lectures/lecture-23.typ"
#linebreak()

#topic("", "24", "04/12")
#include "lectures/lecture-24.typ"
#linebreak()

#topic("", "25", "04/17")
#include "lectures/lecture-25.typ"
#linebreak()

#topic("", "23", "04/19")
#include "lectures/lecture-23.typ"
#linebreak()

#topic("", "24", "04/24")
#include "lectures/lecture-24.typ"
#linebreak()

#topic("", "25", "04/26")
#include "lectures/lecture-25.typ"
#linebreak()

#topic("", "25", "05/01")
#include "lectures/lecture-25.typ"
#linebreak()




