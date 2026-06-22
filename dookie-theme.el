;;; dookie-theme.el --- A Plan9/acme-inspired light theme -*- lexical-binding: t; -*-

;; Author: Jose Esparza <joseesparzadc@gmail.com>
;; Maintainer: Jose Esparza <joseesparzadc@gmail.com>
;; URL: https://github.com/pebeto/dookie-emacs
;; Version: 1.0.0
;; Package-Requires: ((emacs "26.1"))
;; Keywords: faces, theme

;; This file is not part of GNU Emacs.

;; License: MIT (see LICENSE).

;;; Commentary:

;; dookie is a light color scheme inspired by Plan9's acme editor, ported
;; from dookie.nvim (https://github.com/pebeto/dookie.nvim).
;;
;; Acme has no syntax highlighting: text is black on a pale-yellow page and
;; structure is read from the code itself, not from color.  dookie keeps that
;; spirit.  Almost everything is the same foreground; meaning is carried by
;; weight and slant -- comments, strings and characters are bold, builtins are
;; italic -- rather than by a rainbow of hues.  Color is rationed out to the
;; few places that genuinely signal state: diagnostics, git, search and the
;; terminal palette.
;;
;; Usage:
;;
;;   (add-to-list 'custom-theme-load-path "/path/to/dookie-emacs")
;;   (load-theme 'dookie t)

;;; Code:

(deftheme dookie
  "A light color scheme inspired by Plan9's acme editor.")

(let ((class t)
      ;; Acme-canonical
      (foreground         "#000000")
      (almost-foreground  "#b7b19c")
      (background         "#ffffea")   ; palewhite (body bg)
      (dim-bg             "#ffffca")   ; paleyellow
      (darker-bg          "#eeee9e")   ; darkyellow (body selection)
      (statusline         "#aeeeee")   ; ~palebluegreen (tag selection)
      (statusline-inact   "#eaffff")   ; paleblue (tag bg)
      (border             "#8888cc")   ; acme column-divider blue

      ;; Personal-touch accents (diagnostics, git, state, terminal only)
      (cursor             "#000000")
      (err                "#b85c57")
      (warn               "#8f7634")
      (info               "#57864e")
      (hint               "#2a8dc5")

      ;; Extended (terminal/ansi mappings)
      (magenta            "#8a4f8a")
      (cyan               "#2a8d8d")
      (grey               "#555555"))

  (custom-theme-set-faces
   'dookie

   ;; ---------------------------------------------------------------------
   ;; Basic editor UI
   ;; ---------------------------------------------------------------------
   `(default                  ((,class (:foreground ,foreground :background ,background))))
   `(cursor                   ((,class (:background ,cursor))))
   `(fringe                   ((,class (:foreground ,almost-foreground :background ,dim-bg))))
   `(region                   ((,class (:background ,darker-bg :extend t))))
   `(secondary-selection      ((,class (:background ,dim-bg :extend t))))
   `(highlight                ((,class (:background ,darker-bg))))
   `(hl-line                  ((,class (:background ,dim-bg :extend t))))
   `(cursor-line              ((,class (:background ,dim-bg :extend t))))
   `(shadow                   ((,class (:foreground ,almost-foreground))))
   `(escape-glyph             ((,class (:foreground ,hint))))
   `(homoglyph                ((,class (:foreground ,hint))))
   `(nobreak-space            ((,class (:foreground ,almost-foreground :underline t))))
   `(nobreak-hyphen           ((,class (:foreground ,almost-foreground))))
   `(trailing-whitespace      ((,class (:background ,err))))
   `(tooltip                  ((,class (:foreground ,foreground :background ,dim-bg))))
   `(error                    ((,class (:foreground ,err :weight bold))))
   `(warning                  ((,class (:foreground ,warn :weight bold))))
   `(success                  ((,class (:foreground ,info :weight bold))))
   `(link                     ((,class (:foreground ,hint :underline t))))
   `(link-visited             ((,class (:foreground ,magenta :underline t))))
   `(button                   ((,class (:foreground ,hint :underline t))))
   `(fill-column-indicator    ((,class (:foreground ,darker-bg))))
   `(separator-line           ((,class (:foreground ,border))))
   `(vertical-border          ((,class (:foreground ,border :background ,background))))
   `(window-divider           ((,class (:foreground ,border))))
   `(window-divider-first-pixel ((,class (:foreground ,border))))
   `(window-divider-last-pixel  ((,class (:foreground ,border))))
   `(minibuffer-prompt        ((,class (:foreground ,foreground :weight bold))))

   ;; Line numbers
   `(line-number              ((,class (:foreground ,foreground :background ,dim-bg))))
   `(line-number-current-line ((,class (:foreground ,foreground :background ,dim-bg :weight bold))))
   `(line-number-major-tick   ((,class (:foreground ,foreground :background ,darker-bg))))
   `(line-number-minor-tick   ((,class (:foreground ,almost-foreground :background ,dim-bg))))
   ;; linum (legacy)
   `(linum                    ((,class (:foreground ,foreground :background ,dim-bg))))

   ;; ---------------------------------------------------------------------
   ;; Mode line / header line / tabs
   ;; ---------------------------------------------------------------------
   `(mode-line                ((,class (:foreground ,foreground :background ,statusline :weight bold
                                        :box (:line-width 1 :color ,border)))))
   `(mode-line-active         ((,class (:foreground ,foreground :background ,statusline :weight bold
                                        :box (:line-width 1 :color ,border)))))
   `(mode-line-inactive       ((,class (:foreground ,foreground :background ,statusline-inact
                                        :box (:line-width 1 :color ,border)))))
   `(mode-line-emphasis       ((,class (:weight bold))))
   `(mode-line-highlight      ((,class (:background ,darker-bg :box (:line-width 1 :color ,border)))))
   `(mode-line-buffer-id      ((,class (:weight bold))))
   `(header-line              ((,class (:foreground ,foreground :background ,dim-bg))))
   `(header-line-highlight    ((,class (:background ,darker-bg))))

   `(tab-bar                  ((,class (:foreground ,foreground :background ,dim-bg))))
   `(tab-bar-tab              ((,class (:foreground ,foreground :background ,background :weight bold
                                        :box (:line-width 1 :color ,border)))))
   `(tab-bar-tab-inactive     ((,class (:foreground ,foreground :background ,dim-bg))))
   `(tab-bar-tab-group-current ((,class (:foreground ,foreground :weight bold))))
   `(tab-bar-tab-group-inactive ((,class (:foreground ,almost-foreground))))
   `(tab-line                 ((,class (:foreground ,foreground :background ,dim-bg))))
   `(tab-line-tab             ((,class (:foreground ,foreground :background ,dim-bg))))
   `(tab-line-tab-current     ((,class (:foreground ,foreground :background ,background :weight bold))))
   `(tab-line-tab-inactive    ((,class (:foreground ,foreground :background ,dim-bg))))
   `(tab-line-highlight       ((,class (:background ,darker-bg))))

   ;; ---------------------------------------------------------------------
   ;; Search / matching parens
   ;; ---------------------------------------------------------------------
   `(match                    ((,class (:foreground ,foreground :background ,dim-bg :weight bold))))
   `(isearch                  ((,class (:foreground ,foreground :background ,darker-bg :weight bold))))
   `(isearch-fail             ((,class (:foreground ,err :background ,background :weight bold))))
   `(isearch-group-1          ((,class (:foreground ,foreground :background ,darker-bg :weight bold :underline t))))
   `(isearch-group-2          ((,class (:foreground ,foreground :background ,statusline :weight bold :underline t))))
   `(lazy-highlight           ((,class (:foreground ,foreground :background ,dim-bg :weight bold))))
   `(show-paren-match         ((,class (:foreground ,foreground :background ,darker-bg :underline t))))
   `(show-paren-match-expression ((,class (:background ,dim-bg))))
   `(show-paren-mismatch      ((,class (:foreground ,background :background ,err :weight bold))))

   ;; ---------------------------------------------------------------------
   ;; Font lock (syntax) -- monochrome: weight & slant, not color
   ;; ---------------------------------------------------------------------
   `(font-lock-comment-face            ((,class (:foreground ,foreground :weight bold))))
   `(font-lock-comment-delimiter-face  ((,class (:foreground ,foreground :weight bold))))
   `(font-lock-doc-face                ((,class (:foreground ,foreground :weight bold))))
   `(font-lock-doc-markup-face         ((,class (:foreground ,foreground :weight bold))))
   `(font-lock-string-face             ((,class (:foreground ,foreground :weight bold))))
   `(font-lock-escape-face             ((,class (:foreground ,foreground :weight bold))))
   `(font-lock-regexp-grouping-backslash ((,class (:foreground ,foreground :weight bold))))
   `(font-lock-regexp-grouping-construct ((,class (:foreground ,foreground :weight bold))))
   `(font-lock-regexp-face             ((,class (:foreground ,foreground :weight bold))))
   `(font-lock-keyword-face            ((,class (:foreground ,foreground))))
   `(font-lock-builtin-face            ((,class (:foreground ,foreground :slant italic))))
   `(font-lock-function-name-face      ((,class (:foreground ,foreground))))
   `(font-lock-function-call-face      ((,class (:foreground ,foreground))))
   `(font-lock-variable-name-face      ((,class (:foreground ,foreground))))
   `(font-lock-variable-use-face       ((,class (:foreground ,foreground))))
   `(font-lock-type-face               ((,class (:foreground ,foreground))))
   `(font-lock-constant-face           ((,class (:foreground ,foreground))))
   `(font-lock-number-face             ((,class (:foreground ,foreground))))
   `(font-lock-preprocessor-face       ((,class (:foreground ,foreground))))
   `(font-lock-negation-char-face      ((,class (:foreground ,foreground :weight bold))))
   `(font-lock-operator-face           ((,class (:foreground ,foreground))))
   `(font-lock-property-name-face      ((,class (:foreground ,foreground))))
   `(font-lock-property-use-face       ((,class (:foreground ,foreground))))
   `(font-lock-punctuation-face        ((,class (:foreground ,foreground))))
   `(font-lock-bracket-face            ((,class (:foreground ,foreground))))
   `(font-lock-delimiter-face          ((,class (:foreground ,foreground))))
   `(font-lock-misc-punctuation-face   ((,class (:foreground ,foreground))))
   `(font-lock-warning-face            ((,class (:foreground ,warn :weight bold))))

   ;; ---------------------------------------------------------------------
   ;; Completions (minibuffer / *Completions*)
   ;; ---------------------------------------------------------------------
   `(completions-common-part      ((,class (:foreground ,foreground :weight bold))))
   `(completions-first-difference ((,class (:foreground ,foreground :weight bold :underline t))))
   `(completions-annotations      ((,class (:foreground ,almost-foreground :slant italic))))
   `(completions-group-title      ((,class (:foreground ,foreground :weight bold))))
   `(completions-group-separator  ((,class (:foreground ,almost-foreground :strike-through t))))

   ;; ---------------------------------------------------------------------
   ;; Whitespace mode
   ;; ---------------------------------------------------------------------
   `(whitespace-space            ((,class (:foreground ,almost-foreground :background ,background))))
   `(whitespace-hspace           ((,class (:foreground ,almost-foreground :background ,background))))
   `(whitespace-tab              ((,class (:foreground ,almost-foreground :background ,background))))
   `(whitespace-newline          ((,class (:foreground ,almost-foreground))))
   `(whitespace-trailing         ((,class (:foreground ,background :background ,err))))
   `(whitespace-line             ((,class (:background ,darker-bg))))
   `(whitespace-space-before-tab ((,class (:foreground ,almost-foreground :background ,dim-bg))))
   `(whitespace-space-after-tab  ((,class (:foreground ,almost-foreground :background ,dim-bg))))
   `(whitespace-indentation      ((,class (:foreground ,almost-foreground :background ,dim-bg))))
   `(whitespace-big-indent       ((,class (:foreground ,err :background ,dim-bg))))
   `(whitespace-empty            ((,class (:background ,dim-bg))))

   ;; ---------------------------------------------------------------------
   ;; Diff / ediff / smerge
   ;; ---------------------------------------------------------------------
   `(diff-added            ((,class (:foreground ,info :background ,dim-bg :extend t))))
   `(diff-removed          ((,class (:foreground ,err :background ,dim-bg :extend t))))
   `(diff-changed          ((,class (:foreground ,warn :background ,dim-bg :extend t))))
   `(diff-changed-unspecified ((,class (:foreground ,warn :background ,dim-bg :extend t))))
   `(diff-indicator-added  ((,class (:foreground ,info :background ,dim-bg))))
   `(diff-indicator-removed ((,class (:foreground ,err :background ,dim-bg))))
   `(diff-indicator-changed ((,class (:foreground ,warn :background ,dim-bg))))
   `(diff-refine-added     ((,class (:foreground ,info :background ,darker-bg :weight bold))))
   `(diff-refine-removed   ((,class (:foreground ,err :background ,darker-bg :weight bold))))
   `(diff-refine-changed   ((,class (:foreground ,warn :background ,darker-bg :weight bold))))
   `(diff-header           ((,class (:foreground ,foreground :background ,dim-bg :extend t))))
   `(diff-file-header      ((,class (:foreground ,foreground :weight bold))))
   `(diff-hunk-header      ((,class (:foreground ,hint :background ,dim-bg :extend t))))
   `(diff-function         ((,class (:foreground ,almost-foreground))))
   `(diff-context          ((,class (:foreground ,foreground))))
   `(diff-nonexistent      ((,class (:foreground ,almost-foreground :strike-through t))))

   `(ediff-current-diff-A        ((,class (:background ,dim-bg :extend t))))
   `(ediff-current-diff-B        ((,class (:background ,dim-bg :extend t))))
   `(ediff-current-diff-C        ((,class (:background ,dim-bg :extend t))))
   `(ediff-current-diff-Ancestor ((,class (:background ,dim-bg :extend t))))
   `(ediff-fine-diff-A           ((,class (:background ,darker-bg :weight bold))))
   `(ediff-fine-diff-B           ((,class (:background ,darker-bg :weight bold))))
   `(ediff-fine-diff-C           ((,class (:background ,darker-bg :weight bold))))
   `(ediff-fine-diff-Ancestor    ((,class (:background ,darker-bg :weight bold))))
   `(ediff-even-diff-A           ((,class (:background ,statusline-inact :extend t))))
   `(ediff-even-diff-B           ((,class (:background ,statusline-inact :extend t))))
   `(ediff-even-diff-C           ((,class (:background ,statusline-inact :extend t))))
   `(ediff-odd-diff-A            ((,class (:background ,statusline-inact :extend t))))
   `(ediff-odd-diff-B            ((,class (:background ,statusline-inact :extend t))))
   `(ediff-odd-diff-C            ((,class (:background ,statusline-inact :extend t))))

   `(smerge-upper          ((,class (:background ,dim-bg :extend t))))
   `(smerge-lower          ((,class (:background ,dim-bg :extend t))))
   `(smerge-base           ((,class (:background ,statusline-inact :extend t))))
   `(smerge-markers        ((,class (:foreground ,foreground :background ,darker-bg :weight bold :extend t))))
   `(smerge-refined-added  ((,class (:foreground ,info :background ,darker-bg :weight bold))))
   `(smerge-refined-removed ((,class (:foreground ,err :background ,darker-bg :weight bold))))

   ;; ---------------------------------------------------------------------
   ;; Version-control gutters (git-gutter, diff-hl)
   ;; ---------------------------------------------------------------------
   `(git-gutter:added       ((,class (:foreground ,info :background ,dim-bg))))
   `(git-gutter:modified    ((,class (:foreground ,warn :background ,dim-bg))))
   `(git-gutter:deleted     ((,class (:foreground ,err :background ,dim-bg))))
   `(git-gutter:unchanged   ((,class (:background ,dim-bg))))
   `(git-gutter-fr:added    ((,class (:foreground ,info))))
   `(git-gutter-fr:modified ((,class (:foreground ,warn))))
   `(git-gutter-fr:deleted  ((,class (:foreground ,err))))
   `(diff-hl-insert         ((,class (:foreground ,info :background ,dim-bg))))
   `(diff-hl-change         ((,class (:foreground ,warn :background ,dim-bg))))
   `(diff-hl-delete         ((,class (:foreground ,err :background ,dim-bg))))

   ;; ---------------------------------------------------------------------
   ;; Magit
   ;; ---------------------------------------------------------------------
   `(magit-section-heading           ((,class (:foreground ,foreground :weight bold))))
   `(magit-section-heading-selection ((,class (:foreground ,foreground :background ,darker-bg :weight bold))))
   `(magit-section-highlight         ((,class (:background ,dim-bg :extend t))))
   `(magit-section-secondary-heading ((,class (:foreground ,almost-foreground :weight bold))))
   `(magit-diff-added                ((,class (:foreground ,info :background ,dim-bg :extend t))))
   `(magit-diff-added-highlight      ((,class (:foreground ,info :background ,darker-bg :extend t))))
   `(magit-diff-removed              ((,class (:foreground ,err :background ,dim-bg :extend t))))
   `(magit-diff-removed-highlight    ((,class (:foreground ,err :background ,darker-bg :extend t))))
   `(magit-diff-context              ((,class (:foreground ,foreground :extend t))))
   `(magit-diff-context-highlight    ((,class (:foreground ,foreground :background ,dim-bg :extend t))))
   `(magit-diff-hunk-heading         ((,class (:foreground ,foreground :background ,dim-bg :extend t))))
   `(magit-diff-hunk-heading-highlight ((,class (:foreground ,foreground :background ,darker-bg :weight bold :extend t))))
   `(magit-diff-hunk-heading-selection ((,class (:foreground ,foreground :background ,statusline :weight bold :extend t))))
   `(magit-diff-lines-heading        ((,class (:foreground ,background :background ,hint :weight bold :extend t))))
   `(magit-diff-file-heading         ((,class (:foreground ,foreground :weight bold))))
   `(magit-diff-file-heading-highlight ((,class (:foreground ,foreground :background ,dim-bg :weight bold))))
   `(magit-diffstat-added            ((,class (:foreground ,info))))
   `(magit-diffstat-removed          ((,class (:foreground ,err))))
   `(magit-branch-local              ((,class (:foreground ,hint :weight bold))))
   `(magit-branch-remote             ((,class (:foreground ,info :weight bold))))
   `(magit-branch-current            ((,class (:foreground ,hint :weight bold :box (:line-width 1 :color ,border)))))
   `(magit-head                      ((,class (:foreground ,hint :weight bold))))
   `(magit-tag                       ((,class (:foreground ,warn :weight bold))))
   `(magit-hash                      ((,class (:foreground ,almost-foreground))))
   `(magit-dimmed                    ((,class (:foreground ,almost-foreground))))
   `(magit-log-author                ((,class (:foreground ,almost-foreground))))
   `(magit-log-date                  ((,class (:foreground ,almost-foreground))))
   `(magit-log-graph                 ((,class (:foreground ,almost-foreground))))
   `(magit-process-ng                ((,class (:foreground ,err :weight bold))))
   `(magit-process-ok                ((,class (:foreground ,info :weight bold))))
   `(magit-signature-good            ((,class (:foreground ,info))))
   `(magit-signature-bad             ((,class (:foreground ,err :weight bold))))
   `(magit-signature-untrusted       ((,class (:foreground ,warn))))
   `(magit-bisect-good               ((,class (:foreground ,info))))
   `(magit-bisect-bad                ((,class (:foreground ,err))))
   `(magit-bisect-skip               ((,class (:foreground ,warn))))
   `(magit-cherry-equivalent         ((,class (:foreground ,magenta))))
   `(magit-cherry-unmatched          ((,class (:foreground ,cyan))))
   `(magit-reflog-commit             ((,class (:foreground ,info))))
   `(magit-reflog-amend              ((,class (:foreground ,magenta))))
   `(magit-reflog-merge              ((,class (:foreground ,info))))
   `(magit-reflog-checkout           ((,class (:foreground ,hint))))
   `(magit-reflog-reset              ((,class (:foreground ,err))))
   `(magit-reflog-rebase             ((,class (:foreground ,magenta))))
   `(magit-reflog-cherry-pick        ((,class (:foreground ,info))))
   `(magit-reflog-remote             ((,class (:foreground ,cyan))))
   `(magit-reflog-other              ((,class (:foreground ,cyan))))

   `(git-commit-summary              ((,class (:foreground ,foreground :weight bold))))
   `(git-commit-overlong-summary     ((,class (:foreground ,err :weight bold))))
   `(git-commit-nonempty-second-line ((,class (:foreground ,err))))
   `(git-commit-comment-heading      ((,class (:foreground ,foreground :weight bold))))
   `(git-commit-comment-branch-local ((,class (:foreground ,hint))))
   `(git-commit-comment-branch-remote ((,class (:foreground ,info))))
   `(git-commit-comment-file         ((,class (:foreground ,foreground))))

   ;; ---------------------------------------------------------------------
   ;; Flycheck / Flymake / compilation (diagnostics)
   ;; ---------------------------------------------------------------------
   `(flycheck-error          ((,class (:underline (:style wave :color ,err)))))
   `(flycheck-warning        ((,class (:underline (:style wave :color ,warn)))))
   `(flycheck-info           ((,class (:underline (:style wave :color ,info)))))
   `(flycheck-fringe-error   ((,class (:foreground ,err :background ,dim-bg))))
   `(flycheck-fringe-warning ((,class (:foreground ,warn :background ,dim-bg))))
   `(flycheck-fringe-info    ((,class (:foreground ,info :background ,dim-bg))))
   `(flycheck-error-list-error   ((,class (:foreground ,err))))
   `(flycheck-error-list-warning ((,class (:foreground ,warn))))
   `(flycheck-error-list-info    ((,class (:foreground ,info))))

   `(flymake-error      ((,class (:underline (:style wave :color ,err)))))
   `(flymake-warning    ((,class (:underline (:style wave :color ,warn)))))
   `(flymake-note       ((,class (:underline (:style wave :color ,info)))))
   `(flymake-error-echo    ((,class (:foreground ,err))))
   `(flymake-warning-echo  ((,class (:foreground ,warn))))
   `(flymake-note-echo     ((,class (:foreground ,info))))

   `(compilation-error       ((,class (:foreground ,err :weight bold))))
   `(compilation-warning     ((,class (:foreground ,warn :weight bold))))
   `(compilation-info        ((,class (:foreground ,info))))
   `(compilation-line-number ((,class (:foreground ,almost-foreground))))
   `(compilation-column-number ((,class (:foreground ,almost-foreground))))
   `(compilation-mode-line-exit ((,class (:foreground ,info :weight bold))))
   `(compilation-mode-line-fail ((,class (:foreground ,err :weight bold))))
   `(compilation-mode-line-run  ((,class (:foreground ,warn :weight bold))))

   ;; Flyspell (mirrors vim SpellBad/SpellRare)
   `(flyspell-incorrect ((,class (:underline (:style wave :color ,err)))))
   `(flyspell-duplicate ((,class (:underline (:style wave :color ,warn)))))

   ;; ---------------------------------------------------------------------
   ;; company
   ;; ---------------------------------------------------------------------
   `(company-tooltip                  ((,class (:foreground ,foreground :background ,dim-bg))))
   `(company-tooltip-selection        ((,class (:foreground ,foreground :background ,darker-bg :weight bold))))
   `(company-tooltip-common           ((,class (:foreground ,foreground :weight bold))))
   `(company-tooltip-common-selection ((,class (:foreground ,foreground :weight bold))))
   `(company-tooltip-annotation       ((,class (:foreground ,almost-foreground))))
   `(company-tooltip-annotation-selection ((,class (:foreground ,almost-foreground))))
   `(company-tooltip-search           ((,class (:foreground ,foreground :weight bold :underline t))))
   `(company-tooltip-search-selection ((,class (:background ,darker-bg))))
   `(company-tooltip-deprecated       ((,class (:foreground ,almost-foreground :strike-through t))))
   `(company-tooltip-scrollbar-track  ((,class (:background ,dim-bg))))
   `(company-tooltip-scrollbar-thumb  ((,class (:background ,foreground))))
   `(company-scrollbar-bg             ((,class (:background ,dim-bg))))
   `(company-scrollbar-fg             ((,class (:background ,foreground))))
   `(company-preview                  ((,class (:foreground ,almost-foreground))))
   `(company-preview-common           ((,class (:foreground ,almost-foreground :weight bold))))
   `(company-preview-search           ((,class (:foreground ,foreground :weight bold :underline t))))

   ;; ---------------------------------------------------------------------
   ;; corfu (mirrors blink.cmp)
   ;; ---------------------------------------------------------------------
   `(corfu-default     ((,class (:foreground ,foreground :background ,dim-bg))))
   `(corfu-current     ((,class (:foreground ,foreground :background ,darker-bg :weight bold))))
   `(corfu-bar         ((,class (:background ,foreground))))
   `(corfu-border      ((,class (:background ,border))))
   `(corfu-annotations ((,class (:foreground ,almost-foreground))))
   `(corfu-deprecated  ((,class (:foreground ,almost-foreground :strike-through t))))

   ;; ---------------------------------------------------------------------
   ;; vertico / consult / orderless / marginalia (mirrors telescope)
   ;; ---------------------------------------------------------------------
   `(vertico-current        ((,class (:foreground ,foreground :background ,darker-bg :weight bold :extend t))))
   `(vertico-group-title    ((,class (:foreground ,almost-foreground :slant italic))))
   `(vertico-group-separator ((,class (:foreground ,almost-foreground :strike-through t))))
   `(vertico-multiline      ((,class (:foreground ,almost-foreground))))

   `(orderless-match-face-0 ((,class (:foreground ,foreground :weight bold :underline t))))
   `(orderless-match-face-1 ((,class (:foreground ,foreground :weight bold :underline t))))
   `(orderless-match-face-2 ((,class (:foreground ,foreground :weight bold :underline t))))
   `(orderless-match-face-3 ((,class (:foreground ,foreground :weight bold :underline t))))

   `(consult-file           ((,class (:foreground ,foreground))))
   `(consult-line-number    ((,class (:foreground ,almost-foreground))))
   `(consult-line-number-prefix ((,class (:foreground ,almost-foreground))))
   `(consult-bookmark       ((,class (:foreground ,hint))))
   `(consult-async-running  ((,class (:foreground ,warn))))
   `(consult-async-finished ((,class (:foreground ,info))))
   `(consult-preview-line   ((,class (:background ,dim-bg :extend t))))
   `(consult-preview-cursor ((,class (:background ,darker-bg))))

   `(marginalia-documentation ((,class (:foreground ,almost-foreground :slant italic))))
   `(marginalia-key         ((,class (:foreground ,hint))))
   `(marginalia-type        ((,class (:foreground ,almost-foreground))))
   `(marginalia-mode        ((,class (:foreground ,almost-foreground))))
   `(marginalia-file-name   ((,class (:foreground ,almost-foreground))))
   `(marginalia-file-priv-dir  ((,class (:foreground ,foreground :weight bold))))
   `(marginalia-file-priv-read ((,class (:foreground ,info))))
   `(marginalia-file-priv-write ((,class (:foreground ,warn))))
   `(marginalia-file-priv-exec ((,class (:foreground ,err))))
   `(marginalia-size        ((,class (:foreground ,almost-foreground))))
   `(marginalia-date        ((,class (:foreground ,almost-foreground))))
   `(marginalia-number      ((,class (:foreground ,almost-foreground))))
   `(marginalia-char        ((,class (:foreground ,almost-foreground))))
   `(marginalia-version     ((,class (:foreground ,almost-foreground))))
   `(marginalia-value       ((,class (:foreground ,foreground))))
   `(marginalia-function    ((,class (:foreground ,almost-foreground))))
   `(marginalia-symbol      ((,class (:foreground ,almost-foreground))))

   ;; ---------------------------------------------------------------------
   ;; ivy / swiper / counsel
   ;; ---------------------------------------------------------------------
   `(ivy-current-match           ((,class (:foreground ,foreground :background ,darker-bg :weight bold :extend t))))
   `(ivy-minibuffer-match-face-1 ((,class (:foreground ,foreground :weight bold))))
   `(ivy-minibuffer-match-face-2 ((,class (:foreground ,foreground :weight bold :underline t))))
   `(ivy-minibuffer-match-face-3 ((,class (:foreground ,foreground :weight bold :underline t))))
   `(ivy-minibuffer-match-face-4 ((,class (:foreground ,foreground :weight bold :underline t))))
   `(ivy-confirm-face            ((,class (:foreground ,info))))
   `(ivy-match-required-face     ((,class (:foreground ,err))))
   `(ivy-virtual                 ((,class (:foreground ,almost-foreground))))
   `(ivy-remote                  ((,class (:foreground ,info))))
   `(ivy-highlight-face          ((,class (:foreground ,foreground :weight bold))))
   `(ivy-grep-info               ((,class (:foreground ,hint))))
   `(ivy-grep-line-number        ((,class (:foreground ,almost-foreground))))
   `(swiper-match-face-1         ((,class (:foreground ,foreground :background ,dim-bg :weight bold))))
   `(swiper-match-face-2         ((,class (:foreground ,foreground :background ,darker-bg :weight bold))))
   `(swiper-match-face-3         ((,class (:foreground ,foreground :background ,darker-bg :weight bold :underline t))))
   `(swiper-match-face-4         ((,class (:foreground ,foreground :background ,statusline :weight bold))))
   `(swiper-line-face            ((,class (:background ,dim-bg :extend t))))
   `(swiper-background-match-face-1 ((,class (:background ,dim-bg))))
   `(swiper-background-match-face-2 ((,class (:background ,darker-bg))))

   ;; ---------------------------------------------------------------------
   ;; which-key
   ;; ---------------------------------------------------------------------
   `(which-key-key-face                   ((,class (:foreground ,foreground :weight bold))))
   `(which-key-group-description-face     ((,class (:foreground ,foreground :slant italic))))
   `(which-key-command-description-face   ((,class (:foreground ,foreground))))
   `(which-key-separator-face             ((,class (:foreground ,almost-foreground))))
   `(which-key-note-face                  ((,class (:foreground ,almost-foreground))))
   `(which-key-local-map-description-face ((,class (:foreground ,foreground))))
   `(which-key-highlighted-command-face   ((,class (:foreground ,foreground :weight bold :underline t))))

   ;; ---------------------------------------------------------------------
   ;; treemacs / dired (mirrors nvim-tree, neo-tree)
   ;; ---------------------------------------------------------------------
   `(treemacs-root-face            ((,class (:foreground ,foreground :weight bold))))
   `(treemacs-directory-face       ((,class (:foreground ,foreground :weight bold))))
   `(treemacs-directory-collapsed-face ((,class (:foreground ,foreground :weight bold))))
   `(treemacs-file-face            ((,class (:foreground ,foreground))))
   `(treemacs-fringe-indicator-face ((,class (:foreground ,border))))
   `(treemacs-on-success-pulse-face ((,class (:foreground ,background :background ,info))))
   `(treemacs-on-failure-pulse-face ((,class (:foreground ,background :background ,err))))
   `(treemacs-tags-face            ((,class (:foreground ,foreground))))
   `(treemacs-git-added-face       ((,class (:foreground ,info))))
   `(treemacs-git-modified-face    ((,class (:foreground ,warn))))
   `(treemacs-git-renamed-face     ((,class (:foreground ,warn :slant italic))))
   `(treemacs-git-conflict-face    ((,class (:foreground ,err :weight bold))))
   `(treemacs-git-untracked-face   ((,class (:foreground ,info :slant italic))))
   `(treemacs-git-ignored-face     ((,class (:foreground ,almost-foreground))))
   `(treemacs-git-unmodified-face  ((,class (:foreground ,foreground))))

   `(dired-directory     ((,class (:foreground ,foreground :weight bold))))
   `(dired-header        ((,class (:foreground ,foreground :weight bold))))
   `(dired-symlink       ((,class (:foreground ,hint :slant italic))))
   `(dired-broken-symlink ((,class (:foreground ,background :background ,err :weight bold))))
   `(dired-mark          ((,class (:foreground ,warn :weight bold))))
   `(dired-marked        ((,class (:foreground ,foreground :background ,darker-bg :weight bold))))
   `(dired-flagged       ((,class (:foreground ,err :weight bold))))
   `(dired-warning       ((,class (:foreground ,warn :weight bold))))
   `(dired-perm-write    ((,class (:foreground ,warn))))
   `(dired-set-id        ((,class (:foreground ,err))))
   `(dired-special       ((,class (:foreground ,foreground :slant italic))))
   `(dired-ignored       ((,class (:foreground ,almost-foreground))))
   `(diredfl-dir-name        ((,class (:foreground ,foreground :weight bold))))
   `(diredfl-file-name       ((,class (:foreground ,foreground))))
   `(diredfl-dir-heading     ((,class (:foreground ,foreground :weight bold))))
   `(diredfl-symlink         ((,class (:foreground ,hint :slant italic))))
   `(diredfl-no-priv         ((,class (:foreground ,almost-foreground))))
   `(diredfl-read-priv       ((,class (:foreground ,info))))
   `(diredfl-write-priv      ((,class (:foreground ,warn))))
   `(diredfl-exec-priv       ((,class (:foreground ,err))))
   `(diredfl-date-time       ((,class (:foreground ,almost-foreground))))
   `(diredfl-number          ((,class (:foreground ,almost-foreground))))
   `(diredfl-flag-mark       ((,class (:foreground ,warn :weight bold))))
   `(diredfl-flag-mark-line  ((,class (:background ,darker-bg))))
   `(diredfl-deletion        ((,class (:foreground ,err :weight bold))))
   `(diredfl-deletion-file-name ((,class (:foreground ,err))))

   ;; ---------------------------------------------------------------------
   ;; Org mode
   ;; ---------------------------------------------------------------------
   `(org-level-1            ((,class (:foreground ,foreground :weight bold))))
   `(org-level-2            ((,class (:foreground ,foreground :weight bold))))
   `(org-level-3            ((,class (:foreground ,foreground :weight bold))))
   `(org-level-4            ((,class (:foreground ,foreground :weight bold))))
   `(org-level-5            ((,class (:foreground ,foreground :weight bold))))
   `(org-level-6            ((,class (:foreground ,foreground :weight bold))))
   `(org-level-7            ((,class (:foreground ,foreground :weight bold))))
   `(org-level-8            ((,class (:foreground ,foreground :weight bold))))
   `(org-document-title     ((,class (:foreground ,foreground :weight bold))))
   `(org-document-info      ((,class (:foreground ,almost-foreground))))
   `(org-document-info-keyword ((,class (:foreground ,almost-foreground))))
   `(org-headline-done      ((,class (:foreground ,almost-foreground))))
   `(org-headline-todo      ((,class (:foreground ,foreground))))
   `(org-block              ((,class (:foreground ,foreground :background ,dim-bg :extend t))))
   `(org-block-begin-line   ((,class (:foreground ,almost-foreground :background ,dim-bg :extend t))))
   `(org-block-end-line     ((,class (:foreground ,almost-foreground :background ,dim-bg :extend t))))
   `(org-code               ((,class (:foreground ,foreground :background ,dim-bg))))
   `(org-verbatim           ((,class (:foreground ,foreground :background ,dim-bg))))
   `(org-quote              ((,class (:foreground ,almost-foreground :slant italic :extend t))))
   `(org-verse              ((,class (:foreground ,almost-foreground :slant italic :extend t))))
   `(org-link               ((,class (:foreground ,hint :underline t))))
   `(org-footnote           ((,class (:foreground ,hint :underline t))))
   `(org-date               ((,class (:foreground ,hint :underline t))))
   `(org-todo               ((,class (:foreground ,background :background ,hint :weight bold))))
   `(org-done               ((,class (:foreground ,background :background ,info :weight bold))))
   `(org-checkbox           ((,class (:foreground ,foreground :weight bold))))
   `(org-checkbox-statistics-todo ((,class (:foreground ,hint :weight bold))))
   `(org-checkbox-statistics-done ((,class (:foreground ,info :weight bold))))
   `(org-table              ((,class (:foreground ,foreground))))
   `(org-table-header       ((,class (:foreground ,foreground :background ,dim-bg :weight bold))))
   `(org-formula            ((,class (:foreground ,warn))))
   `(org-special-keyword    ((,class (:foreground ,almost-foreground))))
   `(org-drawer             ((,class (:foreground ,almost-foreground))))
   `(org-property-value     ((,class (:foreground ,foreground))))
   `(org-meta-line          ((,class (:foreground ,almost-foreground :slant italic))))
   `(org-tag                ((,class (:foreground ,almost-foreground :weight bold))))
   `(org-priority           ((,class (:foreground ,warn :weight bold))))
   `(org-ellipsis           ((,class (:foreground ,almost-foreground :underline nil))))
   `(org-hide               ((,class (:foreground ,background))))
   `(org-indent             ((,class (:foreground ,background :background ,background))))
   `(org-warning            ((,class (:foreground ,err :weight bold))))
   `(org-scheduled          ((,class (:foreground ,foreground))))
   `(org-scheduled-today    ((,class (:foreground ,foreground :weight bold))))
   `(org-scheduled-previously ((,class (:foreground ,err))))
   `(org-upcoming-deadline  ((,class (:foreground ,warn))))
   `(org-imminent-deadline  ((,class (:foreground ,err :weight bold))))
   `(org-agenda-date        ((,class (:foreground ,foreground :weight bold))))
   `(org-agenda-date-today  ((,class (:foreground ,foreground :background ,dim-bg :weight bold))))
   `(org-agenda-date-weekend ((,class (:foreground ,almost-foreground :weight bold))))
   `(org-agenda-structure   ((,class (:foreground ,foreground :weight bold))))
   `(org-agenda-done        ((,class (:foreground ,almost-foreground))))
   `(org-time-grid          ((,class (:foreground ,almost-foreground))))
   `(org-column             ((,class (:background ,dim-bg))))
   `(org-column-title       ((,class (:foreground ,foreground :background ,dim-bg :weight bold))))

   ;; ---------------------------------------------------------------------
   ;; markdown-mode
   ;; ---------------------------------------------------------------------
   `(markdown-header-face            ((,class (:foreground ,foreground :weight bold))))
   `(markdown-header-face-1          ((,class (:foreground ,foreground :weight bold))))
   `(markdown-header-face-2          ((,class (:foreground ,foreground :weight bold))))
   `(markdown-header-face-3          ((,class (:foreground ,foreground :weight bold))))
   `(markdown-header-face-4          ((,class (:foreground ,foreground :weight bold))))
   `(markdown-header-face-5          ((,class (:foreground ,foreground :weight bold))))
   `(markdown-header-face-6          ((,class (:foreground ,foreground :weight bold))))
   `(markdown-header-delimiter-face  ((,class (:foreground ,almost-foreground :weight bold))))
   `(markdown-header-rule-face       ((,class (:foreground ,almost-foreground))))
   `(markdown-bold-face              ((,class (:foreground ,foreground :weight bold))))
   `(markdown-italic-face            ((,class (:foreground ,foreground :slant italic))))
   `(markdown-strike-through-face    ((,class (:foreground ,foreground :strike-through t))))
   `(markdown-code-face              ((,class (:foreground ,foreground :background ,dim-bg :extend t))))
   `(markdown-inline-code-face       ((,class (:foreground ,foreground :background ,dim-bg))))
   `(markdown-pre-face               ((,class (:foreground ,foreground :background ,dim-bg :extend t))))
   `(markdown-language-keyword-face  ((,class (:foreground ,almost-foreground))))
   `(markdown-link-face              ((,class (:foreground ,hint :underline t))))
   `(markdown-url-face               ((,class (:foreground ,hint :underline t))))
   `(markdown-link-title-face        ((,class (:foreground ,foreground))))
   `(markdown-reference-face         ((,class (:foreground ,almost-foreground))))
   `(markdown-footnote-marker-face   ((,class (:foreground ,hint))))
   `(markdown-blockquote-face        ((,class (:foreground ,almost-foreground :slant italic))))
   `(markdown-list-face              ((,class (:foreground ,foreground :weight bold))))
   `(markdown-markup-face            ((,class (:foreground ,almost-foreground))))
   `(markdown-metadata-key-face      ((,class (:foreground ,almost-foreground))))
   `(markdown-metadata-value-face    ((,class (:foreground ,foreground))))
   `(markdown-table-face             ((,class (:foreground ,foreground))))
   `(markdown-hr-face                ((,class (:foreground ,almost-foreground))))
   `(markdown-html-tag-name-face     ((,class (:foreground ,foreground :weight bold))))
   `(markdown-html-attr-name-face    ((,class (:foreground ,foreground :slant italic))))

   ;; ---------------------------------------------------------------------
   ;; rainbow-delimiters / highlight-indent-guides (kept monochrome)
   ;; ---------------------------------------------------------------------
   `(rainbow-delimiters-depth-1-face  ((,class (:foreground ,foreground))))
   `(rainbow-delimiters-depth-2-face  ((,class (:foreground ,foreground))))
   `(rainbow-delimiters-depth-3-face  ((,class (:foreground ,foreground))))
   `(rainbow-delimiters-depth-4-face  ((,class (:foreground ,foreground))))
   `(rainbow-delimiters-depth-5-face  ((,class (:foreground ,foreground))))
   `(rainbow-delimiters-depth-6-face  ((,class (:foreground ,foreground))))
   `(rainbow-delimiters-depth-7-face  ((,class (:foreground ,foreground))))
   `(rainbow-delimiters-depth-8-face  ((,class (:foreground ,foreground))))
   `(rainbow-delimiters-depth-9-face  ((,class (:foreground ,foreground))))
   `(rainbow-delimiters-unmatched-face  ((,class (:foreground ,err :weight bold))))
   `(rainbow-delimiters-mismatched-face ((,class (:foreground ,err :weight bold))))

   `(highlight-indent-guides-character-face       ((,class (:foreground ,almost-foreground))))
   `(highlight-indent-guides-top-character-face   ((,class (:foreground ,foreground))))
   `(highlight-indent-guides-stack-character-face ((,class (:foreground ,almost-foreground))))
   `(highlight-indent-guides-odd-face   ((,class (:background ,dim-bg))))
   `(highlight-indent-guides-even-face  ((,class (:background ,background))))
   `(highlight-indent-guides-top-odd-face  ((,class (:background ,darker-bg))))
   `(highlight-indent-guides-top-even-face ((,class (:background ,dim-bg))))

   ;; ---------------------------------------------------------------------
   ;; LSP / eglot
   ;; ---------------------------------------------------------------------
   `(lsp-face-highlight-textual ((,class (:background ,darker-bg))))
   `(lsp-face-highlight-read    ((,class (:background ,darker-bg))))
   `(lsp-face-highlight-write   ((,class (:background ,darker-bg :weight bold))))
   `(lsp-lens-face              ((,class (:foreground ,almost-foreground :slant italic))))
   `(lsp-lens-mouse-face        ((,class (:foreground ,hint :underline t))))
   `(lsp-headerline-breadcrumb-path-face          ((,class (:foreground ,almost-foreground))))
   `(lsp-headerline-breadcrumb-symbols-face       ((,class (:foreground ,foreground))))
   `(lsp-headerline-breadcrumb-separator-face     ((,class (:foreground ,almost-foreground))))
   `(lsp-ui-doc-background      ((,class (:background ,dim-bg))))
   `(lsp-ui-peek-highlight      ((,class (:background ,darker-bg :weight bold))))
   `(lsp-ui-peek-selection      ((,class (:background ,darker-bg :weight bold))))
   `(lsp-ui-sideline-code-action ((,class (:foreground ,warn))))
   `(eglot-highlight-symbol-face ((,class (:background ,darker-bg :weight bold))))
   `(eglot-inlay-hint-face       ((,class (:foreground ,almost-foreground :background ,dim-bg :slant italic))))
   `(eglot-mode-line             ((,class (:foreground ,foreground :weight bold))))

   ;; ---------------------------------------------------------------------
   ;; ansi-color / term (mirrors :terminal palette)
   ;; ---------------------------------------------------------------------
   `(ansi-color-black          ((,class (:foreground ,foreground :background ,foreground))))
   `(ansi-color-red            ((,class (:foreground ,err :background ,err))))
   `(ansi-color-green          ((,class (:foreground ,info :background ,info))))
   `(ansi-color-yellow         ((,class (:foreground ,warn :background ,warn))))
   `(ansi-color-blue           ((,class (:foreground ,hint :background ,hint))))
   `(ansi-color-magenta        ((,class (:foreground ,magenta :background ,magenta))))
   `(ansi-color-cyan           ((,class (:foreground ,cyan :background ,cyan))))
   `(ansi-color-white          ((,class (:foreground ,almost-foreground :background ,almost-foreground))))
   `(ansi-color-bright-black   ((,class (:foreground ,grey :background ,grey))))
   `(ansi-color-bright-red     ((,class (:foreground ,err :background ,err))))
   `(ansi-color-bright-green   ((,class (:foreground ,info :background ,info))))
   `(ansi-color-bright-yellow  ((,class (:foreground ,warn :background ,warn))))
   `(ansi-color-bright-blue    ((,class (:foreground ,hint :background ,hint))))
   `(ansi-color-bright-magenta ((,class (:foreground ,magenta :background ,magenta))))
   `(ansi-color-bright-cyan    ((,class (:foreground ,cyan :background ,cyan))))
   `(ansi-color-bright-white   ((,class (:foreground ,background :background ,background))))

   `(term-color-black    ((,class (:foreground ,foreground :background ,foreground))))
   `(term-color-red      ((,class (:foreground ,err :background ,err))))
   `(term-color-green    ((,class (:foreground ,info :background ,info))))
   `(term-color-yellow   ((,class (:foreground ,warn :background ,warn))))
   `(term-color-blue     ((,class (:foreground ,hint :background ,hint))))
   `(term-color-magenta  ((,class (:foreground ,magenta :background ,magenta))))
   `(term-color-cyan     ((,class (:foreground ,cyan :background ,cyan))))
   `(term-color-white    ((,class (:foreground ,almost-foreground :background ,almost-foreground))))
   `(term-color-bright-black   ((,class (:foreground ,grey :background ,grey))))
   `(term-color-bright-white   ((,class (:foreground ,background :background ,background))))
   `(term                ((,class (:foreground ,foreground :background ,background))))

   ;; ---------------------------------------------------------------------
   ;; eshell
   ;; ---------------------------------------------------------------------
   `(eshell-prompt        ((,class (:foreground ,foreground :weight bold))))
   `(eshell-ls-directory  ((,class (:foreground ,foreground :weight bold))))
   `(eshell-ls-symlink    ((,class (:foreground ,hint :slant italic))))
   `(eshell-ls-executable ((,class (:foreground ,info :weight bold))))
   `(eshell-ls-archive    ((,class (:foreground ,magenta))))
   `(eshell-ls-backup     ((,class (:foreground ,almost-foreground))))
   `(eshell-ls-clutter    ((,class (:foreground ,almost-foreground))))
   `(eshell-ls-missing    ((,class (:foreground ,err :weight bold))))
   `(eshell-ls-product    ((,class (:foreground ,foreground))))
   `(eshell-ls-readonly   ((,class (:foreground ,almost-foreground))))
   `(eshell-ls-special    ((,class (:foreground ,foreground :slant italic))))
   `(eshell-ls-unreadable ((,class (:foreground ,almost-foreground))))

   ;; ---------------------------------------------------------------------
   ;; Misc built-ins: Info, help, widgets, customize, calendar
   ;; ---------------------------------------------------------------------
   `(Info-quoted          ((,class (:foreground ,foreground :weight bold))))
   `(info-menu-star       ((,class (:foreground ,err))))
   `(info-title-1         ((,class (:foreground ,foreground :weight bold))))
   `(info-title-2         ((,class (:foreground ,foreground :weight bold))))
   `(info-title-3         ((,class (:foreground ,foreground :weight bold))))
   `(info-title-4         ((,class (:foreground ,foreground :weight bold))))
   `(help-key-binding     ((,class (:foreground ,foreground :background ,dim-bg
                                     :box (:line-width 1 :color ,border)))))
   `(help-argument-name   ((,class (:foreground ,foreground :slant italic))))

   `(widget-field            ((,class (:background ,dim-bg :box (:line-width 1 :color ,border) :extend t))))
   `(widget-single-line-field ((,class (:background ,dim-bg))))
   `(widget-button           ((,class (:foreground ,hint :weight bold))))
   `(widget-button-pressed   ((,class (:foreground ,err :weight bold))))
   `(widget-documentation    ((,class (:foreground ,almost-foreground))))
   `(widget-inactive         ((,class (:foreground ,almost-foreground))))

   `(custom-state            ((,class (:foreground ,info))))
   `(custom-changed          ((,class (:foreground ,hint))))
   `(custom-modified         ((,class (:foreground ,hint))))
   `(custom-set              ((,class (:foreground ,info))))
   `(custom-invalid          ((,class (:foreground ,err :weight bold))))
   `(custom-rogue            ((,class (:foreground ,err))))
   `(custom-button           ((,class (:foreground ,foreground :background ,dim-bg :box (:line-width 1 :color ,border)))))
   `(custom-button-mouse     ((,class (:foreground ,foreground :background ,darker-bg :box (:line-width 1 :color ,border)))))
   `(custom-button-pressed   ((,class (:foreground ,foreground :background ,darker-bg :box (:line-width 1 :color ,border)))))
   `(custom-group-tag        ((,class (:foreground ,foreground :weight bold))))
   `(custom-group-tag-1      ((,class (:foreground ,foreground :weight bold))))
   `(custom-variable-tag     ((,class (:foreground ,foreground :weight bold))))
   `(custom-variable-obsolete ((,class (:foreground ,almost-foreground))))
   `(custom-comment          ((,class (:foreground ,almost-foreground :slant italic))))
   `(custom-comment-tag      ((,class (:foreground ,almost-foreground))))
   `(custom-visibility       ((,class (:foreground ,hint :underline t))))

   `(calendar-today          ((,class (:foreground ,foreground :background ,dim-bg :weight bold))))
   `(holiday                 ((,class (:foreground ,err))))
   `(diary                   ((,class (:foreground ,hint))))

   ;; message / gnus / notmuch (mail) -- light touch
   `(message-header-name     ((,class (:foreground ,almost-foreground :weight bold))))
   `(message-header-to       ((,class (:foreground ,foreground :weight bold))))
   `(message-header-cc       ((,class (:foreground ,foreground))))
   `(message-header-subject  ((,class (:foreground ,foreground :weight bold))))
   `(message-header-other    ((,class (:foreground ,almost-foreground))))
   `(message-header-newsgroups ((,class (:foreground ,hint :weight bold))))
   `(message-cited-text      ((,class (:foreground ,almost-foreground :slant italic))))
   `(message-separator       ((,class (:foreground ,almost-foreground))))
   `(message-mml             ((,class (:foreground ,info))))

   ;; ---------------------------------------------------------------------
   ;; hl-todo / pulse / vundo / misc niceties
   ;; ---------------------------------------------------------------------
   `(hl-todo                 ((,class (:foreground ,hint :weight bold))))
   `(pulse-highlight-start-face ((,class (:background ,darker-bg))))
   `(pulse-highlight-face    ((,class (:background ,darker-bg))))
   `(bookmark-face           ((,class (:foreground ,hint :background ,dim-bg))))
   `(next-error              ((,class (:background ,darker-bg :extend t))))
   `(query-replace           ((,class (:foreground ,foreground :background ,darker-bg :weight bold))))
   )

  ;; Older code paths that read these vectors/variables.
  (custom-theme-set-variables
   'dookie
   `(ansi-color-names-vector
     [,foreground ,err ,info ,warn ,hint ,magenta ,cyan ,almost-foreground])))

;;;###autoload
(when (and (boundp 'custom-theme-load-path) load-file-name)
  (add-to-list 'custom-theme-load-path
               (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'dookie)

(provide 'dookie-theme)

;;; dookie-theme.el ends here
