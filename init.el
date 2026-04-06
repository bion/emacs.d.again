(let ((default-directory "~/.emacs.d/"))
  (normal-top-level-add-subdirs-to-load-path))

(package-initialize)

(setq IS-MAC (eq system-type 'darwin))

(cond (IS-MAC
       (setq mac-command-modifier      'meta
             mac-option-modifier       'alt
             mac-right-option-modifier 'alt)))

(add-to-list 'auto-mode-alist '("\\.scd\\'" . sclang-mode))
(add-to-list 'auto-mode-alist '("\\.sc\\'" . sclang-mode))

(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("elpa" . "https://elpa.gnu.org/packages/")))

(setq-default indent-tabs-mode nil)

(use-package powerline :ensure t)
(use-package magit :ensure t)
(use-package go-mode :ensure t)
(use-package company :ensure t)
(use-package yaml-mode :ensure t)
(use-package web-mode :ensure t)
(use-package lsp-mode
  :ensure t
  :hook (go-mode . lsp-deferred)
  :commands (lsp lsp-deferred)
  :config
  (setq lsp-go-gopls-enabled t))
(use-package lsp-ui
  :ensure t
  :commands lsp-ui-mode)
(use-package dockerfile-mode :ensure t)
(use-package company-mode :ensure t)
(use-package ido-completing-read+ :ensure t)
(use-package sclang
  :load-path "/Users/bionjohnson/Library/Application Support/SuperCollider/downloaded-quarks/scel/el")
(use-package move-dup :ensure t)
(use-package smartparens :ensure t)
(use-package winner :ensure t)
(use-package smart-indent-rigidly :ensure t)
(use-package flycheck :ensure t)
(use-package flycheck-color-mode-line :ensure t)
(use-package flycheck-popup-tip :ensure t)
(use-package smex :ensure t)
(use-package w3m)

(mapc 'require '(
                 my-functions
                 my-settings
                 my-initializers
                 my-keybindings
                 my-hooks))

(setq exec-path (append exec-path '("/Applications/SuperCollider.app/Contents/MacOS/")))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-vc-selected-packages
   '((tramp-rpc :url "https://github.com/ArthurHeymans/emacs-tramp-rpc"
                :lisp-dir "lisp"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
