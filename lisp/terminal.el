;;; terminal.el --- Terminal configuration. -*- lexical-binding: t; -*-

;;; Commentary:
;; Many improvements are based on
;; https://www.jamescherti.com/emacs-terminal-performance-vterm-eat-ansi-term-ghostel/

;;; Code:

(defun my/speedup-terminal ()
  "Collection of tweaks to improve terminal speed."

  ;; Stop long lines from wrapping.
  (setq-local truncate-lines t)

  ;; Emacs highlights non-breaking spaces and soft hyphens by default. Setting
  ;; this to nil stops Emacs from overlaying highlight boxes on top of terminal
  ;; output.
  (setq-local nobreak-char-display nil)

  ;; Additional spacing culd break TUI applications.
  (setq-local line-spacing 0)

  ;; Bypass expensive text scanning. Right-to-left languages will render
  ;; incorrectly in the shell.
  (setq-local bidi-paragraph-direction 'left-to-right
              bidi-inhibit-bpa t)

  ;; Turns off automatic fontification for the buffer.
  (setq-local font-lock-defaults '(nil t))

  ;; Disable undo history. Shell has it's own history anyway.
  (buffer-disable-undo)

  ;; Disable some modes which don't help in terminal.
  (apheleia-mode -1)
  (auto-composition-mode -1)
  (eldoc-mode -1)
  (hl-line-mode -1)
  (show-paren-local-mode -1)
  (yas-minor-mode -1))


;; 📦 VTERM
;; Emacs libvterm integration.
(use-package vterm
  :straight t

  :config
  ;; Reduce the delay before output appears, at the cost of more frequent
  ;; redraws during heavy output.
  (setopt vterm-timer-delay 0.01
          vterm-max-scrollback 20000)

  ;; Enable aggressive optimization in libvterm.
  (setopt vterm-module-cmake-args
          (concat "-DCMAKE_C_FLAGS='-O3 -march=native -mtune=native' "
                  "-DCMAKE_SHARED_LINKER_FLAGS='-Wl,-O2 -Wl,--as-needed' "
                  ))

  (setopt vterm-kill-buffer-on-exit t)

  :hook
  (vterm-mode . my/speedup-terminal))

(provide 'terminal)
;;; terminal.el ends here
