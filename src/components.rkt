#lang racket
(provide (all-defined-out))

(require xml)

(define-struct post (title category posted description))

(define (component-navbar) '(nav (a ((href "/")) "Home") 
                                 (a ((href "/blog")) "Blog")
                                 (a ((href "/contact")) "Contact")
                                 (a ((href "https://github.com/ShaiyaJ")) "Github")))

(define (component-footer) '(footer (p "ShaiyaJ - Copyright 2026")))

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

(define (write-page page-path page-title page-content) 
    (write-to-file page-path (page-template page-title page-content)))
