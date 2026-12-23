#lang racket

(require xml)
(require "../../components.rkt")

(display-to-file (xexpr->string `(rss
        (channel
            (title "Shaiya J's Blog")
            (description "A place for me to share insights into my hobbies and projects (primarily programming/CS related).")
            (link "https://ShaiyaJ.github.io/blog")
            (copyright "2026 Shaiya J.")

            ,@(for/list ([f (in-directory "src/pages/blog/posts")]) 
                (let ( [meta (dynamic-require f 'meta)] )
                    `(item 
                        (title ,(post-title meta))
                        (description ,(post-description meta))
                        (link ,(string-append "https://ShaiyaJ.github.io/blog/" (post-filename meta)))
                        (pubDate ,(post-posted meta))
                    )
                ))
        )
)) "docs/blog/feed.rss")
