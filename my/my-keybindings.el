(define-key key-translation-map "\C-j" "\C-x")

(global-set-key (kbd "M-x") 'smex)
(global-set-key (kbd "M-X") 'smex-major-mode-commands)
;; This is your old M-x.
(global-set-key (kbd "C-c C-c M-x") 'execute-extended-command)

(global-set-key (kbd "M-l") 'next-in-frame-window)
(global-set-key (kbd "M-h") 'previous-in-frame-window)
(global-set-key (kbd "M-o") 'indent-and-open-newline)
(global-set-key (kbd "M-z") 'zap-up-to-char)

(global-set-key (kbd "C-S-p") 'move-dup-move-lines-up)
(global-set-key (kbd "M-P") 'move-dup-duplicate-up)
(global-set-key (kbd "M-N") 'move-dup-duplicate-down)
(global-set-key (kbd "C-S-n") 'move-dup-move-lines-down)
(global-set-key (kbd "C-S-j") (lambda () (interactive) (join-line -1)))

(provide 'my-keybindings)
