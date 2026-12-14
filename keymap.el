;;; keymap.el --- all key bindings -*- lexical-binding: t -*-

;; Loaded from init.el after xah-fly-keys has been enabled.
;; Bindings that live in `use-package' :bind forms (swiper, ivy, pdf-tools)
;; and buffer-local bindings made inside mode hooks (org-present) stay in
;; init.el next to the package they belong to.

;; ------------------------------------------------------------ GLOBAL KEYS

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

(global-set-key (kbd "C-c C-s") 'sudo-edit)
(global-set-key (kbd "C-S-o") #'toggle-text-org-mode)
(global-set-key (kbd "C-b") #'ivy-switch-buffer)
(global-set-key (kbd "C-c z") #'org-capture-zidian-note)

;; ---------------------------------------------------------------- ISEARCH

(with-eval-after-load 'isearch
  (define-key isearch-mode-map (kbd "<up>") #'isearch-repeat-backward)
  (define-key isearch-mode-map (kbd "<down>") #'isearch-repeat-forward)

  (define-key minibuffer-local-isearch-map (kbd "<up>") #'isearch-repeat-backward)
  (define-key minibuffer-local-isearch-map (kbd "<down>") #'isearch-repeat-forward))

;; ------------------------------------------------------------------ DIRED

(with-eval-after-load 'dired
  (define-key dired-mode-map [mouse-2] #'dired-find-alternate-file)
  (define-key dired-mode-map [down-mouse-2] #'dired-find-alternate-file))

;; ----------------------------------------------------------------- GEISER

;; shortcut to only apply when geiser mit repl open
(with-eval-after-load 'geiser-repl
  (define-key geiser-repl-mode-map (kbd "C-r") 'geiser-eval-interrupt))

;; -------------------------------------------------------------------- ESS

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
          (lambda ()
            (local-set-key (kbd "<f9>") #'ess-rdired)))
;; Close Rdired buffer as well:
(add-hook 'ess-rdired-mode-hook
          (lambda ()
            (local-set-key (kbd "<f9>") #'kill-buffer-and-window)))

;; --------------------------------------------------------------- ORG-MODE

(with-eval-after-load 'org
  (define-key org-mode-map (kbd "C-p") #'org-toggle-inline-images)
  (define-key org-mode-map (kbd "C-n") #'org-next-visible-heading)
  (define-key org-mode-map (kbd "C-c @") #'org-cite-insert)
  (define-key org-mode-map (kbd "C-c C-<right>") #'org-cycle-list-bullet)
  (define-key org-mode-map (kbd "C-c C-p") #'my/org-present-toggle)
  (define-key org-mode-map (kbd "C-c w") #'my/org-writing-mode)
  (define-key org-mode-map (kbd "C-c c") #'org-toggle-invert-text)
  ;; stops org clock function blocking global select text
  (define-key org-mode-map (kbd "C-S-<up>") nil)
  (define-key org-mode-map (kbd "C-S-<down>") nil)
  ;; backtick types * (but not while xah command mode is active)
  ;; ` and # both type * (but not while xah command mode is active)
  (dolist (key '("`" "#"))
    (define-key org-mode-map (kbd key)
      (lambda () (interactive)
        (unless my/xah-fly-command-mode (insert "*"))))))

(with-eval-after-load 'org-agenda
  (define-key org-agenda-mode-map [right] #'org-agenda-later)
  (define-key org-agenda-mode-map [left] #'org-agenda-earlier))

;; ------------------------------------------------------------- XAH FLY KEYS
;; (the `require' and `xah-fly-keys 1' calls stay in init.el)

(with-eval-after-load 'xah-fly-keys
  (define-key xah-fly-command-map (kbd "q") 'keyboard-escape-quit)
  (define-key xah-fly-command-map (kbd "w") 'delete-window)
  (define-key xah-fly-command-map (kbd "f") 'find-file)
  (define-key xah-fly-command-map (kbd "SPC f")
  (lambda ()
    (interactive)
    (find-file "~/.emacs.d/init.el")))
  (define-key xah-fly-command-map (kbd "#") 'execute-extended-command)
  (define-key xah-fly-command-map (kbd "z") 'undo)
  (define-key xah-fly-command-map (kbd ",") 'previous-buffer)
  (define-key xah-fly-command-map (kbd ".") 'next-buffer)
  (define-key xah-fly-command-map (kbd "b") 'my/ivy-switch-org-buffer)
  (define-key xah-fly-insert-map (kbd "<escape>") 'xah-fly-command-mode-activate)
  (define-key xah-fly-command-map (kbd "RET") 'xah-fly-insert-mode-activate)
  (define-key xah-fly-insert-map (kbd "<C-tab>") 'other-window)
  (define-key xah-fly-command-map (kbd "a") 'mark-whole-buffer)
  (define-key xah-fly-command-map (kbd "A") 'define-mode-abbrev)
  (define-key xah-fly-command-map (kbd "s") 'save-buffer)
  ;; (define-key xah-fly-command-map (kbd "'") 'enlarge-window-horizontally)
  ;; (define-key xah-fly-command-map (kbd ";") 'shrink-window-horizontally)
  (define-key xah-fly-command-map (kbd ";") 'my/enlarge-window-horizontally)
  (define-key xah-fly-command-map (kbd "'") 'my/shrink-window-horizontally)
  ;;(define-key xah-fly-command-map (kbd "1") 'delete-other-windows)
  (define-key xah-fly-command-map (kbd "1") (lambda () (interactive) (switch-to-buffer "*scratch*") (delete-other-windows)))
  (define-key xah-fly-command-map (kbd "SPC k") 'kill-current-buffer)
  (define-key xah-fly-command-map (kbd "<tab>") 'xah-next-window-or-frame)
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
  (define-key xah-fly-command-map (kbd "4") #'winner-undo)  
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
(define-key xah-fly-command-map (kbd "?") #'my/abbrev-lookup)
  ;; belt and braces: remap plain typing to nothing in the command map

(define-key xah-fly-command-map [remap self-insert-command] #'ignore)

(defvar my-org-map
  (let ((map (make-sparse-keymap)))
    (define-key map (kbd "o") #'org-open-at-point)
    (define-key map (kbd "b") #'my/org-set-bibliography)    
    (define-key map (kbd "a") #'org-agenda-list)
    (define-key map (kbd "t") #'org-todo-list)
    (define-key map (kbd "c") #'org-capture)
    (define-key map (kbd "l") #'org-store-link)
    (define-key map (kbd "i") #'org-insert-link)
    (define-key map (kbd "m") #'org-marking-list)
    (define-key map (kbd "h") #'org-headers-html-no-toc)
    (define-key map (kbd "n") #'org-capture-note)
    (define-key map (kbd "z") #'org-capture-zidian-note)
    (define-key map (kbd "d") #'my-cedict-add-entry)
    (define-key map (kbd "s") #'my/org-toggle-link-split)
    (define-key map (kbd "p") #'org-toggle-inline-images)
    (define-key map (kbd "r") #'org-toggle-invert-text)
    (define-key map (kbd "f") #'org-capture-finalize)
    map))

(with-eval-after-load 'xah-fly-keys
  (define-key xah-fly-command-map (kbd "o") my-org-map))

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

;;------------------------------------------------- f PREFIX IN XAH COMMAND MODE

(defvar xah-f-map
  (let ((b (lookup-key xah-fly-command-map (kbd "f"))))
    (if (and b (not (keymapp b))) b #'xah-fly-insert-mode-activate))
  "The command f ran in xah command mode before it became a prefix.")

(defun find-file-in (dir)
  "Run `find-file' starting in DIR."
  (let ((default-directory (file-name-as-directory (expand-file-name dir))))
    (call-interactively #'find-file)))

(defun find-work ()
  "Find a file in ~/Documents/work-university/."
  (interactive)
  (find-file-in "~/Documents/work-university/"))

(defun find-thinkout ()
  "Find a file in ~/Documents/thinkout/."
  (interactive)
  (find-file-in "~/Documents/thinkout/"))

(defun find-booknotes ()
  "Find a file in ~/Documents/thinkout/book-notes/."
  (interactive)
  (find-file-in "~/Documents/thinkout/book-notes/"))

(defun find-undergrad ()
  "Find a file in ~/Documents/work-university/UG/."
  (interactive)
  (find-file-in "~/Documents/work-university/UG/"))

(defun find-postgrad ()
  "Find a file in ~/Documents/work-university/PG/."
  (interactive)
  (find-file-in "~/Documents/work-university/PG/"))

(defun find-undergrad-1 ()
  "Find a file in ~/Documents/work-university/UG/."
  (interactive)
  (find-file-in "~/Documents/work-university/UG/LESSONS/Y1/"))

(defun find-undergrad-2 ()
  "Find a file in ~/Documents/work-university/UG/."
  (interactive)
  (find-file-in "~/Documents/work-university/UG/LESSONS/Y2/"))

(defun find-undergrad-4 ()
  "Find a file in ~/Documents/work-university/UG/."
  (interactive)
  (find-file-in "~/Documents/work-university/UG/LESSONS/Y4/"))

(defun find-emacs ()
  "Find a file in ~/.emacs.d/."
  (interactive)
  (find-file-in "~/.emacs.d/"))

(defvar my/xah-f-map nil "Prefix map on f in xah-fly-keys command mode.")
(setq my/xah-f-map
      (let ((map (make-sparse-keymap)))
        (define-key map (kbd "f") xah-f-map)
        (define-key map (kbd "w") #'find-work)
        (define-key map (kbd "t") #'find-thinkout)
        (define-key map (kbd "b") #'find-booknotes)
        (define-key map (kbd "u") #'find-undergrad)
        (define-key map (kbd "p") #'find-postgrad)
	(define-key map (kbd "1") #'find-undergrad-1)
	(define-key map (kbd "2") #'find-undergrad-2)
	(define-key map (kbd "4") #'find-undergrad-4)	
        (define-key map (kbd "e") #'find-emacs)
        map))

(define-key xah-fly-command-map (kbd "f") my/xah-f-map)


;;; keymap.el ends here
