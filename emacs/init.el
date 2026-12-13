;; Ensure package archives are set up
(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

;; Install and configure clang-format
(use-package clang-format
  :ensure t
  :hook
  ((c-mode c++-mode) . (lambda ()
			 (add-hook 'before-save-hook #'clang-format-buffer nil t))))

;; Enable automatic popup completions in both buffers and M-x minibuffer
(use-package corfu
  :ensure t
  :demand t
  :custom
  (corfu-auto t)                 ;; Enable auto completion without pressing Tab
  (corfu-auto-delay 0.1)         ;; Short delay before popup appears
  (corfu-auto-prefix 2)          ;; Minimum characters before popup
  (corfu-cycle t)                ;; Allow cycling through candidates
  (global-corfu-minibuffer t)    ;; Enable Corfu popup automatically in M-x
  :config
  (global-corfu-mode 1))

;; Required dependency for corfu-terminal
(use-package popon
  :ensure t
  :demand t)

;; Enable popups inside terminal Emacs automatically
(use-package corfu-terminal
  :ensure t
  :demand t
  :config
  (unless (display-graphic-p)
    (corfu-terminal-mode 1))
  (add-hook 'after-make-frame-functions
	    (lambda (frame)
	      (with-selected-frame frame
		(unless (display-graphic-p frame)
		  (corfu-terminal-mode 1))))))

(use-package cape
  :ensure t
  :demand t
  :custom
  (cape-dabbrev-min-length 2)
  :config
  ;; Create a version of cape-dabbrev without the "Dabbrev" annotation
  (defalias 'my/cape-dabbrev
    (cape-capf-properties #'cape-dabbrev :annotation-function nil))

  (add-hook 'completion-at-point-functions #'my/cape-dabbrev -10)
  (add-hook 'after-change-major-mode-hook
	    (lambda ()
	      (add-hook 'completion-at-point-functions #'my/cape-dabbrev -10 t))))

;; Explicitly bind dabbrev-completion so undo-redo does not override it
(global-set-key (kbd "C-M-/") #'dabbrev-completion)
(global-set-key (kbd "C-c /") #'dabbrev-completion)
