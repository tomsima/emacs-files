(defun my/start-scheme-session ()
  "Start Geiser, load little-schemer library, and open the working file."
  (interactive)
  (run-geiser 'mit) 
  ;; Wait a moment for Geiser to fully start
  (sit-for 1)
  ;; Load the library file
  (let ((lib-path "~/Documents/schemer/little-schemer-library.scm"))
    (geiser-repl--send (format "(load \"%s\")" lib-path)))
  ;; Open the working file
  (find-file "~/Documents/schemer/little-schemer.scm"))
