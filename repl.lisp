#.(declaim (optimize (safety 3) (debug 3) (space 0) (speed 0) (compilation-speed 0) (inhibit-warnings 3)))

(load "/home/inline/quicklisp/setup.lisp")

(require :asdf)
#-asdf2 (error "You lose")
(asdf:load-system :asdf)

(push '(:exclude "/usr/share/common-lisp/") asdf::*default-source-registry-exclusions*)
(push '(:exclude "/home/inline/common-lisp/source/") asdf::*default-source-registry-exclusions*)
(push '(:exclude "/home/inline/quicklisp/") asdf::*default-source-registry-exclusions*)
(push '(:exclude "/home/inline/prg/lisp/") asdf::*default-source-registry-exclusions*)

(defmethod asdf:perform :around ((o asdf:load-op)
                                 (c asdf:cl-source-file))
   (handler-case (call-next-method o c)
      ;; If a fasl was stale, try to recompile and load (once).
      (sb-ext:invalid-fasl ()
         (asdf:perform (make-instance 'asdf:compile-op) c)
         (call-next-method))))

(asdf:initialize-source-registry 
 '(:source-registry
   (:exclude "/home/inline/quicklisp/")
   (:exclude "/home/inline/common-lisp/source/")
   (:tree "/home/inline/common-lisp/source/asdf-3.3.3/")
   (:tree "/home/inline/quicklisp/local-projects/")
			(:tree "/home/inline/mcclim-20200715-git/")
   (:tree "/home/inline/climacs-20190107-git/")
   (:tree "/home/inline/prg/lisp/lisp/")
   :ignore-inherited-configuration))


(push '(:exclude "/usr/share/common-lisp/") asdf::*default-source-registry-exclusions*)
(push '(:exclude "/home/inline/common-lisp/source/") asdf::*default-source-registry-exclusions*)
(push '(:exclude "/home/inline/quicklisp/") asdf::*default-source-registry-exclusions*)
(push '(:exclude "/home/inline/source/quicklisp/") asdf::*default-source-registry-exclusions*)
(push '(:exclude "/home/inline/prg/lisp/") asdf::*default-source-registry-exclusions*)

(asdf:initialize-source-registry 
 '(:source-registry
   (:exclude "/home/inline/quicklisp/")
   (:exclude "/home/inline/common-lisp/source/")
   (:tree "/home/inline/common-lisp/source/asdf-3.3.3/")
   (:tree "/home/inline/source/quicklisp/local-projects/")
			(:tree "/home/inline/mcclim-20200715-git/")
   (:tree "/home/inline/climacs-20190107-git/")
   (:tree "/home/inline/prg/lisp/lisp/")
   :inherit-configuration))

(asdf:initialize-output-translations
 `(:output-translations
   #.(let ((wild-subdir
	    (make-pathname :directory '(:relative :wild-inferiors)))
	   (wild-file
	    (make-pathname :name :wild :version :wild :type :wild)))
       `((:root ,wild-subdir ,wild-file)
	 (:user-cache ,wild-subdir ,wild-file)))
   :ignore-inherited-configuration))

(asdf:initialize-output-translations
 `(:output-translations
   #.(let ((wild-subdir
	    (make-pathname :directory '(:relative :wild-inferiors)))
	   (wild-file
	    (make-pathname :name :wild :version :wild :type :wild)))
       `((:root ,wild-subdir ,wild-file)
	 (:user-cache ,wild-subdir ,wild-file)))
   :inherit-configuration))

(defun pds ()
     (progn
       (load "/home/inline/prg/lisp/lisp/ppmx.lisp")
       (load "/home/inline/prg/lisp/lisp/dtrace.lisp")
       (load "/home/inline/prg/lisp/lisp/sdraw.lisp")))
  
(defun lold ()
     (progn
       (load "/home/inline/prg/lisp/lisp/package.lisp")
       (load "/home/inline/prg/lisp/lisp/onlisp-util.lisp")
       (load "/home/inline/prg/lisp/lisp/onlisp-app.lisp")
       (load "/home/inline/prg/lisp/lisp/lol-working.lisp")
       (load "/home/inline/prg/lisp/lisp/generators.lisp")))

(defun acl2 ()
  (load "/home/inline/prg/lisp/lisp/acl2.lisp"))

(export 'cl-user::pds)
(export 'cl-user::lold)
(export 'cl-user::acl2)

(defun my-climacs ()
  (load "/home/inline/quicklisp/local-projects/climacs/packages.lisp")
  (load "/home/inline/quicklisp/local-projects/climacs/text-syntax.lisp")
  (load "/home/inline/quicklisp/local-projects/climacs/typeout.lisp")
  
  (load "/home/inline/quicklisp/local-projects/climacs/gui.lisp")
  (load "/home/inline/quicklisp/local-projects/climacs/core.lisp")
  (load "/home/inline/quicklisp/local-projects/climacs/groups.lisp")
  (load "/home/inline/quicklisp/local-projects/climacs/io.lisp")

  (load "/home/inline/quicklisp/local-projects/climacs/developer-commands.lisp")
  
  (load "/home/inline/quicklisp/local-projects/climacs/climacs-lisp-syntax.lisp")
  (load "/home/inline/quicklisp/local-projects/climacs/misc-commands.lisp")
  (load "/home/inline/quicklisp/local-projects/climacs/climacs-lisp-syntax-commands.lisp")
  (load "/home/inline/quicklisp/local-projects/climacs/structured-editing.lisp")
  
  (load "/home/inline/quicklisp/local-projects/climacs/search-commands.lisp")
  (load "/home/inline/quicklisp/local-projects/climacs/window-commands.lisp")
  (load "/home/inline/quicklisp/local-projects/climacs/file-commands.lisp")
  (load "/home/inline/quicklisp/local-projects/climacs/climacs.lisp"))

#-quicklisp
(defun init-quick ()
  (let ((*read-eval* t))
    (let ((quicklisp-init (merge-pathnames "/home/inline/quicklisp/setup.lisp"
			    (user-homedir-pathname))))
      (if (probe-file quicklisp-init)
	(load quicklisp-init)
	(load "/home/inline/quicklisp.lisp")))))

;;(setq sb-ext:*evaluator-mode* :interpret)


(require :sb-aclrepl)

(defun quick ()
   ;;; Check for --no-linedit command-line option.
  #+quicklisp
  (if (member "--no-linedit" sb-ext:*posix-argv* :test 'equal)
    (setf sb-ext:*posix-argv* (remove "--no-linedit" sb-ext:*posix-argv* :test 'equal))
    (progn
      (if (interactive-stream-p *standard-output*)
	(require :sb-aclrepl)
	(require :sb-aclrepl))
      (if (find-package :sb-aclrepl)
	(progn
	  (push :aclrepl cl:*features*)
	  (setq sb-aclrepl:*max-history* 100)
	  (setf (sb-aclrepl:alias "asdc") #'(lambda (sys) (asdf:operate 'asdf:compile-op sys)))
	  (sb-aclrepl:alias "l" (sys) (asdf:operate 'asdf:load-op sys))
	  (sb-aclrepl:alias "t" (sys) (asdf:operate 'asdf:test-op sys))
	  ;; The 1 below means that two characaters ("up") are required
	  (sb-aclrepl:alias ("up" 1 "Use package") (package) (use-package package))
	  ;; The 0 below means only the first letter ("r") is required, such as ":r base64"
	  (sb-aclrepl:alias ("require" 0 "Require module") (sys) (require sys)))
	(setq cl:*features* (delete :aclrepl cl:*features*))))))


#-:quicklisp
(init-quick)

#+:quicklisp
(quick)

(ql:quickload :asdf) ;; upgrade it on the way (to eventually higher versions)
;(require :sb-posix)
;(require :sb-bsd-sockets)

(in-package :cl-user)
;(ql:quickload :cl-cffi-gtk)
;(ql:quickload :cl-gtk2-gtk)

(load "/home/inline/clocc/clocc.lisp")
(setf *clocc-root* "/home/inline/clocc/")
(compile-file (concatenate 'string *clocc-root* "clocc"))
(load (compile-file (concatenate 'string *clocc-root* "clocc")))

(load "clocc/src/ytools/ytload/ytload")
(setq ytools::config-directory* "/home/inline")
(setq ytools::ytload-directory* "clocc/src/ytools/ytload")

(defun load-sys (sys)
 (load (concatenate 'string *clocc-root* "clocc"))
  (load (translate-logical-pathname (concatenate 'string "clocc:src;" sys))))

(load-sys "cllib;base")
(load-sys "cllib;autoload")
(load-sys "cllib;simple")
(load-sys "cllib;clhs")


(in-package :cl-user)

(defun clhs-doc (symb &key (out *standard-output*) force
                 ((:root cllib::*clhs-root-local*) cllib::*clhs-root-local*))
  "Dump the CLHS doc for the symbol."
  (declare (type (or symbol string) symb) (stream out))
  (when (or force (null cllib::*clhs-hashtable*)) (cllib::clhs-init))
  (let* ((sy (etypecase symb
               (symbol (symbol-name symb))
               (string (string-upcase symb))))
         (pa (gethash sy cllib::*clhs-hashtable*))
         (url (cllib:copy-url (cllib::url cllib::*clhs-root-local*))))
    (assert pa () "No HyperSpec doc for `~s'" sy)
    (dolist (pp pa)
      (setf (cllib:url-path url)
            (concatenate 'string (cllib:url-path url) "Body/" pp))
      (cllib:dump-url url :fmt "~*~a~%" :out out :proc #'cllib:html-translate-specials))))

(defun clhs-examples (&key (root cllib::*clhs-root-local*)
                            (out *standard-output*))
  "Get the examples from the HyperSpec."
  (declare (cllib::url root) (stream out))
  (cllib:with-open-url (any root :err *standard-output*)
		 (case (cllib:url-prot root) ((:http :www) (cllib:flush-http any)))
		 (format t " *** processing `~a'~%" root)
		 (dolist (fl (directory (merge-pathnames "*.htm" (cllib:url-path root))))
		   (with-open-file (ff fl)
				   (unless (or (null (cllib:skip-search ff "<P><B>Examples:</B><P>"))
					       (null (cllib:skip-search ff "<PRE>")))
				     (format out " +++ `~a'~%" fl)
				     (do ((st (read-line ff nil nil) (read-line ff nil nil)))
					 ((or (null st) (string= st "</PRE>")))
					 (princ (cllib:html-translate-specials st) out) (terpri out)))))
		 (dolist (dir (directory (merge-pathnames "*/" (cllib:url-path root))))
		   (clhs-examples :root (cllib::url dir) :out out))))

;(cllib::clhs-init)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(setf (logical-pathname-translations "norvig")
  `(("norvig:**;*.*.*" "/home/inline/prg/lisp/paip-pjb/norvig/**/*.*")))

(setq *default-pathname-defaults*
  (merge-pathnames
    *default-pathname-defaults*
    (make-pathname :directory '(:relative "prg/lisp/paip-pjb/"))))

(in-package :cl-user)

(ql:quickload :clx)

(in-package xlib)

(defun display-keyboard-mapping (display)
  (declare (type display display))
  (declare (clx-values (simple-array keysym (display-max-keycode keysyms-per-keycode))))
  (setf (display-keysym-mapping display) (keyboard-mapping display)))

(in-package :cl-user)

;;newlim-init.lisp
(setq
 *print-pretty* t
 *print-escape* nil
 *print-circle* nil
 *print-right-margin* 110
 *read-default-float-format* 'double-float
 *readtable* (copy-readtable nil))
;;*break-on-signals* nil)

(if (not (member :rune-is-character *features*))
    (push :rune-is-character *features*))

(defun compiler-policy () (funcall (lambda () (sb-ext:describe-compiler-policy))))

(defvar *last-package* nil)
(defvar *cached-prompt* nil)
(defvar *prompt* nil)

(defun package-prompt (stream)
  (unless (eq *last-package* *package*)
    (setf *cached-prompt*
	  (concatenate 'string (or (first (package-nicknames *package*))
				   (package-name *package*))
		       "> "))
    (setf *last-package* *package*))
  (terpri)
  (princ *cached-prompt* stream))

(setf sb-int:*repl-prompt-fun* #'package-prompt)

(defun date ()
(progn (terpri t) (run-program "/usr/bin/date" '() :output t) (values)))

(defun datetime (&key (as-list nil) (time nil) (date nil))
  (multiple-value-bind (second minute hour day month year day-of-week dst-p tz)
      (get-decoded-time)
    (let* ((day-names
            '("Monday" "Tuesday" "Wednesday"
              "Thursday" "Friday" "Saturday"
              "Sunday"))
           (now (format nil "~2,'0d:~2,'0d:~2,'0d" hour minute second))
           (today (format nil "~a, ~2,'0d.~2,'0d.~d, GMT~@d" (nth day-of-week day-names) day month year (- tz)))
           (result
            (format nil "time: ~2,'0d:~2,'0d:~2,'0d~%date: ~a, ~2,'0d.~2,'0d.~d, GMT~@d" hour minute second
                    (nth day-of-week day-names) day month year (- tz))))
      (cond (as-list
             (multiple-value-list
              (with-input-from-string (s result) (values (intern (read-line s)) (intern (read-line s))))))
            (time now)
            (date today)
            (t
             (with-input-from-string (s result) (values (intern (read-line s)) (intern (read-line s)))))))))

(ql:quickload :bordeaux-threads)

(defun print-thread-info ()
  (let* ((curr-thread (bt:current-thread))
	 (curr-thread-name (bt:thread-name curr-thread))
	 (all-threads (bt:all-threads)))
    (format t "Current thread: ~a~%~%" curr-thread)
    (format t "Current thread name: ~a~%~%" curr-thread-name)
    (format t "All threads:~% ~{~a~%~}~%" all-threads))
  nil)

(eval-when (:compile-toplevel :load-toplevel :execute)
  (defun thread-list ()
    (funcall
      (let ()
	(lambda ()
	  (sb-thread:list-all-threads)))))

  (defun current-threads ()
    (let ()
      (funcall
      (lambda () (thread-list)))))

  (setf (symbol-value 'thread-list) (funcall (symbol-function 'thread-list)))
  (setf (symbol-value 'current-threads) (current-threads)))

(defun ucs-insert (&optional character (count 1))
  "given a character returns the unicode symbol or reads input and then returns the symbol"

  (if character
    (let ((result (or (string (code-char character)) (string character))))
      (progn
        (dotimes (i count)
	  (format t "~s" result))))

    (progn
      (let* (
	      (character (read-char))
	      (result (or (string character) (string (code-char character)))))
	(dotimes (i count)
	  (format t "~s" result))))))

(defun ascii-table ()
  (let ((i -1))
    (format t "~&ASCII characters 32 thru 127.~&~%")
    (format t "   Dec  Hex  Char         |   Dec  Hex   Char         |   Dec  Hex   Char         |   Dec  Hex   Char~%")
    (loop while (< i 31) do
      (princ (format nil "~4d ~4x    ~12s | ~4d ~4x    ~12s | ~4d ~4x    ~12s | ~4d ~4x    ~12s~%"
	       (setq i (+ 33  i)) i (code-char i)
	       (setq i (+ 32 i)) i (code-char i)
	       (setq i (+ 32 i)) i (code-char i)
	       (setq i (+ 1 i)) i (code-char i)))
      (setq i (- i 95)))) (values))

(defun ascii-table-s ()
  (let ((i -1))
    (format t "~&ASCII characters 32 thru 127.~&~%")
    (format t "   Dec  Hex  Char         |   Dec  Hex   Char         |   Dec  Hex   Char         |   Dec  Hex   Char~%")
    (loop while (< i 31) do
      (princ (format nil "~4d ~4x    ~12s | ~4d ~4x    ~12s | ~4d ~4x    ~12s | ~4d ~4x    ~12s~%"
	       (setq i (+ 33  i)) i (string (code-char i))
	       (setq i (+ 32 i)) i (string (code-char i))
	       (setq i (+ 32 i)) i (string (code-char i))
	       (setq i (+ 1 i)) i (string (code-char i))))
      (setq i (- i 95)))) (values))

(defun extended-table ()
  (let ((i 128))
    (format t "~&extended ASCII characters (unicode) 128 thru 256.~&~%")
    (format t " Dec   Hex   Char  |  Dec   Hex   Char~%")
    (loop while (< i 256) do
      (princ (format nil "~4d ~4x ~50s  |  ~4d ~4x ~50s~%"
	       i i (code-char i)
	       (incf i) i (code-char i)))
      (incf i))) (values))

(defun extended-table-s ()
  (let ((i 128))
    (format t "~&extended ascii characters (unicode) 128 thru 256.~&~%")
    (format t " dec   hex   char  |  dec   hex   char~%")
    (loop while (< i 256)
      do (princ
	   (format nil "~4d ~4x ~50s  |  ~4d ~4x ~50s~%" 
	     i i (string (code-char i)) 
	     (incf i) i (string (code-char i))))
      (incf i))) (values))

(defun ucs-codes-t (start row col) ;; terminal version
  (let ((x start) (somechars nil))
    (do ((i 1 (1+ i)))
      ((> i row))
      (terpri)
      (do ((j 1 (1+ j)))
	((> j col))
	(format t "~s " (string (code-char x)))
	(incf x)))))

(defun ucs-codes-tl (start row col) ;; terminal-list version
  (let ((x start) (somechars nil))
    (do ((i 1 (1+ i)))
      ((> i row))
      (do ((j 1 (1+ j)))
	((> j col))
	(setq somechars (append somechars (list (string (code-char x)))))
	(incf x))) somechars))

(defun change-directory (pathname)
  "Ensure that the current directory seen by RUN-PROGRAM has changed, and update *default-pathname-defaults*"
  #+CMU (unix:unix-chdir (namestring pathname))
  #+scl (unix:unix-chdir (ext:unix-namestring pathname))
  #+clisp (ext:cd pathname)
  #+sbcl (sb-posix:chdir (pathname (namestring pathname)))
  (setf *default-pathname-defaults* (pathname (namestring pathname))))

(defun list-dir (pathname)
  ;; (list-dir '/home/inline) for example
  (loop for f in 
    (directory (make-pathname :directory pathname :name :wild :type :wild)) 
    collect f))

(defun print-dir (pathname)
  ;; (print-directory '/home/inline) for example
  (loop for f in 
    (directory (make-pathname :directory pathname :name :wild :type :wild)) 
    do (print f)))

(defun next-epsi (epsi) (/ epsi 2))

(defun epsi-sig-single-p (epsi) (> (+ 1.0f0 epsi) 1.0f0))
(defun epsi-sig-double-p (epsi) (> (+ 1.0d0 epsi) 1.0d0))

(defun is-epsi-single-p (epsi) 
  (and (epsi-sig-single-p epsi) 
    (not (epsi-sig-single-p (next-epsi epsi)))))

(defun is-epsi-double-p (epsi) 
  (and (epsi-sig-double-p epsi) 
    (not (epsi-sig-double-p (next-epsi epsi)))))

(defun find-epsi-single (&OPTIONAL (epsi 1.0f0)) 
  (if (is-epsi-single-p epsi)  ; if the next epsi candidate isn't significant
    epsi  ; we have found epsilon
    (find-epsi-single (next-epsi epsi)))) ; otherwise, go smaller

(defun find-epsi-double (&OPTIONAL (epsi 1.0d0)) 
  (if (is-epsi-double-p epsi)  ; if the next epsi candidate isn't significant
    epsi  ; we have found epsilon
    (find-epsi-double (next-epsi epsi)))) ; otherwise, go smaller

(let ()
(format t "~% machine-epsilon-single: ~a ~% machine-epsilon-double: ~a ~% epsi-sig-single-p? ~a ~% epsi-sig-double-p? ~a ~%"(find-epsi-single) (find-epsi-double) (epsi-sig-single-p (find-epsi-single)) (epsi-sig-double-p (find-epsi-double))) (values))

(let ()
(terpri t)
(let () (format t "Happy lisping!~%") (values))
;;(write-char #\Newline t) ;;is identical to (terpri t)
(terpri t)
(let () (format t "Machine: ~a~&" (machine-version)) (values))
(let () (format t "OS: ~a ~a~&" (software-type) (software-version)) (values))
(let () (format t "Host: ~a~&" (machine-instance)) (values))
(let () (format t "Implementation: ~a~&" (lisp-implementation-type)) (values))
(let () (format t "Type: ~a~&" (machine-type)) (values))
(let () (format t "Version: ~a~&" (lisp-implementation-version)) (values))
(terpri t)
(let () (format t "Time: ~a Date: ~a" (datetime :time t) (datetime :date t)) (values))
(terpri)
(values))
