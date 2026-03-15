#set page(
  paper: "us-letter",
  header: [
    #smallcaps[_CS 189_]
    #h(1fr)
    _Soklynin Nou_
    #line(length: 100%)
  ],
  numbering: "1",
)

#set par(
  first-line-indent: 0.65em,
)

#set heading(numbering: "1 ")

#align(center)[
  #text(size:1.5em)[*Homework 2*]\
*Due: March 13th at 11: 59pm*
]

#line(length: 100%)
*Deliverables.* Submit a single PDF of your write-up to Gradescope HW2 Write-Up.

*Start each problem on a new page.*
#line(length: 100%)

#text(size:1.5em)[*Honor Code*]\

_Write and sign the following statement:_\
#pad(
  x:3em,
)[
“I certify that all solutions in this document are entirely my own and that I have not looked at anyone else’s solution. I have given credit to all external sources I consulted.”)
]

I certify that all solutions in this document are entirely my own and that I have not looked at anyone else’s solution. I have given credit to all external sources I consulted.
#pagebreak()

= Paper Questions
\
*Overview*\

Large Language Models (LLMs) are capable of doing amazing things! But how do we evaluate their performance? Unlike standard classification tasks, evaluation of LLM outputs involves nuance, style, and human judgment. This homework will help you explore a recent approach to evaluation: *Chatbot Arena*.

You are encouraged to skim related works, but focus on the problems, current solutions, con- tributions, methods, and limitations.

This assignment is not about memorizing details, but about developing the ability to _read research papers methodically_. Most research papers follow a common structure: they first motivate a *problem*, then describe *current solutions* and their limitations, followed by the *proposed solution and key insights*, the *methods* used, and finally a discussion of *limitations*. This homework is designed to help you practice and internalize this process of critical reading as you answer the questions. We have also provided pointers to relevant section that you might want to pay more attention to for each question.