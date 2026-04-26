# dockerfile-mode.el
A simple Dockerfile highlighting mode.

To load from a local copy:

```lisp
(use-package dockerfile-mode
  :load-path "~/path/to/dockerfile-mode.el/")
```

To load from GitHub:

```lisp
(use-package dockerfile-mode
  :vc (:url "https://github.com/marcus-lundgren/dockerfile-mode.el"
            :rev :newest))
```
