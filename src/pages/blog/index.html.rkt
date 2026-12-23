#lang racket

(require xml)
(require racket/include)
(require "../../components.rkt")

(page "docs/blog/index.html" "ShaiyaJ::Blog" `(
    (h1 "Blog")
    (p "If you like my blog you can " (a ((href "/blog/feed.rss")) "subscribe via RSS") "!") 

    (table '(tr (th "Title") (th "Category") (th "Posted"))
        ,@(for/list ([f (in-directory "src/pages/blog/posts")]) 
            (let ( [meta (dynamic-require f 'meta)] )
                `(tr (td (a ((href ,(path->string (path-replace-extension (file-name-from-path f) "")))) ,(post-title meta))) (td ,(post-category meta)) (td ,(post-posted meta)) ))))

    (p "If you want more blogs to read, here are my " (a ((href "/recommended")) "recommendations") "!")
))
