;;; appearance.el --- UI layout and settings -*- lexical-binding: t; -*-

;;; Commentary:
;; Setup UI layout and appearance.

;;; Code:

;; 📦 EF-THEMES
;; Nice-looking themes from Protesilaos Stavrou.
(use-package modus-themes
  :straight t

  :config
  ;; Assume that all themes are safe.
  (setopt custom-safe-themes t)

  ;; Render spacing-sensitive elements, such as Org tables and code blocks,
  ;; in a monospaced font.
  (setopt modus-themes-mixed-fonts t))

;; 📦 AUTO-DARK
;; Switch between light and dark themes following the OS appearance.
(use-package auto-dark
  :straight t

  :config
  (setopt auto-dark-themes '((modus-vivendi) (modus-operandi)))

  ;; Terminal Emacs on macOS has no native AppleScript bridge and gets no
  ;; appearance change notifications: shell out to osascript and poll.
  (when (and (eq system-type 'darwin)
             (not (display-graphic-p)))
    (setopt auto-dark-allow-osascript t)
    (auto-dark-start-timer))

  (auto-dark-mode))

;; 📦 DISPLAY-LINE-NUMBERS-MODE
;; Show line numbers.
(use-package display-line-numbers
  :hook
  ((prog-mode
    text-mode) . display-line-numbers-mode))

;; 📦 FILL-COLUMN
;; Show recommended line end border.
(use-package display-fill-column-indicator
  :config
  (setopt fill-column 80)

  :hook
  ((prog-mode
    text-mode) . display-fill-column-indicator-mode))

;; 📦 PAREN
;; Control paired brackets.
(use-package paren
  :config
  ;; Highlight paired brackets.
  (show-paren-mode t))

;; 📦 WINDOW
(use-package window
  :custom
  ;; Divide windows by pixels not by symbols.
  (window-resize-pixelwise t))

;; 📦 TRAILING-NEWLINE-INDICATOR
;; Show an indicator for the trailing newline in the end of the file.
(use-package trailing-newline-indicator
  :straight t

  :config
  (setopt trailing-newline-indicator-show-line-number nil)

  (add-to-list 'mode-line-collapse-minor-modes 'trailing-newline-indicator-mode)

  :hook
  (after-init . global-trailing-newline-indicator-mode))

;; 📦 PIXEL-SCROLL
;; Smooth scrolling.
(use-package pixel-scroll
  :config
  (pixel-scroll-mode t)
  (pixel-scroll-precision-mode)

  ;; scroll-margin > 0 conflicts with pixel-scroll and cause back jumps during
  ;; scrolling. Very inconvenient.
  (setopt scroll-margin 0)
  (setopt mouse-wheel-progressive-speed nil
          pixel-scroll-precision-interpolate-page t
          pixel-scroll-precision-large-scroll-height 1))

;; 📦 HL-LINE
;; Highlight line with cursor.
(use-package hl-line
  :hook
  (after-init . global-hl-line-mode))

;; 📦 WHITESPACE
;; Show spaces, tabs, line endings etc.
(use-package whitespace
  :custom
  (whitespace-style
   '(face spaces empty tabs newline trailing space-mark tab-mark newline-mark))

  (whitespace-display-mappings
   '(
     ;; space -> ·
     (space-mark ?\  [183])
     ;; new line -> $
     (newline-mark ?\n [36 ?\n])
     ;; carriage return (Windows) -> ¶
     (newline-mark ?\r [182])
     ;; tabs -> »
     (tab-mark ?\t [187 ?\t])))

  ;; Don't highlight long lines, there is not much we can do with them.
  (whitespace-line-column nil))

;; 📦 HL-TODO
;; Highlight keywords like TODO, FIXME, etc.
(use-package hl-todo
  :straight t

  :config
  (setopt hl-todo-highlight-punctuation ":")

  (defun my/hl-todo-set-keyword-faces (&rest _)
    "Set colors of highlighted keywords from the current Modus theme palette."
    (modus-themes-with-colors
     (setopt hl-todo-keyword-faces
             `(("TODO"       . ,yellow-warmer)
               ("XXX"        . ,yellow-warmer)
               ("CRUTCH"     . ,yellow-warmer)
               ("FIXME"      . ,red-warmer)
               ("NB"         . ,cyan-warmer)
               ("NOTE"       . ,cyan-warmer)))))

  (my/hl-todo-set-keyword-faces)

  ;; Recalculate colors when the theme is switched.
  (add-hook 'enable-theme-functions #'my/hl-todo-set-keyword-faces)

  :hook
  (after-init . global-hl-todo-mode))


(setopt cursor-in-non-selected-windows nil ; hide cursor in inactive windows
        cursor-type 'bar ; cursor as vertical line
        highlight-nonselected-windows nil ;; don't highlight inactive windows
        use-dialog-box nil) ; disable OS dialog boxes

(provide 'appearance)
;;; appearance.el ends here
