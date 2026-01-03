;;; Startup
;;; PACKAGE LIST
(setq package-archives 
      '(("melpa" . "https://melpa.org/packages/")
        ("elpa" . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")))

(setq custom-file "~/.emacs.d/custom.el")
(load custom-file 'noerror)

;;; BOOTSTRAP USE-PACKAGE
(setq use-package-always-ensure t)
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(eval-when-compile (require 'use-package))

;;; ----------------------
;;; UI SETTINGS
;;; ----------------------
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(global-display-line-numbers-mode)
(setq display-line-numbers-type 'relative)
(setq inhibit-startup-screen t)
(setq initial-scratch-message nil)
(electric-pair-mode 1)


;;; Set frame font (monospace for code)
(set-frame-font "MartianMono Nerd Font:weight=normal:size=16" t t)

(use-package gruber-darker-theme
  :config
  (load-theme 'gruber-darker t))

;;; ----------------------
;;; EVIL (VIM) SETUP
;;; ----------------------
(use-package undo-fu)

(use-package evil
  :demand t
  :bind (("<escape>" . keyboard-escape-quit))
  :init
  (setq evil-want-keybinding nil)
  (setq evil-undo-system 'undo-fu)
  :config
  (evil-mode 1))

(use-package evil-collection
  :after evil
  :config
  (setq evil-want-integration t)
  (evil-collection-init))

;;; ----------------------
;;; VERTICO
;;; ----------------------
(use-package vertico
  :config
  (vertico-mode 1))

;;; ----------------------
;;; LSP MODE
;;; ----------------------
(use-package lsp-mode
  :hook ((c-mode
          c++-mode
          c-or-c++-mode) . lsp)
  :commands lsp
  :config
  (setq lsp-auto-guess-root t
        lsp-diagnostic-package :flycheck
        lsp-enable-symbol-highlighting nil
        lsp-enable-on-type-formatting nil
        lsp-signature-auto-activate nil
        lsp-enable-folding nil
        lsp-enable-snippet nil
        lsp-enable-completion-at-point nil
        read-process-output-max (* 1024 1024)
        lsp-idle-delay 0.5
        lsp-prefer-capf t))

;;; ----------------------
;;; COMPANY
;;; ----------------------
(use-package company
  :hook (prog-mode . company-mode)
  :config
  (setq company-minimum-prefix-length 1
        company-idle-delay 0.3
        company-selection-wrap-around t
        company-tooltip-align-annotations t))

;;; ----------------------
;;; FLYCHECK
;;; ----------------------
(use-package flycheck
  :ensure t
  :init (global-flycheck-mode))

;;; ----------------------
;;; WHICH-KEY
;;; ----------------------
(use-package which-key
  :ensure t
  :config
  (which-key-mode))

;;; ----------------------
;;; GPTEL
;;; ----------------------
(use-package gptel
  :ensure t
  :config
  ;; Tell gptel to use auth-source for all keys
  (setq gptel-api-key #'gptel-api-key-from-auth-source)

  ;; Configure Anthropic (Claude)
  (gptel-make-anthropic "Anthropic"
    :stream t
    :key #'gptel-api-key-from-auth-source)

  ;; Configure Gemini
  (gptel-make-gemini "Gemini"
    :stream t
    :key #'gptel-api-key-from-auth-source)
)


;;; ----------------------
;;; EAT
;;; ----------------------
(use-package eat
  :ensure t
  ;; ... other configurations ...
  :hook (eshell-load . eat-eshell-mode)) ;; Enables Eat inside Eshell on load


;;; ----------------------
;;; CLAUDE
;;; ----------------------
(use-package claude-code-ide
  :ensure t
  :vc (:url "https://github.com/manzaltu/claude-code-ide.el" :rev :newest)
  :bind ("C-c C-'" . claude-code-ide-menu)
  :config
  (claude-code-ide-emacs-tools-setup))
(setq claude-code-ide-terminal-backend 'eat)

(use-package magit)

(use-package direnv
  :ensure t
  :config
  (direnv-mode))

(use-package exec-path-from-shell
  :ensure t
  :config
  (exec-path-from-shell-initialize))

(setq epa-pinentry-mode 'loopback)

(require 'project)

