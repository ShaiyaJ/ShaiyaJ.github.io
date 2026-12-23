#lang racket
(provide (all-defined-out))

(require xml)

; Helpers
(define (date weekday DD MMM YYYY HH MM SS timezone)
    (string-append weekday ", " DD " " MMM " " YYYY " " HH ":" MM ":" SS timezone))

; Components
(define (component-navbar) '(nav (a ((href "/")) "Home") 
                                 (a ((href "/blog")) "Blog")
                                 (a ((href "/contact")) "Contact")
                                 (a ((href "https://github.com/ShaiyaJ")) "Github")))

(define (component-footer) '(footer (p "ShaiyaJ - Copyright 2026")))

; Templates
(define-struct post (title filename category posted description))

(define (page-template page-title page-content) (xexpr->string
    `(html
        (head
            (title ,page-title)
            (link ((rel "icon") (href "https://avatars.githubusercontent.com/u/93013772") (type "image/png")))
            (link ((rel "stylesheet") (href "/global.css")))
            (link ((rel "alternate") (type "application/rss") (href "/blog/feed.rss"))))
;            (meta)) TODO
        (body
            ,(component-navbar)
            (main ,@page-content)
            ,(component-footer)))))


; Writers
(define (page page-path page-title page-content) 
    (display-to-file (page-template page-title page-content) page-path))


(define (post-page post content)
    (page (string-append "docs/blog/" (post-filename post)) (post-title post) content))
