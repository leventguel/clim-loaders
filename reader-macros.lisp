(eval-when (:execute :load-toplevel :compile-toplevel)
		(in-package :common-lisp-user)

(setf *readtable* (copy-readtable))


(set-macro-character #\} (get-macro-character #\) nil))

;(defun |#{-reader| (stream char arg)
;		(declare (ignore char arg))
;		(mapcon #'(lambda (x)
;             (mapcar #'(lambda (y) (list 'quote (car x) y)) (cdr x)))
;  (read-delimited-list #\} stream t)))

;(defun |#[-reader| (stream char1 char2)
;		(declare (ignore char1 char2))
;		#'(lambda (stream char1 char2)
;						(declare (ignore char1 char2))
;						(let ((accum nil)
;												(pair (read-delimited-list #\] stream t)))
;								(do ((i (ceiling (car pair)) (1+ i)))
;												((> i (floor (cadr pair)))
;													(list 'quote (nreverse accum)))
;										(push i accum)))))


(set-dispatch-macro-character
	#\# #\{
	#'(lambda (stream char arg)
					(declare (ignore char arg))
					(mapcon #'(lambda (x)
																(mapcar #'(lambda (y) (list 'quote (car x) y)) (cdr x)))
     (read-delimited-list #\} stream t))))


(set-macro-character #\] (get-macro-character #\) nil))

(set-dispatch-macro-character
	#\# #\[
	#'(lambda (stream char1 char2)
					(declare (ignore char1 char2))
					(let ((accum nil)
											(pair (read-delimited-list #\] stream t)))
							(do ((i (ceiling (car pair)) (1+ i)))
											((> i (floor (cadr pair)))
												(list 'quote (nreverse accum)))
									(push i accum))))))

;(set-dispatch-macro-character #\# #\{ #'|#{-reader|)
;(set-dispatch-macro-character #\# #\[ #'|#[-reader|)
