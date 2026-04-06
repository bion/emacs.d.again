(defun dired-sclang-preview-soundfile ()
  (interactive)
  (sclang-preview-soundfile (dired-get-filename)))

(defun sclang-preview-soundfile (path)
  (let ((command (concat "~sampleBuffer.value(\"" path "\")")))
    (sclang-eval-string command)))

(defun next-in-frame-window ()
  (interactive)
  (select-window (next-window)))

(defun previous-in-frame-window ()
  (interactive)
  (select-window (previous-window)))

;; from http://emacsblog.org/2009/05/18/copying-lines-not-killing/
(defun copy-line (&optional arg)
  (interactive)
  (let ((begin (line-beginning-position)))
    (save-excursion
      (next-line)
      (beginning-of-line)
      (kill-ring-save begin (point))))
  (message "copied line as kill"))

(provide 'my-functions)
