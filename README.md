# dookie-emacs
A color scheme inspired by Plan9's acme editor, but with a personal touch. Emacs port of [dookie.nvim](https://github.com/pebeto/dookie.nvim).

![screenshot](screenshot.png)

# Requirements
- Emacs 26.1 or higher

# Installation
This is the installation using [use-package](https://github.com/jwiegley/use-package), but you can use any package manager you like.
```elisp
(use-package dookie-theme
    :vc (:url "https://github.com/pebeto/dookie-emacs")
    :config
    (load-theme 'dookie t))
```

Or load it manually after placing `dookie-theme.el` on your `custom-theme-load-path`:
```elisp
(add-to-list 'custom-theme-load-path "~/path/to/dookie-emacs")
(load-theme 'dookie t)
```

# Contributing
If you find something missing or have a suggestion, feel free to open an issue or a pull request.
