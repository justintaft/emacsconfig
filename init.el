;Ensure certificates are checked
(setq network-security-level 'high)


;Check emacs version to prevent unsafe HTTPS connections being made,
;due to default network security manager settings.
(unless (>= emacs-major-version 28) 
    (error "Old version of emacs detected. Network security manager isn't implemented. Unsafe to download packages over HTTPS."))


(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))
(add-to-list 'package-archives '("gnu" . "https://elpa.gnu.org/packages/"))
(package-initialize)

(setq package-enable-at-startup nil)

;update packages
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))


(eval-when-compile
  (require 'use-package))


;(require 'diminish)
;(require 'bind-key)

(defun apply-function-to-selected-region (thefn) 
       "Return string containing selected region with line numbers"
       (save-excursion (goto-char (region-beginning)))
       (let ((line-number (- (line-number-at-pos (region-beginning)) 1)))
       	    (string-join
	    	     (mapcar (lambda (line)
		                 (progn (setq line-number (+ 1 line-number))
                                 (funcall thefn (number-to-string line-number) line)))
			     (nbutlast (split-string (buffer-substring (region-beginning) (region-end)) "\n") 1))
		     "\n")
		     ))

(defun linenumber-name-file-number-lines-and-copy-to-kill-buffer ()
  "Add string to kill buffer consiting of file name and region with line numbers."
  (interactive)
  (kill-new (concat "From *")
        (file-relative-name (buffer-file-name) (projectile-project-roo))
        "*:\n\nbc."
        (apply-function-to-selected-region (lambda (line-number line) (concat line-number " " line))))
  (deactivate-mark))

; auto update packages once a day
(use-package auto-package-update
   :ensure t
   :config
   (setq auto-package-update-interval 1))


(defun jt-on-macos-p ()
  "Check if current system is on osx"
  (string-equal system-type "darwin"))

(defun jt-on-linux-p ()
  "Check if emacs is running on linux"
  (string-equal system-type "gnu/linux"))


;Ping cloudflare DNS to see if internet is up. Does not use domain
;name as name might not be able to be resolved.
(defun internet-up-p ()
    (= 0 (call-process "ping" nil nil nil "-c" "1" "-W" (if (jt-on-macos-p) "1000" "1") "1.1.1.1") ))

;If we don't have internet, don't bother updating packages.
(defun apu--get-permission-to-update-p () 
  (internet-up-p))
(auto-package-update-maybe)


;;org mode - necessary for rest of config
(use-package org :ensure t :init (setq org-startup-with-inline-images 1))
  


(show-paren-mode 1)
(setq show-paren-delay 0)

(load-theme 'tango-dark)


;;(defun load-directory (dir)
;;  (let ((load-it (lambda (f))))
;;       (load-file (concat (file-name-as-directory di)))
;;     
;;    (mapc load-it (directory-files dir nil "\\.el$"))))
;;(load-directory "~/.emacs.d/config-elisp")

;Speed up loading of emacs by setting high threshold for garbage collection.
(let ((gc-cons-threshold most-positive-fixnum))
  (org-babel-load-file "~/.emacs.d/config.org"))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(auto-package-update cider counsel csv-mode evil key-chord lispy
			 magit simple-httpd use-package)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
