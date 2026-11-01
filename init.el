;; -*- lexical-binding: t -*-

(setq initial-major-mode 'org-mode)
(setq shift-select-mode t)
(setq org-support-shift-select t)
(setq inhibit-startup-message t)
(setq initial-scratch-message nil)


(setq initial-buffer-choice t) ;; allows function to run cleanly:

(defun my-org-depth ()
  (org-content 2))

(setq default-directory "~/Documents/work-university")

(add-hook 'emacs-startup-hook
          (lambda ()
            (find-file-noselect "~/.emacs.d/jump-to.org")))

;; (defun my-open-initial-layout ()
;;   "Open editor-macros.org on startup."
;;   (when (= (length command-line-args) 1)
;;     (find-file (expand-file-name "~/.emacs.d/editor-macros.org"))
;;     (face-remap-add-relative 'default :family "Roboto Mono")
;;     (setq default-directory "~/Documents/thinkout")
;;     (my-org-depth)
;;     (read-only-mode 1)))

;; (add-hook 'emacs-startup-hook #'my-open-initial-layout)

;; (defun day-dashboard ()
;;   "Build a simple, centered buffer showing today's org agenda entries."
;;   (require 'org)
;;   (let* ((buf (get-buffer-create "*day-dashboard*"))
;;          (today (org-today))
;;          (date (calendar-gregorian-from-absolute today))
;;          (files (org-agenda-files))
;;          (start-pos nil))
;;     (with-current-buffer buf
;;       (let ((inhibit-read-only t))
;;         (erase-buffer)

;;         ;; --- Image at the top ---
;;         ;; (insert "\n\n\n\n\n\n\n")
;;         ;; (let ((img-path (expand-file-name "~/Pictures/童山1.png")))
;;         ;;   (when (file-exists-p img-path)
;;         ;;     (insert-image (create-image img-path nil nil :max-width 200))
;;         ;;     (insert "\n\n")))

;; 	(insert "\n\n\n\n\n\n\n\n\n\n\n\n\n\n")

;;         (setq start-pos (point))

;;         ;; --- Text content ---
;;         (insert (format-time-string "%A, %B %d\n") "\n")
;; 	(let ((entries
;; 	       (apply #'append
;; 		      (mapcar
;; 		       (lambda (file)
;; 			 (let ((day-entries (org-agenda-get-day-entries file date))
;; 			       (is-birthday-file (string-match-p "birthday\\.org\\'" file)))
;; 			   (delq nil
;; 				 (mapcar
;; 				  (lambda (entry)
;; 				    ;; Skip DONE items
;; 				    (unless (equal (get-text-property 0 'todo-state entry) "DONE")
;; 				      (if is-birthday-file
;; 					  (concat "birthday: " entry)
;; 					entry)))
;; 				  day-entries)))
;; 			 )
;; 		       files))))
;;   (if entries
;;       (dolist (entry entries)
;;         (insert (org-agenda-format-item "" entry nil nil) "\n"))
;;     (insert "No entries for today.\n")))

;;         ;; --- Center relative to actual window width ---
;;         ;; (let ((fill-column (max 10 (1- (window-width (get-buffer-window buf))))))
;;         ;;   (center-region start-pos (point-max)))

;;         (goto-char (point-min))
;;         (org-agenda-mode)
;;         (setq buffer-read-only t)
;; 	(setq-local cursor-type nil)
;; 	(text-scale-increase 1)))
;;     buf))

;; (setq initial-buffer-choice #'day-dashboard)

;; (defun refresh-day-dashboard ()
;;   "Kill the existing *Today* buffer and recreate it."
;;   (interactive)
;;   (when (get-buffer "*day-dashboard*")
;;     (kill-buffer "*day-dashboard*"))
;;   (switch-to-buffer (day-dashboard)))

;; (defun my-open-initial-layout ()
;;   "Open editor-macros.org on startup with scratch buffer in vertical split."
;;   (when (= (length command-line-args) 1
;;     (find-file (expand-file-name "~/.emacs.d/editor-macros.org"))
;;     (face-remap-add-relative 'default :family "Roboto Mono")
;;     (setq default-directory "~/Documents/thinkout")
;;     (my-org-depth)
;;     (read-only-mode 1)
;;     (split-window-right)
;;     (other-window 1)
;;     (switch-to-buffer "*scratch*")
;;     (other-window 1)))
;; (add-hook 'emacs-startup-hook #'my-open-initial-layout)

(scroll-bar-mode -1)    ; Disables visible scrollbar
(tool-bar-mode -1)    ; Disables the toolbar
(menu-bar-mode -1)    ; Disable the menu bar
(tooltip-mode -1)    ; Disables tooltips
(set-fringe-mode 10)
(global-visual-line-mode t)  ; hides the arrows in the fringe
(delete-selection-mode 1)
(save-place-mode 1) ; when you open a file the cursor will be where you last left it
(setq use-dialog-box nil) ; no pop up dialogue boxes
(fset 'yes-or-no-p 'y-or-n-p)

(require 'face-remap)

;; keep a list of recently opened files
(require 'recentf)
(recentf-mode 1)

;; opens emacs fullscreen. to open maximised change `fullboth` to `maximized`
(add-to-list 'default-frame-alist '(fullscreen . fullboth))

(setq whitespace-style '(face spaces space-mark))
(setq word-wrap t)
(setq-default line-spacing 0)
(setq-default line-break-mode t)

(global-set-key (kbd "<escape>") 'keyboard-escape-quit)
(global-set-key (kbd "C-<backspace>") 'backward-kill-word)
;;(global-set-key (kbd "C-S-<end>") 'next-buffer)
;;(global-set-key (kbd "C-S-<home>") 'previous-buffer)
;;(global-set-key (kbd "C-a") 'mark-whole-buffer)
;;(global-set-key (kbd "C-x C-k") 'kill-current-buffer)
(global-set-key (kbd "C-x C-t") 'term)
(global-set-key (kbd "<C-tab>") 'other-window)
(global-set-key (kbd "C-+") #'enlarge-window)
(global-set-key (kbd "C-_") #'shrink-window)
;;(global-set-key (kbd "C-x C-<home>") 'enlarge-window-horizontally)
;;(global-set-key (kbd "C-x C-<end>") 'shrink-window-horizontally)
(global-set-key (kbd "C-x C-<backspace>") #'delete-indentation)
(global-set-key (kbd "C-M-<next>") #'org-forward-heading-same-level)
(global-set-key (kbd "C-M-<prior>") #'org-backward-heading-same-level)
(global-set-key (kbd "C-h f") #'helpful-callable)
(global-set-key (kbd "C-h v") #'helpful-variable)
(global-set-key (kbd "C-h k") #'helpful-key)
(global-set-key (kbd "C-c C-d") #'helpful-at-point)
(global-set-key (kbd "C-f") #'isearch-forward)
(global-set-key (kbd "C-x e") #'eval-print-last-sexp)
;;(global-set-key (kbd "C-w") 'delete-window)
;;(global-set-key (kbd "C-t") #'org-todo-list)
;;(global-set-key (kbd "C-M-a") #'org-agenda-list)

(setq visible-bell t)   ; Visible warning rather than audible
(set-face-attribute 'default nil :height 150)
(setq-default word-wrap t) ;; Prevent splitting words when wrapping lines
(setq scroll-step 1)                 ;; Move cursor by one line when scrolling
(setq scroll-conservatively 10000)   ;; Prevent recentering the screen unnecessarily
;;(pixel-scroll-mode 1)  ;; smooth mouse scrolling

(defun my-dired-init ()
  "to be run as hook for `dired-mode'."
  (dired-hide-details-mode 1))

(add-hook 'dired-mode-hook 'my-dired-init)

;; open dired folders and files in the same buffer
(put 'dired-find-alternate-file 'disabled nil)
(with-eval-after-load 'dired
  (define-key dired-mode-map [mouse-2] #'dired-find-alternate-file)
  (define-key dired-mode-map [down-mouse-2] #'dired-find-alternate-file))

;; Enable CUA mode for standard key bindings
(cua-mode t)
;; Preserve C-x C-c for quitting Emacs
(setq cua-prefix-override-inhibit-delay 0.1)

;; -----------------------------------------------------------------COLOURS/FACES

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("4b6cc3b60871e2f4f9a026a5c86df27905fb1b0e96277ff18a76a39ca53b82e1"
     "c1d5759fcb18b20fd95357dcd63ff90780283b14023422765d531330a3d3cec2"
     "aec7b55f2a13307a55517fdf08438863d694550565dee23181d2ebd973ebd6b8"
     "8b148cf8154d34917dfc794b5d0fe65f21e9155977a36a5985f89c09a9669aa0"
     "4ade6b630ba8cbab10703b27fd05bb43aaf8a3e5ba8c2dc1ea4a2de5f8d45882"
     "dccf4a8f1aaf5f24d2ab63af1aa75fd9d535c83377f8e26380162e888be0c6a9"
     default))
 '(fringe-mode 10 nil (fringe))
 '(initial-scratch-message "")
 '(ispell-dictionary nil)
 '(ivy-display-style nil)
 '(org-agenda-window-setup 'only-window)
 '(org-blank-before-new-entry '((heading) (plain-list-item)))
 '(org-indent-indentation-per-level 1)
 '(org-link-parameters
   '(("bibtex" :follow org-bibtex-open :store org-bibtex-store-link)
     ("https" :follow
      #[514 "\301\300\302\4Q\2\"\207" ["https" browse-url ":"] 6
	    "\12\12(fn URL ARG)"])
     ("http" :follow
      #[514 "\301\300\302\4Q\2\"\207" ["http" browse-url ":"] 6
	    "\12\12(fn URL ARG)"])
     ("file" :complete org-link-complete-file :help-echo
      my/org-file-link-help-echo)
     ("elisp" :follow org-link--open-elisp)))
 '(package-selected-packages nil)
 '(package-vc-selected-packages '((winpulse :url "https://github.com/xenodium/winpulse")))
 '(safe-local-variable-values '((eval org-content 1) (eval org-content 2))))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:inherit nil :extend nil :stipple nil :background "#171717" :foreground "#c1c1af" :inverse-video nil :box nil :strike-through nil :overline nil :underline nil :slant normal :weight regular :height 151 :width normal :foundry "UKWN" :family "Roboto Mono"))))
 '(bold ((t (:foreground "indian red" :weight regular))))
 '(counsel-outline-1 ((t (:inherit org-level-1 :foreground "DarkOrange2"))))
 '(ess-assignment-face ((t (:inherit font-lock-constant-face :foreground "tomato"))))
 '(ess-operator-face ((t (:inherit font-lock-constant-face :foreground "tomato"))))
 '(font-lock-comment-face ((t (:foreground "gray30"))))
 '(font-lock-function-name-face ((t (:foreground "tomato"))))
 '(font-lock-keyword-face ((t (:foreground "steelblue4" :weight bold))))
 '(font-lock-negation-char-face ((t (:inherit bold :foreground "salmon4"))))
 '(font-lock-regexp-grouping-backslash ((t (:inherit bold :foreground "PeachPuff4"))))
 '(font-lock-regexp-grouping-construct ((t (:inherit bold :foreground "sienna1"))))
 '(font-lock-string-face ((t (:foreground "dark gray"))))
 '(fringe ((t (:inherit default :background "#171717" :foreground "#171717"))))
 '(geiser-font-lock-repl-output ((t (:foreground "chocolate1"))))
 '(header-line ((t (:background "#171717"))))
 '(italic ((t (:slant italic :family "Roboto"))))
 '(ivy-current-match ((t (:extend t :background "gray" :foreground "black"))))
 '(ivy-cursor ((t (:background "dark gray" :foreground "gray8"))))
 '(ivy-highlight-face ((t (:foreground "tan3"))))
 '(ivy-minibuffer-match-highlight ((t (:background "white smoke" :foreground "black"))))
 '(ivy-modified-buffer ((t (:inherit default :foreground "indian red"))))
 '(ivy-org ((t (:foreground "gray"))))
 '(mode-line ((t (:background "gray16" :foreground "grey68" :box nil :height 0.8))))
 '(mode-line-inactive ((t (:background "gray16" :foreground "gray16" :box nil :height 0.8))))
 '(org-agenda-date ((t (:foreground "#4682b4"))))
 '(org-agenda-date-today ((t (:extend t :foreground "#ffc125" :weight ultra-bold))))
 '(org-agenda-date-weekend ((t (:foreground "#4682b4" :weight ultra-bold))))
 '(org-agenda-date-weekend-today ((t (:inherit org-agenda-date-today :background "orange red" :foreground "black"))))
 '(org-agenda-done ((t (:inherit org-done :foreground "#43634D"))))
 '(org-block ((t (:extend t :background "#171717"))))
 '(org-checkbox ((t (:height 1.5))))
 '(org-cite ((t (:foreground "light slate gray" :underline nil))))
 '(org-cite-key ((t (:foreground "SkyBlue3" :underline nil))))
 '(org-code ((t (:inherit org-block :foreground "PeachPuff4"))))
 '(org-document-info-keyword ((t (:foreground "gray30"))))
 '(org-document-title ((t (:foreground "#87AFD7" :weight bold :height 1.2 :family "Roboto Condensed"))))
 '(org-done ((t (:inherit org-headline-done :weight bold))))
 '(org-headline-done ((t (:foreground "sea green"))))
 '(org-level-1 ((t (:extend nil :weight semi-bold :height 1.2 :family "Roboto Condensed"))))
 '(org-level-2 ((t (:extend nil :weight semi-bold :height 1.0 :family "Roboto Condensed"))))
 '(org-level-3 ((t (:extend nil :background "gray16" :weight medium :family "Roboto Condensed"))))
 '(org-level-4 ((t (:extend nil :background "gray14" :foreground "gray50" :family "Roboto Condensed"))))
 '(org-level-5 ((t (:extend nil))))
 '(org-link ((t (:inherit link :foreground "light slate gray" :underline t))))
 '(org-meta-line ((t (:foreground "gray35"))))
 '(org-modern-done ((t (:inherit org-modern-label :background "PaleGreen4" :foreground "black"))))
 '(org-ref-cite-face ((t (:foreground "#cc8800" :underline nil :weight light))))
 '(org-scheduled ((t nil)))
 '(org-scheduled-today ((t (:foreground "orange"))))
 '(org-table ((t (:foreground "seashell3" :family "monospace"))))
 '(org-tag ((t (:foreground "#5d5d4f" :weight normal))))
 '(org-todo ((t (:foreground "tomato" :weight bold))))
 '(org-verbatim ((t (:background "goldenrod" :foreground "black"))))
 '(region ((t (:extend t :background "gray" :foreground "black"))))
 '(shadow ((t (:foreground "gray"))))
 '(swiper-background-match-face-2 ((t (:inherit swiper-match-face-2 :background "#ba43ba439c40"))))
 '(swiper-line-face ((t (:background "#171717" :foreground "gainsboro"))))
 '(swiper-match-face-2 ((t (:background "gold" :foreground "#1d2127" :weight bold))))
 '(underline ((t (:foreground "burlywood" :height 1.4 :family "Gentium Plus"))))
 '(variable-pitch ((t (:family "Roboto Slab")))))

;; this sets transparency of the entire frame (all shown buffers)
;; (set-frame-parameter (selected-frame) 'alpha '(90 . 90))

(setq org-hide-emphasis-markers t) 

(defun display-startup-echo-area-message ()
  (message ""))

(setq backup-directory-alist `(("." . "~/.emacs.d/backups")))

;;--------------------------------------------------------------------PACKAGES

;; Initialize package sources
(require 'package)

(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("org" . "https://orgmode.org/elpa/")
                         ("elpa" . "https://elpa.gnu.org/packages/")
			 ("nongnu" . "https://elpa.nongnu.org/nongnu/")))

(package-initialize)
(unless package-archive-contents
  (package-refresh-contents))

;; Initialize use-package on non-Linux platforms
(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)

(unless (package-installed-p 'doom-themes)
 (package-refresh-contents)
 (package-install 'doom-themes))

(require 'doom-themes)
(load-theme 'doom-sourcerer t)

;; specific mode for editing nix config file
(unless (package-installed-p 'nix-mode)
  (package-install 'nix-mode))

;;(require 'nix-mode)
;;(add-to-list 'auto-mode-alist '("\\.nix\\'" . nix-mode))

(unless (package-installed-p 'helpful)
  (package-install 'helpful))
(require 'shortdoc)

(require 'multiple-cursors)

;; Enable whitespace mode for Scheme and Elispx
(add-hook 'scheme-mode-hook 'whitespace-mode)
(add-hook 'emacs-lisp-mode-hook 'whitespace-mode)

;; -------------------------------------------------------------------LISP/SCHEME

;; you must have mit-scheme installed on your system as a prerequisite

;; Install paredit
(unless (package-installed-p 'paredit)
  (package-install 'paredit))

;; Enable paredit for Scheme and Elisp
(dolist (hook '(emacs-lisp-mode-hook
                lisp-mode-hook
                lisp-interaction-mode-hook
                scheme-mode-hook
                inferior-scheme-mode-hook))
  (add-hook hook #'enable-paredit-mode))

;; Geiser for Scheme, MIT Scheme and Racket
(unless (package-installed-p 'geiser)
  (package-install 'geiser))
(unless (package-installed-p 'geiser-racket)
  (package-install 'geiser-racket))
(unless (package-installed-p 'geiser-mit)
  (package-install 'geiser-mit))

(require 'geiser)
(require 'geiser-racket)
(require 'geiser-mit)

;; geiser has mit, racket, guile, etc., you want MIT/GNU scheme
;; chez compiles directly to machine code, but the repl is not fully integrated into emacs, so
;; often crashes (always when .scm C-x C-e eval is performed)
;;(setq geiser-active-implementations '(mit chez))

;; make parenthesis pairs match colour when programming in scheme and elisp only
;; (use-package rainbow-delimiters
;;   :ensure t
;;   :hook ((scheme-mode emacs-lisp-mode prog-mode) . rainbow-delimiters-mode))

;; setting a restart at level 1 after debugging
;; (defun restart-1 ()
;;   (interactive)
;;   (insert "(RESTART 1)")
;;   (comint-send-input 1))

;; shortcut to only apply when geiser mit repl open
(with-eval-after-load 'geiser-repl
  (define-key geiser-repl-mode-map (kbd "C-r") 'geiser-eval-interrupt))

;; convert lambda to lambda symbol
(global-prettify-symbols-mode 1)
(setq prettify-symbols-alist '(("lambda" . 955)))

;; make λ look normal in org buffers
(set-fontset-font t 'greek (font-spec :family "DejaVu Sans Mono"))

;; clear the buffer to remove the license info when starting a new geiser repl session
(defun my-geiser-repl-clear-buffer ()
  "Clear the Geiser REPL buffer on startup."
  (when (derived-mode-p 'geiser-repl-mode)
    (run-with-timer 0.1 nil
                    (lambda ()
                      (with-current-buffer (current-buffer)
                        (geiser-repl-clear-buffer))))))

(add-hook 'geiser-repl-startup-hook 'my-geiser-repl-clear-buffer)

;; enable paredit in all scheme buffers
(add-hook 'scheme-mode-hook #'enable-paredit-mode)
(add-hook 'inferior-scheme-mode-hook #'enable-paredit-mode)

;; this file sets up scheming session automatically
(load-file "~/.emacs.d/scheme-setup.el")

;; stop geiser repl from opening in other window
(setq geiser-repl-use-other-window nil)

(setq display-buffer-alist
      '(("\\*Geiser Debug\\*"
         (display-buffer-in-side-window)
         (side . right)
         (window-width . 0.33))
        ("^\\*R\\*$" ;; bottom pane
         (display-buffer-in-side-window)
         (side . right)
         (window-width . 0.4)
         (slot . 1))
	("^\\*R dired\\*$" ;; top pane
         (display-buffer-in-side-window)
         (side . right)
         (window-width . 0.4) ;; has to be greater than 0.33 otherwise the info doesnt fit!
         (slot . 0))
	))

;; this disables the 'are you sure you want to execute elisp link' in org-mode, used for my 'start scheme session' setup
(setq org-confirm-elisp-link-function nil)

;;------------------------------------------------------------------ ESS-R

;; COLOURS - some colours defined in the globals in section below

(defface my-r-assignment-face
  '((t :box (:line-width 1 :color "gray50")))
  "Face for R assignment variables")

(add-hook 'ess-r-mode-hook
          (lambda ()
            (font-lock-add-keywords
             nil
             '(("\\([a-zA-Z_][a-zA-Z0-9_.]*\\)\\s-*<-" 1 'my-r-assignment-face)))))

(defface my-r-number-face
  '((t :foreground "chocolate"))
  "Face for R numeric values")

(add-hook 'ess-r-mode-hook
          (lambda ()
            (font-lock-add-keywords
             nil
             '(
               ;; Numbers after opening parenthesis or comma (function arguments)
               ("[,(]\\s-*\\([0-9]+\\.?[0-9]*\\(e[+-]?[0-9]+\\)?[Li]?\\)\\b" 1 'my-r-number-face)
               ;; Numbers after = (named arguments) - improved to handle newlines
               ("=\\s-*\\([0-9]+\\.?[0-9]*\\(e[+-]?[0-9]+\\)?[Li]?\\)\\b" 1 'my-r-number-face)
               ))))

(unless (package-installed-p 'rainbow-mode)
  (package-install 'rainbow-mode))

(use-package rainbow-mode
  :hook (ess-r-mode . rainbow-mode))

(add-hook 'ess-r-mode-hook
          (lambda ()
            (prettify-symbols-mode -1)))

;; KEYBINDINGS

(defun my-insert-pipe ()
  "Insert the magrittr pipe %>% with spaces."
  (interactive)
  (insert " %>% "))

(with-eval-after-load 'ess-r-mode
  (keymap-set ess-r-mode-map "C-c C-<end>" #'ess-eval-line)
  (keymap-set ess-r-mode-map "M-[" #'ess-insert-assign)
  (keymap-set ess-r-mode-map "M-]" #'my-insert-pipe))

;; Open Rdired buffer:
(add-hook 'ess-r-mode-hook
	  '(lambda ()
	     (local-set-key (kbd "<f9>") #'ess-rdired)))
;; Close Rdired buffer as well:
(add-hook 'ess-rdired-mode-hook
	  '(lambda ()
	     (local-set-key (kbd "<f9>") #'kill-buffer-and-window)))

;;Hook to run ess-rdired when R starts. It unfortunately throws an
;;error because no objects are in the environment. Load rdired AFTER
;;you have some env objects

;; (add-hook 'ess-r-post-run-hook
;;           (lambda ()
;;             (run-at-time "2 sec" nil #'ess-rdired)))

;; this package gives you autocompletion like rstudio
(use-package company
  :hook
  (ess-r-mode . company-mode)
  (inferior-ess-r-mode . company-mode)
  :init
  (setq company-backends '(company-files
                           company-capf))
  :config
  ;; More customization options for company:
  (setq company-selection-wrap-around t
	;; Align annotations to the right tooltip border:
	company-tooltip-align-annotations t
	;; Idle delay in seconds until completion starts automatically:
	company-idle-delay 0.30
	;; Completion will start after typing n letters:
	company-minimum-prefix-length 1
	;; Maximum number of candidates in the tooltip:
	company-tooltip-limit 10))

(use-package company-quickhelp
  :ensure t
  :config
  ;; Load company-quickhelp globally:
  (company-quickhelp-mode)
  ;; Time before display of documentation popup:
  (setq company-quickhelp-delay 0.3))

;;  ---------------------------------------------------------------- ORG-MODE

(defun efs/org-mode-setup ()
  (org-indent-mode)
  (variable-pitch-mode 1)
  (visual-line-mode 1))

(use-package org
  :hook (org-mode . efs/org-mode-setup)
  :config
  (setq org-ellipsis " ")
  (setq org-log-done 'time)
  (setq org-log-into-drawer t)
  (setq org-agenda-files
        '("~/Documents/org-agenda/birthday.org"
          "~/Documents/org-agenda/work.org"
          "~/Documents/org-agenda/life.org"
	  "~/Documents/org-agenda/timetable.org"
	  "~/xiyi-library/xiyi-borrowing-list.org")))

(with-eval-after-load 'org-agenda
  (define-key org-agenda-mode-map [right] #'org-agenda-later)
  (define-key org-agenda-mode-map [left] #'org-agenda-earlier))

(setq org-agenda-todo-ignore-scheduled 'future) 

(setq org-capture-templates
      '(("w" "work" entry
         (file "~/Documents/org-agenda/work.org")
         "** TODO %?\n  /created on/ %U")

	("f" "work-followup" entry
	 (file "~/Documents/org-agenda/work.org")
	 "** TODO %?\n  SCHEDULED: <%(org-read-date nil nil \"+7d\")>\n  /created on/ %U")

        ("l" "life" entry
         (file "~/Documents/org-agenda/life.org")
         "** TODO %?\n  /created on/ %U")))

(with-eval-after-load 'org
  (define-key org-mode-map (kbd "C-p") #'org-toggle-inline-images)
  (define-key org-mode-map (kbd "C-n") #'org-next-visible-heading)
  (define-key org-mode-map (kbd "C-c @") #'org-cite-insert)
  (define-key org-mode-map (kbd "C-c C-<right>") #'org-cycle-list-bullet)
  (define-key org-mode-map (kbd "`") (lambda () (interactive) (insert "*"))))

(setq org-tag-alist '(("marking" . ?m)))

(setq org-startup-with-inline-images t)

;; change depth number to change how much you can see by default and how many levels cycle with shift+tab
;; (defun my-org-depth () (org-content 4))
;; (add-hook 'org-mode-hook 'my-org-depth)

(winner-mode 1)

;; stops org clock function blocking global select text
(with-eval-after-load 'org
  (define-key org-mode-map (kbd "C-S-<up>") nil)
  (define-key org-mode-map (kbd "C-S-<down>") nil))

(setq org-timer-default-timer 50)
(setq org-clock-sound "~/.emacs.d/alarm-clock-elapsed.wav")

(with-eval-after-load 'org
  (advice-add 'org-timer-done :after
              (lambda (&rest _)
                (org-timer-stop))))

(add-hook 'org-mode-hook #'abbrev-mode)
;; (load "~/.emacs.d/abbrevs.el")

;; enable the shortcuts <q TAB and <s TAB
(require 'org-tempo)

(defun my-org-insert-link-filtered (orig-fn &rest args)
  (let ((org-link-parameters
         (seq-filter (lambda (p)
                       (member (car p) '("file")))
                     org-link-parameters)))
    (apply orig-fn args)))

(advice-add 'org-insert-link :around #'my-org-insert-link-filtered)

(defface my-org-underline
  '((t (:underline t)))
  "Custom face for org-mode underline markup.")

(set-face-attribute 'my-org-underline nil
                     :font (font-spec :file (expand-file-name "~/.emacs.d/GentiumPlus-R.ttf")))

(with-eval-after-load 'org
  (setf (alist-get ?_ org-emphasis-alist nil nil #'equal)
        '(my-org-underline)))

(add-hook 'org-agenda-mode-hook
          (lambda ()
            (setq left-margin-width 4)
            (when (window-live-p (get-buffer-window))
              (set-window-buffer (get-buffer-window) (current-buffer)))))

;; (add-hook 'org-agenda-finalize-hook
;;           (lambda ()
;;             (goto-char (point-min))
;;             (insert "\n")))

;; ----------------------------------------------------------------ORG PRESENT

(require 'org)

;;; Centering Org Documents --------------------

;; Install visual-fill-column
(unless (package-installed-p 'visual-fill-column)
  (package-install 'visual-fill-column))

(setq-local visual-fill-column-width 110)
(setq-local visual-fill-column-center-text t)

;; Presenting --------------------------------

;; ----------------------------------------------------------------ORG PRESENT
(require 'org)
;;; Centering Org Documents --------------------
;; Install visual-fill-column
(unless (package-installed-p 'visual-fill-column)
  (package-install 'visual-fill-column))
(setq-local visual-fill-column-width 110)
(setq-local visual-fill-column-center-text t)
;;; Presenting --------------------------------
(defun my/org-present-start ()
  (defvar my/fixed-width-font "Liberation Mono"
    "The font to use for monospaced (fixed width) text.")
  (defvar my/variable-width-font "Ubuntu Sans"
    "The font to use for variable-pitch (document) text.")
  (set-face-attribute 'default nil :font my/fixed-width-font)
  (set-face-attribute 'fixed-pitch nil :font my/fixed-width-font)
  (set-face-attribute 'variable-pitch nil :font my/variable-width-font)
  (setq-local face-remapping-alist '((default (:height 1.7) variable-pitch)
                                     (header-line (:height 4.0) variable-pitch)
                                     (org-document-title (:height 1.9) org-document-title)
                     (org-link (:underline nil) org-link))) ;; this stops a link line being drawn thru images
  (setq-local org-startup-with-inline-images t)
  (org-display-inline-images)
  (visual-fill-column-mode 1)
  (visual-line-mode 1)
  ;;(set-face-attribute 'variable-pitch nil :font "Ubuntu Sans" :weight 'light :height 1.3)
  ;; Set transparency only in org-present
  (set-frame-parameter (selected-frame) 'alpha '(85 . 100))
  (add-to-list 'default-frame-alist '(alpha . (85 . 90)))
  ;; Set a blank header line to create blank space at the top
  (setq header-line-format " ")
  (setq-local visual-fill-column-center-text t)
  (visual-fill-column-adjust))
(defun my/org-present-prepare-slide (buffer-name heading)
  "Prepare each slide by unfolding only the current section."
  ;; Show only top-level headlines
  (org-overview)
  ;; Unfold the current entry
  (org-show-entry)
  ;; Show only direct subheadings of the slide but don't expand them
  (org-show-children)
  (org-display-inline-images))
(defun my/org-present-end ()
  ;; Stop centering the document
  (visual-fill-column-mode 0)
  ;;(visual-line-mode 0)
  ;; Reset font customizations by clearing face remapping
  (setq-local face-remapping-alist nil)
  ;; Reset transarency when exiting org-present
  (set-frame-parameter (selected-frame) 'alpha '(100 . 100))
  (setq default-frame-alist (assq-delete-all 'alpha default-frame-alist))
  ;; Remove inline images
  (org-remove-inline-images)
  ;; Reset header line format
  (setq header-line-format nil))
(defun my/org-present-toggle-cursor ()
  "Toggle cursor visibility in org-present mode."
  (interactive)
  (if (not (bound-and-true-p my/org-present-cursor-hidden))
      (progn
        (org-present-hide-cursor)
        (setq my/org-present-cursor-hidden t))
    (org-present-show-cursor)
    (setq my/org-present-cursor-hidden nil)))
(eval-after-load "org-present"
  '(progn
     (add-hook 'org-present-mode-hook
               (lambda ()
                 (org-present-hide-cursor)))     ;; This line hides the cursor
     (add-hook 'org-present-mode-quit-hook
               (lambda ()
                 (org-present-show-cursor)))     ;; This line shows the cursor when quitting
     ;; Bind C-c C-c to toggle cursor visibility
     (add-hook 'org-present-mode-hook
               (lambda ()
                 (local-set-key (kbd "C-c C-c") #'my/org-present-toggle-cursor)))))
(add-hook 'org-present-mode-hook #'my/org-present-start)
(add-hook 'org-present-mode-quit-hook #'my/org-present-end)
(add-hook 'org-present-after-navigate-functions #'my/org-present-prepare-slide)
;; Bind C-c C-p to org-present-mode
(with-eval-after-load 'org
  (define-key org-mode-map (kbd "C-c C-p") 'org-present))
(defvar my/original-mode-line-format nil
  "Backup of the original global mode line format.")

(defvar my/original-mode-line-format nil
  "Backup of the original global mode line format.")

;; (defun my/org-present-mode-line ()
;;   "Set a minimal global mode line showing only the time."
;;   ;; Save the original on first use
;;   (unless my/original-mode-line-format
;;     (setq my/original-mode-line-format (default-value 'mode-line-format)))
;;   (setq-default mode-line-format
;;                 (list
;;                  " "
;;                  '(:eval (format-time-string " %H:%M"))
;;                  " ")))

;; (defun my/org-present-restore-mode-line ()
;;   "Restore the original global mode line format."
;;   (when my/original-mode-line-format
;;     (setq-default mode-line-format my/original-mode-line-format)))

;; ;; Apply minimal mode line when entering org-present
;; (add-hook 'org-present-mode-hook #'my/org-present-mode-line)

;; ;; Restore original mode line when quitting org-present
;; (add-hook 'org-present-mode-quit-hook #'my/org-present-restore-mode-line)

;; ;; (defun my/org-open-link-in-background (orig-fun &rest args)
;; ;;   "Open Org link without switching to the buffer."
;; ;;   (let ((current-window (selected-window)))
;; ;;     (prog1
;; ;;         (apply orig-fun args)
;; ;;       (select-window current-window))))

;; ;;(advice-add 'org-open-file :around #'my/org-open-link-in-background)

;; ;; suppress the minibuffer reminder for displaying images as text/hex 
;; (advice-add 'image-mode :around
;;             (lambda (orig-fn &rest args)
;;               (let ((inhibit-message t))
;;                 (apply orig-fn args))))


;;---------------------------------------------------------------ORG-WRITING-MODE

(require 'org)

(use-package org-modern
  :hook (org-mode . org-modern-mode))

(setq org-src-fontify-natively t)
(setq org-src-tab-acts-natively t)
(setq org-confirm-babel-evaluate nil)
(setq org-edit-src-content-indentation 0)
(setq org-modern-table nil)

(org-babel-do-load-languages
 'org-babel-load-languages
 '((python . t)
   (R . t)
   (scheme . t)
   (emacs-lisp . t)
   (shell . t)))

(setq org-startup-with-inline-images t)

(defun my/org-writing-mode ()
  "Toggle a distraction-free writing mode for org files."
  (interactive)
  (if (bound-and-true-p visual-fill-column-mode)
      (progn
        (visual-fill-column-mode -1)
        (setq header-line-format nil))
    (progn
      (setq-local visual-fill-column-width 100)
      (setq-local visual-fill-column-center-text t)
      (setq-local header-line-format 
                  (propertize " " 'face '(:height 5.0)))
      (visual-fill-column-mode 1))))

(with-eval-after-load 'org
  (define-key org-mode-map (kbd "C-c w") #'my/org-writing-mode))

;; for exporting to pdf:
(require 'ox-latex)

(setq org-latex-compiler "xelatex")

(setq org-latex-header-extra
      "\\usepackage{fontspec}
\\setmainfont{TH-Khaai-TP0}[Path=/home/tomsima/.local/share/fonts/, UprightFont=*, Extension=.ttf]")

;; Use latexmk for building
(setq org-latex-pdf-process
      '("latexmk -xelatex -interaction=nonstopmode -output-directory=%o %f"))


;; -----------------------------------------------------------------MODE LINE

(run-at-time t 60 #'force-mode-line-update t)

(defvar my/xah-fly-command-mode t)

(add-hook 'xah-fly-command-mode-activate-hook
          (lambda ()
            (setq my/xah-fly-command-mode t)
            (force-mode-line-update t)))

(add-hook 'xah-fly-insert-mode-activate-hook
          (lambda ()
            (setq my/xah-fly-command-mode nil)
            (force-mode-line-update t)))

(defun my-xah-fly-mode-indicator ()
  (when (mode-line-window-selected-p)
    (if my/xah-fly-command-mode
        (propertize
         " ^ "
         'face '(:background "firebrick"
                 :foreground "black"
                 :weight bold))
      (propertize
       " > "
       'face '(:background "gray68"
               :foreground "black"
               :weight bold)))))


(setq-default mode-line-format
	      '(
		(:eval
		 (if buffer-read-only
		     (propertize
		      " 🗝️ "
		      'face
		      (list :foreground "000000"))
		   (propertize
		    " ⬤ "
		    'face
		    (list :foreground
			  (if (buffer-modified-p)
			      "tomato"
			    "#2e8b57")))))
		;; (:eval
		;;  (unless (derived-mode-p 'pdf-view-mode)
		;;    (my-xah-fly-mode-indicator)))
		(:eval
		 (let* ((name (buffer-name))
			(ext  (file-name-extension name))
			(base (if ext
				  (file-name-sans-extension name)
				name))
			(max 30))
		   (propertize
		    (concat " "
			    (if (> (length base) max)
				(concat (substring base 0 max)
					"[…]"
					(when ext (concat "." ext)))
			      name)
			    " ")
		    ;; 'face (if (mode-line-window-selected-p)
		    ;; 	      'font-lock-function-name-face
		    ;; 	    'font-lock-string-face)
		    'help-echo (buffer-file-name)
		    )))

		(:eval (my/pdf-progress-bar))
		
		;; PDF page info
		(:eval
		 (when (derived-mode-p 'pdf-view-mode)
		   (format " P%d/%d "
			   (pdf-view-current-page)
			   (pdf-cache-number-of-pages))))
		
		" %p "

		(:eval
		 (unless (derived-mode-p 'pdf-view-mode)
		   (format " L%d " (line-number-at-pos))))

		(:eval (format " (%s) " (format-mode-line mode-name)))

		mode-line-format-right-align

		;; (:eval (when (and (boundp 'org-timer-mode-line-string)
		;; 		  org-timer-mode-line-string)
		;; 	 (concat " " org-timer-mode-line-string)))

		(:eval (format-time-string " %H:%M  "))
		))

;; this variable allows the modeline to change the colour of the progress bar caret to red when xah command mode is active
(defvar my/xah-fly-command-mode nil)
(add-hook 'xah-fly-command-mode-activate-hook
          (lambda ()
            (setq my/xah-fly-command-mode t)
            (force-mode-line-update t)))

(add-hook 'xah-fly-insert-mode-activate-hook
          (lambda ()
            (setq my/xah-fly-command-mode nil)
            (force-mode-line-update t)))



(defun my/pdf-progress-bar ()
  (when (derived-mode-p 'pdf-view-mode)
    (let* ((current (pdf-view-current-page))
           (total   (pdf-cache-number-of-pages))
           (width   30)
           (ratio   (/ (float current) total))
           (pos     (floor (* (- width 1) ratio))))
      (concat
       " "
       (propertize (make-string pos ?▓) 'face '(:foreground "#666666"))
       ;;       (propertize "█" 'face '(:foreground "#c2c2b0"))
       (propertize "█"
		   'face
		   `(:foreground
		     ,(if my/xah-fly-command-mode
			  "#cc2222"
			"#c2c2b0"))) 
       (propertize (make-string (- width 1 pos) ?░) 'face '(:foreground "#666666"))
       " "))))



;;--------------------------------------------------------------------CURSOR-CARET

;;(setq-default cursor-type 'hollow)
;;(setq-default cursor-type 'box)
;;(setq-default cursor-type '(bar . 4))
(setq-default blink-cursor-mode nil)
;;(set-cursor-color "grey")
(setq-default cursor-in-non-selected-windows nil)

;;---------------------------------------------------------------------CHINESE

;;(set-fontset-font t 'han (font-spec :family "AR PL UKai TW"))
(set-fontset-font t 'han (font-spec :family "TH-Khaai-TP0"))
(set-fontset-font t 'hangul (font-spec :family "TH-Khaai-TP0") nil 'prepend)

(defface han-characters
  '((t :family "TH-Khaai-TP0"))
  "Face for Han characters.")

(defvar-local my-han-scale-cookie nil)
(defvar-local my-han-scale-amount 0)

(defun my-adjust-han-scale (increment)
  "Adjust Han character size by INCREMENT."
  (setq my-han-scale-amount (+ my-han-scale-amount increment))
  
  (when my-han-scale-cookie
    (face-remap-remove-relative my-han-scale-cookie))
  
  (let ((scale (expt text-scale-mode-step my-han-scale-amount)))
    (setq my-han-scale-cookie
          (face-remap-add-relative 'han-characters :height scale))
    (message "汉字%+d" my-han-scale-amount)))

;; (defun my-fontify-han-characters (limit)
;;   "Fontify CJK Unified Ideographs, Hiragana, Katakana, and Hangul."
;;   (while (re-search-forward
;;           "[\u4E00-\u9FFF\u3400-\u4DBF\uF900-\uFAFF\u3000-\u303F\uFF00-\uFFEF\u3040-\u309F\u30A0-\u30FF\u31F0-\u31FF\uAC00-\uD7A3\u1100-\u11FF\u3130-\u318F\uA960-\uA97F\uD7B0-\uD7FF\u3100-\u312F\u31A0\u31BF\u02C7\u02C9\u02CA\u02CB\u02D9]+" limit t)
;;     (let ((start (match-beginning 0))
;;           (end (match-end 0)))
;;       (let ((existing-face (get-text-property start 'face)))
;;         (put-text-property
;;          start end 'face
;;          (cond
;;           ((null existing-face) 'han-characters)
;;           ((listp existing-face)
;;            (append existing-face '(han-characters)))
;;           (t
;;            (list existing-face 'han-characters)))))))
;;   nil)

(defun my-fontify-han-characters (limit)
  "Fontify CJK Unified Ideographs (incl. supplementary planes), Hiragana, Katakana, Hangul, and Zhuyin."
  (while (re-search-forward
          "[\u4E00-\u9FFF\u3400-\u4DBF\uF900-\uFAFF\u3000-\u303F\uFF00-\uFFEF\u3040-\u309F\u30A0-\u30FF\u31F0-\u31FF\uAC00-\uD7A3\u1100-\u11FF\u3130-\u318F\uA960-\uA97F\uD7B0-\uD7FF\u3100-\u312F\u31A0-\u31BF\u02C7\u02C9\u02CA\u02CB\u02D9\U00020000-\U0002A6DF\U0002A700-\U0002B73F\U0002B740-\U0002B81F\U0002B820-\U0002CEAF\U0002CEB0-\U0002EBEF\U0002F800-\U0002FA1F\U00030000-\U0003134F\U00031350-\U000323AF]+" limit t)
    (let ((start (match-beginning 0))
          (end (match-end 0)))
      (let ((existing-face (get-text-property start 'face)))
        (put-text-property
         start end 'face
         (cond
          ((null existing-face) 'han-characters)
          ((listp existing-face)
           (append existing-face '(han-characters)))
          (t
           (list existing-face 'han-characters)))))))
  nil)

(defun my-enable-han-fontification ()
  "Enable Han character fontification in current buffer."
  (font-lock-add-keywords nil '((my-fontify-han-characters)) t)
  (font-lock-fontify-buffer))

(add-hook 'text-mode-hook 'my-enable-han-fontification)
(add-hook 'org-mode-hook 'my-enable-han-fontification)

;; (global-set-key (kbd "C-=") (lambda () (interactive) (my-adjust-han-scale 1)))
;; (global-set-key (kbd "C--") (lambda () (interactive) (my-adjust-han-scale -1)))

(defvar my-han-default-scale 1)

(defun my-apply-default-han-scale ()
  (setq my-han-scale-amount my-han-default-scale)
  (let ((scale (expt text-scale-mode-step my-han-scale-amount)))
    (setq my-han-scale-cookie
          (face-remap-add-relative 'han-characters :height scale))))

(defun my-enable-han-fontification ()
  "Enable Han character fontification in current buffer."
  (font-lock-add-keywords nil '((my-fontify-han-characters)) t)
  (font-lock-fontify-buffer)
  (my-apply-default-han-scale))

(add-hook 'text-mode-hook #'visual-line-mode)
(setq word-wrap-by-category t)

;;-----------------------------------------------------------------MINIBUFFER

(unless (package-installed-p 'ivy)
  (package-install 'ivy))

(unless (package-installed-p 'swiper)
  (package-install 'swiper))

(use-package swiper
  :ensure t
  :bind (("C-M-f" . swiper)))

(use-package ivy
  :diminish
  :bind (:map ivy-minibuffer-map
	 ("TAB" . ivy-alt-done)
	 ("RET" . ivy-immediate-done))
  :custom
  (ivy-height 20)
  :init
  (ivy-mode 1))

;; ------------------------------------------------------------------SUDO EDIT

(defun sudo-edit (&optional arg)
  "Edit currently visited file as root."
  (interactive "P")
  (if (or arg (not buffer-file-name))
      (find-file (concat "/sudo:root@localhost:" (read-file-name "File: ")))
    (find-file (concat "/sudo:root@localhost:" buffer-file-name))))

;;now you can call M-x sudo-edit on currently active buffer
(global-set-key (kbd "C-c C-s") 'sudo-edit) 


;; ----------------------------------------------------------WINDOW MANAGEMENT

;; a small package to flash selected window when ctrl+tabbing
;; (use-package winpulse
;;   :vc (:url "https://github.com/xenodium/winpulse" :rev :newest)
;;   :config
;;   (winpulse-mode +1))

(defun org-headers-no-toc ()
  (interactive)
  (save-excursion
    (goto-char (point-min))
    (insert "#+SETUPFILE: ~/Documents/thinkout/latex-headers-no-toc.org\n")))

(defun org-headers-html-no-toc ()
  (interactive)
  (save-excursion
    (goto-char (point-min))
    (insert "#+SETUPFILE: ~/Documents/work-university/UG/ADMIN/moodle-docs-html-header.org\n")))

(defun org-headers-toc ()
  (interactive)
  (save-excursion
    (goto-char (point-min))
    (insert "#+SETUPFILE: ~/Documents/thinkout/latex-headers.org\n")))

(defun org-headers-html-toc ()
  (interactive)
  (save-excursion
    (goto-char (point-min))
    (insert "#+SETUPFILE: ~/Documents/work-university/UG/ADMIN/curriculum-html-header.org\n")))

;; hides the headers, switch to text mode to edit
;;(setq org-hidden-keywords '(title subtitle author date))

(defun toggle-text-org-mode ()
  "Toggle between text-mode and org-mode."
  (interactive)
  (cond
   ((derived-mode-p 'org-mode)
    (text-mode))
   ((derived-mode-p 'text-mode)
    (org-mode))
   (t
    (text-mode))))

(global-set-key (kbd "C-S-o") #'toggle-text-org-mode)

;; forcing L-R window split over default top-bottom
;; (setq split-height-threshold nil)
;; (setq split-width-threshold 0)

;; for typing in pinyin, hit C-\ and it will be defaulted to pinyin
(setq default-input-method "chinese-sisheng")

(defun my/ivy-switch-org-buffer ()
  "Switch to an org-mode buffer using ivy, excluding scratch and hidden buffers."
  (interactive)
  (let ((org-buffers (seq-filter (lambda (buf)
                                   (with-current-buffer buf
                                     (and (derived-mode-p 'org-mode)
                                          (not (string-match-p "^[ ]\\|\\*scratch\\*\\|editor-macros\\.org\\|birthday\\.org\\|life\\.org\\|work\\.org\\|\\*字典\\*\\|\\*辭典\\*"
                                                               (buffer-name buf))))))
                                 (buffer-list))))
    (ivy-read "org buffers: "
              (mapcar (lambda (buf)
                        (cons (file-name-base (buffer-name buf)) buf))
                      org-buffers)
              :action (lambda (x) (switch-to-buffer (cdr x)))
              :caller 'my/ivy-switch-org-buffer)))

(global-set-key (kbd "C-b") #'ivy-switch-buffer)

(setq bookmark-set-fringe-mark nil)

;; to use these shortcuts, you must be in xah-insert-mode
(use-package pdf-tools
  :defer t
  :commands (pdf-loader-install)
  :mode "\\.pdf\\'"
  :bind (:map pdf-view-mode-map
	      ("C-=" . pdf-view-enlarge)
	      ("C--" . pdf-view-shrink)
	      ("a"   . pdf-view-fit-page-to-window)
	      ("z"   . pdf-view-fit-width-to-window)
	      ("c"   . pdf-view-midnight-minor-mode)
	      ("p"   . pdf-view-goto-page)
	      ("j"   . bookmark-jump)
	      ("b"   . bookmark-set)
	      ("<prior>" . pdf-view-scroll-down-or-previous-page)
	      ("<next>"  . pdf-view-scroll-up-or-next-page)
	      ("<home>"  . pdf-view-previous-page-command)
	      ("<end>"   . pdf-view-next-page-command))
  :init (pdf-loader-install)
  :config
  (add-to-list 'revert-without-query ".pdf")
  (add-hook 'pdf-view-mode-hook #'pdf-view-midnight-minor-mode))


(defun org-toggle-invert-text ()
  "Toggle inverted text/background colours in org-mode buffer, leaving markup faces untouched."
  (interactive)
  (if (bound-and-true-p org-invert--cookie)
      (progn
        (face-remap-remove-relative org-invert--cookie)
        (setq-local org-invert--cookie nil))
    (setq-local org-invert--cookie
                (face-remap-add-relative 'default
                                         :foreground (face-background 'default)
                                         :background "#ffffff"))))

(with-eval-after-load 'org
  (define-key org-mode-map (kbd "C-c c") #'org-toggle-invert-text))

;; setting up org-agenda for academic calendar weeks
(defun org-week-to-class-week (week)
  (1+ (mod (+ week 13 -1) 52)))

(advice-add 'org-days-to-iso-week :filter-return 
            #'org-week-to-class-week)

;; abbreviations set for org-mode (see org-mode section for the hook)
(setq abbrev-file-name "~/.emacs.d/abbrev-defs")
(setq save-abbrevs 'silently)

;; (defun my/org-insert-link-file ()
;;   (interactive)
;;   (minibuffer-with-setup-hook
;;       (lambda () (insert "file:"))
;;     (call-interactively #'org-insert-link)))

;;------------------------------------------------------------------------------------------XAH FLY KEYS

;; this is Xah's incredibly quick and ergonomic way of navigating emacs. it is pretty difficult to learn
;; to activate command mode, press ESC, to activate input mode. press f
;; in command mode, SPACE is the leader key for all other commands
;; to list all commands, press SPACE C-h

;;(setq xah-fly-command-mode-cursor-color nil)
(setq xah-fly-command-mode-hl-line nil)
(require 'xah-fly-keys)
(xah-fly-keys-set-layout "qwerty")
(xah-fly-keys 1)
(with-eval-after-load 'xah-fly-keys
  (define-key xah-fly-command-map (kbd "q") 'keyboard-escape-quit)
  (define-key xah-fly-command-map (kbd "w") 'delete-window)
  (define-key xah-fly-command-map (kbd "f") 'find-file)
  (define-key xah-fly-command-map (kbd "SPC f")
  (lambda ()
    (interactive)
    (find-file "~/.emacs.d/init.el")))
  (define-key xah-fly-command-map (kbd "#") 'execute-extended-command)
  (define-key xah-fly-command-map (kbd "z") 'undo)'ivy-switch-buffer
  (define-key xah-fly-command-map (kbd ",") 'previous-buffer)
  (define-key xah-fly-command-map (kbd ".") 'next-buffer)
  (define-key xah-fly-command-map (kbd "b") 'my/ivy-switch-org-buffer)
  (define-key xah-fly-insert-map (kbd "<escape>") 'xah-fly-command-mode-activate)
  (define-key xah-fly-command-map (kbd "RET") 'xah-fly-insert-mode-activate)
  (define-key xah-fly-insert-map (kbd "<C-tab>") 'other-window)
  (define-key xah-fly-command-map (kbd "a") 'mark-whole-buffer)
  (define-key xah-fly-command-map (kbd "s") 'save-buffer)
  ;; (define-key xah-fly-command-map (kbd "'") 'enlarge-window-horizontally)
  ;; (define-key xah-fly-command-map (kbd ";") 'shrink-window-horizontally)
  (define-key xah-fly-command-map (kbd ";") 'my/enlarge-window-horizontally)
  (define-key xah-fly-command-map (kbd "'") 'my/shrink-window-horizontally)
  ;;(define-key xah-fly-command-map (kbd "1") 'delete-other-windows)
  (define-key xah-fly-command-map (kbd "1") (lambda () (interactive) (switch-to-buffer "*scratch*") (delete-other-windows)))
  (define-key xah-fly-command-map (kbd "SPC k") 'kill-current-buffer)
  (define-key xah-fly-command-map (kbd "/") 'xah-next-window-or-frame)
  (define-key xah-fly-command-map (kbd ">") (lambda () (interactive)
					      (with-selected-window
						  (other-window-for-scrolling)
						(next-buffer))))
  (define-key xah-fly-command-map (kbd "<") (lambda () (interactive)
					      (with-selected-window
						  (other-window-for-scrolling)
						(previous-buffer))))
  (define-key xah-fly-command-map (kbd "l") 'read-only-mode)
  ;; (define-key xah-fly-command-map (kbd "SPC a") 'org-agenda-list)
  ;; (define-key xah-fly-command-map (kbd "SPC t") 'org-todo-list)
  (define-key xah-fly-command-map (kbd "t") 'org-todo)
  ;; (define-key xah-fly-command-map (kbd "SPC o") 'org-open-at-point)
  (define-key xah-fly-command-map (kbd "SPC <left>") #'winner-undo)
  (define-key xah-fly-command-map (kbd "2") #'winner-undo)  
  (define-key xah-fly-command-map (kbd "SPC <right>") #'winner-redo)
  (define-key xah-fly-command-map (kbd "SPC <prior>") #'isearch-backward)
  (define-key xah-fly-command-map (kbd "SPC <next>") #'isearch-forward)
  (define-key xah-fly-command-map (kbd "8") #'toggle-text-org-mode)
  (define-key xah-fly-command-map (kbd "m") #'cua-set-mark)
  (define-key xah-fly-command-map (kbd "SPC l") 'org-store-link)
  (define-key xah-fly-command-map (kbd "SPC i") 'org-insert-link)
  (define-key xah-fly-command-map (kbd "@") 'org-cite-insert)
  ;; (define-key xah-fly-command-map (kbd "SPC m")
  ;; 	      (lambda ()
  ;; 		(interactive)
  ;; 		(let ((org-agenda-skip-function
  ;; 		       (lambda ()
  ;; 			 (let ((scheduled (org-entry-get nil "SCHEDULED")))
  ;; 			   (when (and scheduled
  ;; 				      (time-less-p (current-time)
  ;; 						   (org-time-string-to-time scheduled)))
  ;; 			     (org-end-of-subtree t))))))
  ;; 		  (org-tags-view nil "marking"))))
  (define-key xah-fly-command-map (kbd "SPC <home>") 'kill-whole-line)
  (define-key xah-fly-command-map (kbd "SPC w") 'my/org-writing-mode)
  (define-key xah-fly-command-map (kbd "p") 'org-timer-show-remaining-time)
  (define-key xah-fly-command-map (kbd "SPC p") 'org-timer-set-timer)
  (define-key xah-fly-command-map (kbd "d") 'my-chinese-lookup)
  (define-key xah-fly-command-map (kbd "h") 'phonetic-lookup)
  (define-key xah-fly-command-map (kbd "H") 'phonetic-lookup-prompt)
  (define-key xah-fly-command-map (kbd "C") 'my-cedict-search-by-pinyin)
  (define-key xah-fly-command-map (kbd "SPC c") 'cangjie-lookup-char)
  (define-key xah-fly-insert-map (kbd "C-=")
	      (lambda () (interactive) (my-adjust-han-scale 1)))
  (define-key xah-fly-insert-map (kbd "C--")
	      (lambda () (interactive) (my-adjust-han-scale -1)))
  (define-key xah-fly-command-map (kbd "=") 'text-scale-increase)
  (define-key xah-fly-command-map (kbd "-") 'text-scale-decrease)
  (define-key xah-fly-command-map (kbd "g") 'keyboard-quit)
  (define-key xah-fly-command-map (kbd "n") 'xah-new-empty-buffer)
  (define-key xah-fly-command-map (kbd "r") 'recentf-open)
  (define-key xah-fly-command-map (kbd "SPC r") 'replace-string)
  (define-key xah-fly-command-map (kbd "SPC a") 'xah-select-block))


(defvar my-org-map
  (let ((map (make-sparse-keymap)))
    (define-key map (kbd "o") #'org-open-at-point)
    (define-key map (kbd "a") #'org-agenda-list)
    (define-key map (kbd "t") #'org-todo-list)
    (define-key map (kbd "c") #'org-capture)
    (define-key map (kbd "l") #'org-store-link)
    (define-key map (kbd "i") #'org-insert-link)
    (define-key map (kbd "m") #'org-marking-list)
    (define-key map (kbd "h") #'org-headers)
    (define-key map (kbd "n") #'org-capture-note)
    (define-key map (kbd "z") #'org-capture-zidian-note)
    (define-key map (kbd "d") #'my-cedict-add-entry)
    (define-key map (kbd "s") #'org-open-link-below)
    (define-key map (kbd "p") #'org-toggle-inline-images)
    (define-key map (kbd "r") #'org-toggle-invert-text)
    (define-key map (kbd "f") #'org-capture-finalize)
    map))
(define-key xah-fly-command-map (kbd "o") my-org-map)

;; (defun org-marking-list ()
;;   (interactive)
;;   (let ((org-agenda-skip-function
;;          (lambda ()
;;            (let ((scheduled (org-entry-get nil "SCHEDULED")))
;;              (when (and scheduled
;;                         (time-less-p
;;                          (current-time)
;;                          (org-time-string-to-time scheduled)))
;;                (org-end-of-subtree t))))))
;;     (org-tags-view nil "marking")))

(defun org-marking-list ()
  (  (let ((org-agenda-skip-function
         (lambda ()
           (let ((scheduled (org-entry-get nil "SCHEDULED")))
             (or
              ;; skip DONE items
              (and (member (org-get-todo-state) '("DONE" "CANCELLED"))
                   (org-end-of-subtree t))
              ;; skip future-scheduled
              (and scheduled
                   (time-less-p (current-time)
                                (org-time-string-to-time scheduled))
                   (org-end-of-subtree t)))))))
    (org-tags-view nil "marking")))

(with-eval-after-load 'xah-fly-keys
  (defun my/split-window-right-scratch ()
    "Split window right and show *scratch* in the new window."
    (interactive)
    (split-window-right)
    (other-window 1)
    (switch-to-buffer "*scratch*"))

  (define-key xah-fly-command-map (kbd "SPC =") #'my/split-window-right-scratch))

(with-eval-after-load 'xah-fly-keys
  (defun my/split-window-below-scratch ()
    (interactive)
    (split-window-below)
    (other-window 1)
    (switch-to-buffer "*scratch*"))

  (define-key xah-fly-command-map (kbd "SPC -") #'my/split-window-below-scratch))

(setq shift-select-mode t)

(with-eval-after-load 'isearch
  (define-key isearch-mode-map (kbd "<up>") #'isearch-repeat-backward)
  (define-key isearch-mode-map (kbd "<down>") #'isearch-repeat-forward)

  (define-key minibuffer-local-isearch-map (kbd "<up>") #'isearch-repeat-backward)
  (define-key minibuffer-local-isearch-map (kbd "<down>") #'isearch-repeat-forward))

(setq org-latex-image-default-width nil)

;; (with-eval-after-load 'org
;;   (setf (alist-get 'file org-link-frame-setup)
;;         (lambda (path)
;;           (let ((win
;;                  (display-buffer
;;                   (find-file-noselect path)
;;                   `(display-buffer-in-direction
;;                     (direction . below)
;;                     (window . ,(selected-window))
;;                     (window-height . 0.4)))))
;;             (select-window win)))))

(defvar my-org-link-custom-p nil
  "Tracks whether the custom split-window link behavior is active.")

(defun org-open-link-below ()
  "Toggle between opening Org links in a 40% bottom split or the default behavior."
  (interactive)
  (require 'org)
  (if my-org-link-custom-p
      ;; Revert to default behavior
      (setf (alist-get 'file org-link-frame-setup) 'find-file-other-window)
    ;; Apply your custom split behavior
    (setf (alist-get 'file org-link-frame-setup)
          (lambda (path)
            (let ((win
                   (display-buffer
                    (find-file-noselect path)
                    `(display-buffer-in-direction
                      (direction . below)
                      (window . ,(selected-window))
                      (window-height . 0.4)))))
              (select-window win)))))
  
  ;; Update state and notify user
  (setq my-org-link-custom-p (not my-org-link-custom-p))
  (message "Org link behavior: %s" 
           (if my-org-link-custom-p "split below" "other window")))

(add-hook 'org-agenda-mode-hook
          (lambda ()
            (setq-local global-hl-line-mode nil)
            (hl-line-mode -1)))

(with-eval-after-load 'org-timer
  (defun org-timer-show-remaining-time ()
    "Display the remaining time before the timer ends."
    (interactive)
    (message
     (if (not org-timer-countdown-timer)
         "No timer set"
       (let ((secs (org-time-convert-to-integer
                    (time-subtract (timer--time org-timer-countdown-timer) nil))))
         (format-seconds
          (if (< secs 60)
              "%s seconds remaining"
            "%m minutes remaining")
          secs))))))

;; this filters out all *asterisked* buffers from the ivy-switch-buffer list except for *scratch*
;; (setq ivy-ignore-buffers
;;       (list
;;        (lambda (name)
;;          (and (string-prefix-p "*" name)
;;               (not (string= name "*scratch*"))))))

(defun my/enlarge-window-horizontally ()
  (interactive)
  (enlarge-window-horizontally 25))

(defun my/shrink-window-horizontally ()
  (interactive)
  (shrink-window-horizontally 25))

(add-to-list 'load-path "~/.emacs.d/lisp")
(require 'tongzhuo)

(defun xah-select-current-line-or-block ()
  (interactive)
  (let ((xp (point)))
    (if (save-excursion
          (or (and (forward-line -1) (looking-at "[ \t]*$"))
              (and (goto-char xp) (forward-line 1) (looking-at "[ \t]*$"))))
        ;; adjacent blank line found: select the block
        (let (xbeg xend)
          (goto-char xp)
          (setq xbeg (if (re-search-backward "\n[ \t]*\n+" nil 1)
                         (match-end 0) (point-min)))
          (goto-char xp)
          (setq xend (if (re-search-forward "\n[ \t]*\n+" nil 1)
                         (match-beginning 0) (point-max)))
          (goto-char xbeg)
          (push-mark xend nil t))
      ;; no blank lines: select just the line
      (beginning-of-line)
      (push-mark (line-end-position) nil t))))

;; replaces the full file path from the save file minibuffer message
(advice-add 'basic-save-buffer :after
  (lambda (&rest _)
    (message "💾 saved!")))

(setq org-export-with-smart-quotes t)

;; the following code displays contents of a link in the minibuffer instead of the path to the link
(defun my/org-heading-first-line (file search-option)
  "Return the first non-blank line under the heading found by
SEARCH-OPTION in FILE, or nil if it can't be found."
  (when-let ((buf (ignore-errors (find-file-noselect file))))
    (with-current-buffer buf
      (org-with-wide-buffer
       (when (ignore-errors (org-link-search search-option) t)
         (org-back-to-heading t)
         ;; skip past planning line + property/logbook drawers
         (org-end-of-meta-data t)
         (let ((limit (save-excursion (or (outline-next-heading) (point-max)))))
           (skip-chars-forward " \t\n" limit)
           (when (< (point) limit)
             (buffer-substring-no-properties (point) (line-end-position)))))))))

(defun my/org-file-link-help-echo (_window object position)
  "Tooltip for file links: first line of target heading if there's
a search option, otherwise fall back to the raw link."
  (with-current-buffer object
    (save-excursion
      (goto-char position)
      (let* ((context (org-element-context))
             (raw-link (org-element-property :raw-link context))
             (path (org-element-property :path context))
             (search-option (org-element-property :search-option context)))
        (or (when (and path search-option (string-match-p "\\.org\\'" path))
              (my/org-heading-first-line (expand-file-name path) search-option))
            (format "LINK: %s" raw-link))))))

(with-eval-after-load 'ol
  (org-link-set-parameters "file" :help-echo #'my/org-file-link-help-echo))

(defun my/propertize-han (str &optional height)
  "Return STR with a larger face applied only to Han characters."
  (setq height (or height 1.6))
  (let ((result (copy-sequence str)))
    (dotimes (i (length result))
      (when (eq (aref char-script-table (aref result i)) 'han)
        (put-text-property i (1+ i) 'face (list :height height) result)))
    result))

(defun my/scale-help-echo (orig-fn help)
  "Enlarge only Han characters in HELP before ORIG-FN displays it."
  (if (stringp help)
      (funcall orig-fn (my/propertize-han help))
    (funcall orig-fn help)))

(advice-add 'tooltip-show-help-non-mode :around #'my/scale-help-echo)

;;------------------------------------------------------------------------------org-capture-note

;; CHANGE THIS FILE PATH TO THE NOTES FILE FOR YOUR CURRENT BOOK
(defvar my/book-notes-file "~/Documents/thinkout/book-notes/book-notes-luo-guanzhong-sanguo-yanyi.org"
  "Path to the book notes file.")

(defvar my/org-capture-note-source nil
  "Plist holding source buffer/region info for an in-progress org-capture-note.")

(defun org-capture-note ()
  "Capture a note on the selected term (or term at point) into the
book notes file, then replace the term with a link to the new heading."
  (interactive)
  (let* ((use-region (use-region-p))
         (beg (if use-region (region-beginning) (point)))
         (end (if use-region (region-end) (point)))
         (term (if use-region
                   (buffer-substring-no-properties beg end)
                 (read-string "Term: "))))
    (setq my/org-capture-note-source
          (list :buffer (current-buffer)
                :beg (copy-marker beg)
                :end (copy-marker end)
                :term term))
    (org-capture nil "n")))

(defun my/org-capture-note-link-back ()
  "After a `org-capture-note' capture finishes, link the term back to it."
  (if org-note-abort
      (setq my/org-capture-note-source nil)
    (when my/org-capture-note-source
      (let ((buf  (plist-get my/org-capture-note-source :buffer))
            (beg  (plist-get my/org-capture-note-source :beg))
            (end  (plist-get my/org-capture-note-source :end))
            (term (plist-get my/org-capture-note-source :term)))
        (when (buffer-live-p buf)
          (with-current-buffer buf
            (save-excursion
              (delete-region beg end)
              (goto-char beg)
              (insert (format "[[file:%s::*%s][%s]]"
                               (abbreviate-file-name my/book-notes-file)
                               term term))))))
      (setq my/org-capture-note-source nil))))

(add-hook 'org-capture-after-finalize-hook #'my/org-capture-note-link-back)

(add-to-list 'org-capture-templates
             '("n" "reading notes" entry
               (file my/book-notes-file)
               "* %(plist-get my/org-capture-note-source :term)\n%?"))

;;----------------------------------------dictionary notes org capture

(defvar my/org-capture-zidian-term nil
  "Term for the in-progress zidian-notes capture, set by `org-capture-zidian-note'.")

(defun org-capture-zidian-note ()
  "Capture a note on the selected character/term into `phonetic-notes-file'."
  (interactive)
  (let* ((use-region (use-region-p))
         (term (if use-region
                   (buffer-substring-no-properties (region-beginning) (region-end))
                 (read-string "Character/term: "))))
    (setq my/org-capture-zidian-term term)
    (org-capture nil "z")))

;; NEW: target function that finds-or-creates the heading
(defun my/org-capture-zidian-target ()
  "Move point to the end of the existing `* term` entry in
`phonetic-notes-file', or create a new heading if none exists."
  (set-buffer (org-capture-target-buffer phonetic-notes-file))
  (widen)
  (goto-char (point-min))
  (let ((term my/org-capture-zidian-term))
    (if (re-search-forward (format "^\\* %s[ \t]*$" (regexp-quote term)) nil t)
        (progn
          (org-end-of-subtree t t)
          (unless (bolp) (insert "\n")))
      (goto-char (point-max))
      (unless (or (bobp) (bolp)) (insert "\n"))
      (insert (format "* %s\n" term)))))

(add-to-list 'org-capture-templates
             '("z" "zidian notes" plain
               (function my/org-capture-zidian-target)
               "%?"))

(global-set-key (kbd "C-c z") #'org-capture-zidian-note)

;; cant write org-captures if everything is set to read-only!
;;(add-hook 'find-file-hook #'read-only-mode)

(add-hook 'xah-fly-command-mode-activate-hook
          (lambda ()
            (setq-default cursor-type 'box)
            (set-cursor-color "tomato")))

(add-hook 'xah-fly-insert-mode-activate-hook
          (lambda ()
            (setq-default cursor-type '(bar . 2))
            (set-cursor-color "#f8f8f2")))

(setq-default cursor-type 'box)
(set-cursor-color "tomato")

;;---------------------------------------------------------------------NO TYPING IN COMMAND MODE

(defvar my/typing-commands
  '(self-insert-command
    org-self-insert-command
    org-return-and-maybe-indent
    org-return
    newline
    newline-and-indent
    electric-newline-and-maybe-indent
    delete-backward-char
    org-delete-backward-char
    backward-delete-char-untabify
    delete-char
    org-delete-char
    paredit-backslash
    paredit-open-round
    paredit-close-round
    paredit-doublequote
    paredit-semicolon
    paredit-backward-delete
    paredit-forward-delete
    cua-paste
    yank
    insert-char
    quoted-insert
    org-cycle
    indent-for-tab-command)
  "Commands that type or delete text, blocked in xah command mode.")

(defun my/block-typing ()
  "Cancel text-typing commands while xah-fly-keys is in command mode."
  (when (and my/xah-fly-command-mode
             (not (minibufferp))
             (memq this-command my/typing-commands))
    (setq this-command #'ignore)))

(add-hook 'pre-command-hook #'my/block-typing)

;; belt and braces: remap plain typing to nothing in the command map
(with-eval-after-load 'xah-fly-keys
  (define-key xah-fly-command-map [remap self-insert-command] #'ignore))

;; your backtick -> * binding is a lambda, so the hook can't recognise it
(with-eval-after-load 'org
  (define-key org-mode-map (kbd "`")
    (lambda () (interactive)
      (unless my/xah-fly-command-mode (insert "*")))))

(defun my-xah-copy-message (&rest _)
  "Display a message after copying with xah-copy-line-or-region."
  (message "Copied to clipboard"))

(advice-add 'xah-copy-line-or-region :after #'my-xah-copy-message)
