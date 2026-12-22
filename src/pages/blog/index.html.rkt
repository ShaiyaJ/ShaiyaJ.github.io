#lang racket

(require xml)
(require racket/include)
(require "../../components.rkt")

(define (capture f)
        
        meta)

(page-template "ShaiyaJ::Blog" 
            `(  (h1 "Blog")
                (p "If you like my blog you can " (a ((href "/blog/feed.rss")) "subscribe via RSS") "!") 

                (table '(tr (th "Title") (th "Category") (th "Posted"))
                    ,@(for/list ([f (in-directory "src/pages/blog/posts")]) 
                        (let ( [meta (capture f)] )
                             `(tr (td (a ((href ,(path->string (apply build-path (cdddr (explode-path (path-replace-extension f ""))))))) ,(post-title meta))) (td ,(post-category meta)) (td ,(post-posted meta)) ))))
                (p "If you want more blogs to read, here are my " (a ((href "/recommended")) "recommendations") "!")))
