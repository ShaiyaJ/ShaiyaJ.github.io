#lang racket

(require "../../../components.rkt")

(define meta (make-post 
    "A new start! (again)"
    "rewrite.html"
    "Meta"
    (date "Tue" "22" "Dec" "2026" "23" "32" "29" "+0100")
    "A new^3 rewrite of the blog, in racket!"))
(provide meta)

(post-page meta `(
    (h1 ,(post-title meta))
    (p "A certain friend (you know who you are) is a huge advocate of the lisp family of programming languages. I had only personally dabbled slightly in Haskell and found the process... infuriating. But, they insisted that I try and use lisp.")
    (p "Months went by and a dabbled here and there in Gambit and Common Lisp, until eventually I stumbled across Racket! Thanks to the built-in XML library and the customisable nature of Racket I found it completely ruined two of my projects. But in the good kind of way, the way where the new things is so useful that you no longer need the old thing.")
    (p "Firstly, it made another project of mine called exdoc obsolete. The whole point around exdoc was to write plain text documents, but have a special syntax for invoking the shell. Then, from there, I would build a set of utilities that would make taking notes easy. I originally got this idea way back when I used mermaid diagrams for the first time and thought \"this would be way more useful if I could just invoke it from the shell\". Racket, however, is much better at doing this because instead of the shell aspect being tacked ontop of plain text, Racket allows me to marry code and data in a way that makes the experience much more seamless.")
    (p "Secondly, and more obviously, I took some time to rewrite this website in Racket. I feel a little embarrassed because I made a whole post on how frontend frameworks were resource-intensive bloated nightmares and how XSLT was a much better tool for people building static content. I still believe that, I just changed my tool from XSLT to Racket. But, I can't help but feel a little hypocritical because I'm bringing in a much heavier tool to do the same job.")
    (p "As always, you can look at the source code. As I'm new to lisp I'm sure I'll be doing some things that are unconventional, and I'm happy to hear criticism on the code or to hear improvements.")
    (p "I'm not sure if I'll migrate the old posts over. When I look back on them they come across as a bit... ranty? Not that this post isn't that, mind you.")
    (p "In future, maybe I'll branch off to Common Lisp again. Or I'll make my own lisp...")
))
