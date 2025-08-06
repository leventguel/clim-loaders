(progn
(in-package :common-lisp-user)

(eval-when (:execute :load-toplevel :compile-toplevel)
(defvar my-readtable nil)

(setf *read-eval* nil)
(setf *print-pretty* nil)
(setf *print-escape* nil)
(setf *read-default-float-format* 'single-float)

(setf my-readtable (copy-readtable *readtable*))

(setf *readtable* my-readtable)

;(make-dispatch-macro-character #\# nil my-readtable)

(defun |#{-reader| (stream char arg)
		(declare (ignore char arg))
		(mapcon #'(lambda (x)
														(mapcar #'(lambda (y) 
																										(list (car x) y))
																						(cdr x)))
										(read-delimited-list #\} stream t)))

(set-macro-character #\{ #'|#{-reader|)

(set-macro-character #\} (get-macro-character #\) nil))
(setf *readtable* (copy-readtable my-readtable))

))
