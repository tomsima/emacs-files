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

;; (add-hook 'emacs-startup-hook
;;           (lambda ()
;;             (find-file-noselect "~/.emacs.d/jump-to.org")))

;; when launched with a file (e.g. from the file manager), show only that file
(add-hook 'window-setup-hook
          (lambda ()
            (when (cdr (window-list))
              (let ((win (seq-find (lambda (w) (buffer-file-name (window-buffer w)))
                                   (window-list))))
                (when win
                  (select-window win)
                  (delete-other-windows))))))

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
(setq recentf-max-saved-items 6
      recentf-max-menu-items 6)
(recentf-mode 1)
(recentf-cleanup)

;; opens emacs fullscreen. to open maximised change `fullboth` to `maximized`
(add-to-list 'default-frame-alist '(fullscreen . fullboth))

(setq whitespace-style '(face spaces space-mark))
(setq word-wrap t)
(setq-default line-spacing 0)
(setq-default line-break-mode t)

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
 '(org-verbatim ((t (:foreground "goldenrod"))))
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

(setq org-tag-alist '(("marking" . ?m)))

(setq org-startup-with-inline-images t)

;; change depth number to change how much you can see by default and how many levels cycle with shift+tab
;; (defun my-org-depth () (org-content 4))
;; (add-hook 'org-mode-hook 'my-org-depth)

(winner-mode 1)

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

;; when inserting a link to an org file, pre-fill the "Description:" prompt
;; with the file's first level-1 heading (edit it, or clear it for a bare link).
;; stored links (C-c l) keep their own description as before.
(defun my/org-first-level-1-heading (file)
  "Return the text of the first level-1 heading in org FILE, or nil.
Uses unsaved edits if FILE is open; never visits the file."
  (when (file-readable-p file)
    (let ((visiting (find-buffer-visiting file)))
      (with-temp-buffer
        (if visiting
            (insert (with-current-buffer visiting
                      (save-restriction
                        (widen)
                        (buffer-substring-no-properties (point-min) (point-max)))))
          (insert-file-contents file))
        (let ((org-startup-with-inline-images nil)
              (org-startup-with-latex-preview nil))
          (delay-mode-hooks (org-mode)))
        (goto-char (point-min))
        (when (re-search-forward "^\\* " nil t)
          ;; drop tags, TODO keyword, priority and COMMENT
          (let ((h (org-get-heading t t t t)))
            (and h (substring-no-properties h))))))))

(defun my/org-link-description-from-heading (link desc)
  "Default description for `org-insert-link'.
Keep DESC if there is one; for file: links to .org files, use the
file's first level-1 heading."
  (or (and desc (not (string-empty-p desc)) desc)
      (when (string-match "\\`file:\\(.+?\\.org\\)\\(?:::.*\\)?\\'" link)
        (my/org-first-level-1-heading
         (expand-file-name (match-string 1 link))))
      desc))

(setq org-link-make-description-function #'my/org-link-description-from-heading)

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

;; pixel-accurate table alignment (works with proportional / mixed CJK fonts)
(use-package valign
  :ensure t
  :hook (org-mode . valign-mode)
  :config
  (setq valign-fancy-bar t))   ; optional: draws solid vertical bars; remove if you dislike it

;; ----------------------------------------------------------------ORG PRESENT

(require 'org)

;;; Dependencies --------------------------------------------------------

(unless (package-installed-p 'visual-fill-column)
  (package-install 'visual-fill-column))

;;; Variables -----------------------------------------------------------

(defvar my/fixed-width-font "Liberation Mono"
  "The font to use for monospaced (fixed width) text.")

(defvar my/variable-width-font "Ubuntu Sans"
  "The font to use for variable-pitch (document) text.")

(defvar my/org-present-text-width nil
  "Text column width while presenting.
nil means use `fill-column', which is what the original setup effectively did.
Try 60-90 to taste; with the enlarged font, a value that is too big leaves no
room for margins and the text ends up flush left.")

(defvar-local my/org-present-cursor-hidden nil
  "Non-nil when the cursor is currently hidden in this org-present buffer.")

;;; Start / end of presentation -----------------------------------------

;; How this works: nothing global is changed. Fonts are swapped with
;; buffer-local face remaps (the same mechanism as text-scale and
;; variable-pitch-mode), and every buffer/frame setting that gets changed
;; is saved first. Exiting removes exactly those remaps and puts the saved
;; values back, so your normal fonts, Han scaling, writing mode etc. survive.

(defvar-local my/org-present--state nil
  "Plist of what `my/org-present-start' changed, used to undo it on exit.")

(defconst my/org-present--local-vars
  '(visual-fill-column-width visual-fill-column-center-text header-line-format)
  "Buffer-local variables changed while presenting, restored on exit.")

(defun my/org-present-start ()
  "Set up the buffer and frame for presenting."
  ;; Guard: if the hook runs twice, don't overwrite the saved state
  ;; with the presentation's own settings.
  (unless my/org-present--state
    (setq my/org-present--state
          (list
           ;; save buffer-local vars: (VAR WAS-LOCAL VALUE)
           :locals (mapcar (lambda (v)
                             (list v (local-variable-p v)
                                   (and (boundp v) (symbol-value v))))
                           my/org-present--local-vars)
           :vfc-mode (bound-and-true-p visual-fill-column-mode)
           :frame (selected-frame)
           :alpha (frame-parameter nil 'alpha)
           ;; Fonts: buffer-local remaps, removed by cookie on exit
           :remaps
           (list
            (face-remap-add-relative 'default
                                     :family my/variable-width-font :height 1.7)
            (face-remap-add-relative 'variable-pitch
                                     :family my/variable-width-font)
            (face-remap-add-relative 'fixed-pitch
                                     :family my/fixed-width-font)
            (face-remap-add-relative 'header-line
                                     :family my/variable-width-font :height 4.0)
            (face-remap-add-relative 'org-document-title :height 1.9)
            ;; this stops a link line being drawn thru images
            (face-remap-add-relative 'org-link :underline nil)))))
  ;; Images
  (org-display-inline-images)
  ;; Centering
  (setq-local visual-fill-column-width my/org-present-text-width)
  (setq-local visual-fill-column-center-text t)
  (visual-fill-column-mode 1)
  (visual-line-mode 1)
  (visual-fill-column-adjust)
  ;; Transparency (this frame only, only while presenting)
  (set-frame-parameter nil 'alpha '(85 . 100))
  ;; Blank header line to create blank space at the top
  (setq-local header-line-format " ")
  ;; Hide the cursor, and record that state so the toggle stays in sync
  (org-present-hide-cursor)
  (setq my/org-present-cursor-hidden t))

(defun my/org-present-end ()
  "Undo exactly what `my/org-present-start' changed."
  (when-let ((state my/org-present--state))
    ;; Fonts: remove only our remaps (keeps variable-pitch-mode,
    ;; Han scaling, invert-text etc.)
    (mapc #'face-remap-remove-relative (plist-get state :remaps))
    ;; Centering / header line: put back previous values
    (visual-fill-column-mode -1)
    (pcase-dolist (`(,var ,was-local ,val) (plist-get state :locals))
      (if was-local
          (set (make-local-variable var) val)
        (kill-local-variable var)))
    ;; re-enable writing mode if it was on before presenting
    (when (plist-get state :vfc-mode)
      (visual-fill-column-mode 1))
    ;; Transparency
    (let ((frame (plist-get state :frame)))
      (when (frame-live-p frame)
        ;; a saved value of nil ("never set") doesn't make X redraw the
        ;; window opaque, so fall back to an explicit fully-opaque value
        (set-frame-parameter frame 'alpha
                             (or (plist-get state :alpha) '(100 . 100)))))
    (setq my/org-present--state nil))
  ;; Images: back to your normal setting (on, via org-startup-with-inline-images)
  (if org-startup-with-inline-images
      (org-display-inline-images)
    (org-remove-inline-images))
  ;; Bring the cursor back
  (org-present-show-cursor)
  (setq my/org-present-cursor-hidden nil)
  (force-mode-line-update)
  (redraw-frame))

(defun my/org-present-toggle ()
  "Start presenting the current Org buffer, or stop if already presenting."
  (interactive)
  (require 'org-present)
  (if (bound-and-true-p org-present-mode)
      (org-present-quit)
    (org-present)))

(defun my/org-present-prepare-slide (_buffer-name _heading)
  "Prepare each slide by unfolding only the current section."
  (org-overview)       ; show only top-level headlines
  (org-show-entry)     ; unfold the current entry
  (org-show-children)  ; show direct subheadings without expanding them
  (org-display-inline-images))

;;; TAB: reveal the next folded heading on the slide --------------------

(defun my/org-present-unfold-next ()
  "Unfold the next folded heading on the current slide.
Unlike `org-cycle', this never folds anything: each press reveals the
next heading (after point) whose contents are still hidden."
  (interactive)
  (let ((target
         (save-excursion
           (catch 'found
             (while (outline-next-heading)   ; stays inside the slide's narrowing
               ;; the `t' arg means "hidden by folding only": org-present
               ;; hides heading stars with overlays, which must be ignored
               (when (and (not (org-invisible-p (point) t))          ; heading is visible
                          (org-invisible-p (line-end-position) t))   ; its contents are folded
                 (throw 'found (point))))
             nil))))
    (if (not target)
        (message "Nothing left to unfold on this slide")
      (goto-char target)
      (org-show-entry)      ; unfold its text
      (org-show-children)   ; show its subheadings, still folded
      (org-display-inline-images))))

;;; Cursor toggle (C-c C-c) ---------------------------------------------

(defun my/org-present-toggle-cursor ()
  "Toggle cursor visibility in org-present mode."
  (interactive)
  (if my/org-present-cursor-hidden
      (progn
        (org-present-show-cursor)
        (setq my/org-present-cursor-hidden nil))
    (org-present-hide-cursor)
    (setq my/org-present-cursor-hidden t)))

;;; Arrow keys: change slides only in xah-fly-keys command mode ---------

(defun my/xah-command-mode-p ()
  "Return non-nil when xah-fly-keys is on and in command mode (not insert)."
  (and (bound-and-true-p xah-fly-keys)
       (not (if (boundp 'xah-fly-insert-state-p)           ; newer versions
                xah-fly-insert-state-p
              (bound-and-true-p xah-fly-insert-state-q))))) ; older versions

(defun my/org-present-command-mode-only (cmd)
  "Filter for `menu-item': return CMD only in xah-fly-keys command mode."
  (when (my/xah-command-mode-p) cmd))

;;; Hooks and keybindings -----------------------------------------------

(with-eval-after-load 'org-present
  (define-key org-present-mode-keymap (kbd "C-c C-c") #'my/org-present-toggle-cursor)
  ;; TAB reveals the next folded heading in xah command mode;
  ;; in insert mode the filter returns nil, so TAB falls through to org-cycle
  (define-key org-present-mode-keymap (kbd "TAB")
    '(menu-item "" my/org-present-unfold-next
                :filter my/org-present-command-mode-only))
  (define-key org-present-mode-keymap (kbd "<tab>")
    '(menu-item "" my/org-present-unfold-next
                :filter my/org-present-command-mode-only))
  (define-key org-present-mode-keymap (kbd "<right>")
    '(menu-item "" org-present-next
                :filter my/org-present-command-mode-only))
  (define-key org-present-mode-keymap (kbd "<left>")
    '(menu-item "" org-present-prev
                :filter my/org-present-command-mode-only)))

(add-hook 'org-present-mode-hook #'my/org-present-start)
(add-hook 'org-present-mode-quit-hook #'my/org-present-end)
(add-hook 'org-present-after-navigate-functions #'my/org-present-prepare-slide)

;;; Disabled experiments ------------------------------------------------

;; (defvar my/original-mode-line-format nil
;;   "Backup of the original global mode line format.")
;;
;; (defun my/org-present-mode-line ()
;;   "Set a minimal global mode line showing only the time."
;;   (unless my/original-mode-line-format
;;     (setq my/original-mode-line-format (default-value 'mode-line-format)))
;;   (setq-default mode-line-format
;;                 (list " " '(:eval (format-time-string " %H:%M")) " ")))
;;
;; (defun my/org-present-restore-mode-line ()
;;   "Restore the original global mode line format."
;;   (when my/original-mode-line-format
;;     (setq-default mode-line-format my/original-mode-line-format)))
;;
;; (add-hook 'org-present-mode-hook #'my/org-present-mode-line)
;; (add-hook 'org-present-mode-quit-hook #'my/org-present-restore-mode-line)
;;
;; (defun my/org-open-link-in-background (orig-fun &rest args)
;;   "Open Org link without switching to the buffer."
;;   (let ((current-window (selected-window)))
;;     (prog1
;;         (apply orig-fun args)
;;       (select-window current-window))))
;; (advice-add 'org-open-file :around #'my/org-open-link-in-background)
;;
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
  "Red COMMAND tag for the mode line, shown only in command mode.
Same tomato red as the command-mode cursor; shown in the selected window only."
  (if (and my/xah-fly-command-mode
           (mode-line-window-selected-p))
      (propertize " ∅ "
                  'face '(:background "tomato"
                          :foreground "black"
                          :weight bold))
    ""))


(setq-default mode-line-format
	      '(
		;; far left: command-mode indicator
		(:eval (my-xah-fly-mode-indicator))
		;; read-only key (the coloured dot is gone: the buffer name
		;; below turns tomato when the buffer has unsaved changes)
		(:eval
		 (when buffer-read-only
		   (propertize
		    " 🗝️ "
		    'face
		    (list :foreground "000000"))))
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
		    ;; tomato when the buffer has unsaved changes
		    'face (when (buffer-modified-p)
			    '(:foreground "tomato"))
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

(defun my/ivy-org-buffer-kill ()
  "In `my/ivy-switch-org-buffer', kill the highlighted buffer and stay in the list.
If the cursor isn't at the end of the input, kill the rest of the input as usual."
  (interactive)
  (if (not (eolp))
      (ivy-kill-line)
    (let* ((coll  (ivy-state-collection ivy-last))
           (entry (assoc (ivy-state-current ivy-last) coll))
           (enable-recursive-minibuffers t))   ; lets "Buffer modified; kill anyway?" ask
      (when entry
        (kill-buffer (cdr entry))
        (unless (buffer-live-p (cdr entry))     ; you may have said no
          (setf (ivy-state-collection ivy-last) (delete entry coll))
          (ivy--reset-state ivy-last))))))

(defvar my/ivy-org-buffer-map
  (let ((map (make-sparse-keymap)))
    (define-key map (kbd "C-k") #'my/ivy-org-buffer-kill)
    map))

(defun my/ivy-switch-org-buffer ()
  "Switch to an org-mode buffer using ivy, excluding scratch and hidden buffers.
C-k kills the highlighted buffer; M-o k does the same and closes the list."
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
              :keymap my/ivy-org-buffer-map
              :caller 'my/ivy-switch-org-buffer)))

(ivy-set-actions
 'my/ivy-switch-org-buffer
 '(("k" (lambda (x) (kill-buffer (cdr x))) "kill buffer")))

;; ------------------------------------------------------------------SUDO EDIT

(defun sudo-edit (&optional arg)
  "Edit currently visited file as root."
  (interactive "P")
  (if (or arg (not buffer-file-name))
      (find-file (concat "/sudo:root@localhost:" (read-file-name "File: ")))
    (find-file (concat "/sudo:root@localhost:" buffer-file-name))))

;;now you can call M-x sudo-edit on currently active buffer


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

;; o b in xah command mode (bound in keymap.el)
(defvar my/bibliography-file "~/Documents/thinkout/bibliography.bib"
  "Bibliography file inserted by `my/org-set-bibliography'.")

(defun my/org-set-bibliography ()
  "Set the buffer's #+bibliography: line to `my/bibliography-file'.
Replaces an existing #+bibliography: line, otherwise adds one after the
#+KEYWORD lines at the top of the file."
  (interactive)
  (save-excursion
    (goto-char (point-min))
    (let ((line (concat "#+bibliography: " my/bibliography-file))
          (case-fold-search t))
      (if (re-search-forward "^#\\+bibliography:.*$" nil t)
          (replace-match line t t)
        (goto-char (point-min))
        (while (and (not (eobp)) (looking-at-p "#\\+"))
          (forward-line 1))
        (unless (bolp) (insert "\n"))
        (insert line "\n"))))
  (message "Bibliography: %s" my/bibliography-file))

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
;; all key bindings live in keymap.el (needs xah-fly-keys enabled first)
(load (expand-file-name "keymap.el" user-emacs-directory))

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
  (let ((org-agenda-skip-function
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

(setq shift-select-mode t)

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

;; open org links in a new split chosen by the current window's shape:
;; wider than tall -> split left/right, link opens on the right
;; taller than wide -> split top/bottom, link opens below
;; toggle on/off with `my/org-toggle-link-split' (o s in xah command mode)

(defvar my/org-link-split-by-shape t
  "When non-nil, Org links open in a split chosen by the window's shape.")

(defun my/org-link-split-display (buffer alist)
  "Show BUFFER in a new window split off the selected window.
Split right if the window is wider than tall, otherwise below.
If it is the only window in the frame, the new window takes 1/3
of the space (2:1 split); otherwise the split is 50/50."
  (let* ((win  (selected-window))
         (side (if (> (window-pixel-width win) (window-pixel-height win))
                   'right
                 'below))
         ;; negative SIZE = size of the NEW window, in columns or lines
         (size (when (one-window-p t)
                 (- (/ (if (eq side 'right)
                           (window-total-width win)
                         (window-total-height win))
                       3))))
         (new  (ignore-errors (split-window win size side))))
    ;; if the window is too small to split, return nil so Emacs
    ;; falls back to its normal display behaviour
    (when new
      (window--display-buffer buffer new 'window alist))))

(defun my/org-open-at-point-split (orig-fun &rest args)
  "Open Org links in a shape-based split, except elisp/shell links.
Elisp/shell links are skipped so buffers they create (Geiser, R) still
go to their `display-buffer-alist' side windows."
  (let ((type (ignore-errors
                (org-element-property :type (org-element-context)))))
    (if (or (not my/org-link-split-by-shape)
            (member type '("elisp" "shell")))
        (apply orig-fun args)
      (let ((display-buffer-overriding-action '(my/org-link-split-display))
            (org-link-frame-setup
             (cons '(file . find-file-other-window) org-link-frame-setup)))
        (apply orig-fun args)))))

(with-eval-after-load 'org
  (advice-add 'org-open-at-point :around #'my/org-open-at-point-split))

(defun my/org-toggle-link-split ()
  "Toggle shape-based splitting when opening Org links."
  (interactive)
  (setq my/org-link-split-by-shape (not my/org-link-split-by-shape))
  (message "Org link behavior: %s"
           (if my/org-link-split-by-shape "split by window shape" "other window")))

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
(require 'xah-dired-split)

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
(defun my/org-heading-first-line (file &optional search-option)
  "Return the first non-blank line under a heading in FILE.
With SEARCH-OPTION (e.g. \"*Heading\"), use the heading it points to;
without one (a plain link to the file), use the file's first heading.
Return nil if nothing suitable is found.
The file is read into a temporary buffer, so hovering never opens it."
  (when (file-readable-p file)
    (let ((visiting (find-buffer-visiting file)))
      (with-temp-buffer
        ;; use unsaved edits if the file is already open, else read it from disk
        (if visiting
            (insert (with-current-buffer visiting
                      (save-restriction
                        (widen)
                        (buffer-substring-no-properties (point-min) (point-max)))))
          (insert-file-contents file))
        (let ((org-startup-with-inline-images nil)
              (org-startup-with-latex-preview nil))
          (delay-mode-hooks (org-mode)))   ; skip your org-mode-hook (org-modern, valign...)
        (goto-char (point-min))
        (when (if search-option
                  ;; never ask "create this as a new heading?" on hover
                  (let ((org-link-search-must-match-exact-headline t))
                    (ignore-errors (org-link-search search-option) t))
                (re-search-forward org-outline-regexp-bol nil t))
          (org-back-to-heading t)
          ;; skip past planning line + property/logbook drawers
          (org-end-of-meta-data t)
          (let ((limit (save-excursion (or (outline-next-heading) (point-max)))))
            (skip-chars-forward " \t\n" limit)
            (when (< (point) limit)
              (buffer-substring-no-properties (point) (line-end-position)))))))))

(defun my/org-file-link-help-echo (_window object position)
  "Tooltip for file links to org files: the first line under the target
heading, or under the file's first heading when the link has no
search option. Falls back to the raw link."
  (with-current-buffer object
    (save-excursion
      (goto-char position)
      (let* ((context (org-element-context))
             (raw-link (org-element-property :raw-link context))
             (path (org-element-property :path context))
             (search-option (org-element-property :search-option context)))
        (or (when (and path (string-match-p "\\.org\\'" path))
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

;; show the same link preview in the echo area when the cursor sits on a link
(defvar my/org-link-echo-last nil
  "Last preview shown by `my/org-link-echo', so it can be replaced.")

(defun my/org-link-echo ()
  "In org buffers, echo the help-echo text of the link at point."
  (when (and (derived-mode-p 'org-mode)
             (not (active-minibuffer-window))
             ;; don't overwrite other messages (e.g. "saved!"), only our own
             (or (null (current-message))
                 (equal (current-message) my/org-link-echo-last)))
    (let* ((he (get-char-property (point) 'help-echo))
           (text (cond ((functionp he)
                        (ignore-errors
                          (funcall he (selected-window) (current-buffer) (point))))
                       ((stringp he) he))))
      (when (stringp text)
        (let ((message-log-max nil))   ; keep previews out of *Messages*
          (setq my/org-link-echo-last (my/propertize-han text))
          (message "%s" my/org-link-echo-last))))))

(defvar my/org-link-echo-timer nil)
(when (timerp my/org-link-echo-timer)
  (cancel-timer my/org-link-echo-timer))
(setq my/org-link-echo-timer (run-with-idle-timer 0.3 t #'my/org-link-echo))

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

;;----------------------------------------bibliography capture (o c b)

;; o c b opens a sub-menu: b = @book, a = @article, i = @incollection.
;; each field is asked for in turn; leave a field blank to skip it
;; (empty fields are removed before the entry is saved).
;; the entry is appended to `my/bibliography-file' (see o b section).

(setq org-capture-templates
      (append
       org-capture-templates
       `(("b" "bibliography")

         ("bb" "@book" plain (file my/bibliography-file)
          ,(concat "@book{%^{Citation key},\n"
                   "  author    = {%^{Author (Last, First and Last, First)}},\n"
                   "  title     = {%^{Title}},\n"
                   "  publisher = {%^{Publisher}},\n"
                   "  address   = {%^{Place of publication}},\n"
                   "  edition   = {%^{Edition}},\n"
                   "  year      = {%^{Year}}\n"
                   "}%?")
          :empty-lines-before 1)

         ("ba" "@article" plain (file my/bibliography-file)
          ,(concat "@article{%^{Citation key},\n"
                   "  author  = {%^{Author (Last, First and Last, First)}},\n"
                   "  title   = {%^{Title}},\n"
                   "  journal = {%^{Journal}},\n"
                   "  volume  = {%^{Volume}},\n"
                   "  number  = {%^{Issue number}},\n"
                   "  pages   = {%^{Pages (e.g. 12--34)}},\n"
                   "  doi     = {%^{DOI}},\n"
                   "  year    = {%^{Year}}\n"
                   "}%?")
          :empty-lines-before 1)

         ("bi" "@incollection" plain (file my/bibliography-file)
          ,(concat "@incollection{%^{Citation key},\n"
                   "  author    = {%^{Author (Last, First and Last, First)}},\n"
                   "  title     = {%^{Chapter title}},\n"
                   "  booktitle = {%^{Book title}},\n"
                   "  editor    = {%^{Editor(s)}},\n"
                   "  publisher = {%^{Publisher}},\n"
                   "  address   = {%^{Place of publication}},\n"
                   "  pages     = {%^{Pages (e.g. 12--34)}},\n"
                   "  year      = {%^{Year}}\n"
                   "}%?")
          :empty-lines-before 1))))

(defun my/bib-capture-remove-empty-fields ()
  "In a bibliography capture, delete fields that were left blank."
  (when (string-prefix-p "b" (or (org-capture-get :key) ""))
    (save-excursion
      (goto-char (point-min))
      (while (re-search-forward "^[ \t]*[a-z]+[ \t]*=[ \t]*{},?[ \t]*\n" nil t)
        (replace-match ""))
      ;; the last remaining field must not end with a comma
      (goto-char (point-min))
      (while (re-search-forward ",\\([ \t]*\n}\\)" nil t)
        (replace-match "\\1")))))

(add-hook 'org-capture-prepare-finalize-hook #'my/bib-capture-remove-empty-fields)

(defun my/bib-capture-check-duplicate-key ()
  "In a bibliography capture, warn if the citation key is already in the file.
Answer n to keep the capture open so you can change the key, then
finalize again (C-c C-c or o f)."
  (when (string-prefix-p "b" (or (org-capture-get :key) ""))
    (save-excursion
      (goto-char (point-min))
      (when (re-search-forward "@[A-Za-z]+[ \t]*{[ \t]*\\([^,\n]+?\\)[ \t]*," nil t)
        (let* ((key (match-string-no-properties 1))
               (re (concat "^[ \t]*@[A-Za-z]+[ \t]*{[ \t]*"
                           (regexp-quote key) "[ \t]*,"))
               (case-fold-search t))
          (save-restriction
            (widen)   ; the capture buffer is narrowed to the new entry
            ;; more than one match = the new entry plus an existing one
            (when (and (> (how-many re (point-min) (point-max)) 1)
                       (not (y-or-n-p
                             (format "Citation key \"%s\" already exists in the bibliography. Save anyway? "
                                     key))))
              (user-error "Change the citation key, then C-c C-c (or o f) to save"))))))))

(add-hook 'org-capture-prepare-finalize-hook #'my/bib-capture-check-duplicate-key)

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

(defun my-xah-copy-message (&rest _)
  "Display a message after copying with xah-copy-line-or-region."
  (message "Copied to clipboard"))

(advice-add 'xah-copy-line-or-region :after #'my-xah-copy-message)

(defun my/xah-insert-mode-for-pdf-view (&optional _frame)
  (when (and (bound-and-true-p xah-fly-keys)
             (derived-mode-p 'pdf-view-mode))
    (xah-fly-insert-mode-activate)))

(add-hook 'window-buffer-change-functions #'my/xah-insert-mode-for-pdf-view)
(add-hook 'window-selection-change-functions #'my/xah-insert-mode-for-pdf-view)

(setq large-file-warning-threshold (* 60 1024 1024)) ; 60 MB

(setq server-client-instructions nil)

(add-hook 'server-after-make-frame-hook #'xah-fly-command-mode-activate)

(add-hook 'server-after-make-frame-hook
          (lambda () (select-frame-set-input-focus (selected-frame))))

(defvar-local my/abbrev-undone-at nil
  "Marker at the start of the last abbrev expansion in this buffer.")

(defun my/abbrev-expand ()
  "Expand abbrevs, except where the last expansion was deleted back to the abbrev."
  (let ((start (save-excursion (skip-syntax-backward "w") (point))))
    (unless (and my/abbrev-undone-at
                 (= start my/abbrev-undone-at))
      (let ((sym (abbrev--default-expand)))
        (when sym
          (setq my/abbrev-undone-at (copy-marker start)))
        sym))))

(setq-default abbrev-expand-function #'my/abbrev-expand)

;;------------------------------------------------------------------ABBREV LOOKUP

(require 'subr-x)   ; for `string-remove-suffix'

(defun my/abbrev-file-entries ()
  "Return the abbrevs in `abbrev-file-name' as a list of (TABLE ABBREV EXPANSION).
The file is read as data, not evaluated."
  (when (file-readable-p abbrev-file-name)
    (with-temp-buffer
      (insert-file-contents abbrev-file-name)
      (goto-char (point-min))
      (let (entries form)
        (while (setq form (ignore-errors (read (current-buffer))))
          ;; each form looks like: (define-abbrev-table 'TABLE '((ABBREV EXPANSION ...) ...))
          (when (eq (car-safe form) 'define-abbrev-table)
            (let ((table (cadr (nth 1 form)))
                  (defs  (cadr (nth 2 form))))
              (dolist (d defs)
                (when (and (stringp (car-safe d)) (stringp (nth 1 d)))
                  (push (list table (car d) (nth 1 d)) entries))))))
        (nreverse entries)))))

(defun my/abbrev-lookup (word)
  "Search `abbrev-file-name' for an abbrev that expands to WORD.
If one exists, show it in the echo area. If not, offer to define one
for the current major mode with `define-mode-abbrev'."
  (interactive
   (let ((default (if (use-region-p)
                      (buffer-substring-no-properties (region-beginning) (region-end))
                    (thing-at-point 'word t))))
     (list (read-string (format-prompt "Find abbrev for" default)
                        nil nil default))))
  (let ((hits (seq-filter (lambda (e) (string-equal-ignore-case (nth 2 e) word))
                          (my/abbrev-file-entries))))
    (cond
     (hits
      (message "%s"
               (mapconcat (lambda (e)
                            (format "%s → %s  (%s)"
                                    (propertize (nth 1 e) 'face 'bold)
                                    (nth 2 e)
                                    (string-remove-suffix "-abbrev-table"
                                                          (symbol-name (nth 0 e)))))
                          hits "   |   ")))
     ((y-or-n-p (format "No def found for \"%s\", would you like to add one? " word))
      (unless local-abbrev-table
        (user-error "No abbrev table for %s; can't add a mode abbrev here" major-mode))
      (let ((abbrev (read-string (format "Abbrev for \"%s\": " word))))
        (define-mode-abbrev abbrev word)
        (write-abbrev-file abbrev-file-name nil)   ; save now so the next lookup finds it
        (message "Added %s → %s (%s)" abbrev word major-mode))))))

(setq dired-listing-switches "-al --group-directories-first")
