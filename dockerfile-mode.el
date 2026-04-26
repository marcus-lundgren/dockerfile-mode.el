;;; dockerfile-mode.el --- Major mode for Dockerfiles -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Marcus Lundgren

;; Author: Marcus Lundgren <marcus.lundgren@gmail.com>
;; URL: https://github.com/marcus-lundgren/dockerfile-mode.el

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:
;; Highlighting and indentation for Dockerfiles.
;; Install via MELPA or manually.

;;; Code:

(define-generic-mode 'dockerfile-mode
  ;; Keywords and comments
  '("#")
  ;; Dockerfile instructions (keywords)
  '("FROM" "RUN" "CMD" "ENTRYPOINT" "COPY" "ADD" "ENV" "ARG" "VOLUME"
    "EXPOSE" "WORKDIR" "USER" "HEALTHCHECK" "ONBUILD" "LABEL"
    "STOPSIGNAL" "SHELL")
  ;; Font-lock patterns
  (list
   ;; Instructions (e.g., `RUN`, `COPY`)
   (cons
    (concat
     "\\b"
     (regexp-opt
      '("FROM" "RUN" "CMD" "ENTRYPOINT" "COPY" "ADD" "ENV" "ARG" "VOLUME"
        "EXPOSE" "WORKDIR" "USER" "HEALTHCHECK" "ONBUILD" "LABEL"
        "STOPSIGNAL" "SHELL")
      t)
     "\\b")
    'font-lock-keyword-face)
   ;; Paths (e.g., `/path/to/file`)
   '("\\/[^[:space:]]+\\/[^[:space:]]+\\.[a-zA-Z0-9]+\\b" . font-lock-string-face)
   ;; Comments
   '("#.*" . font-lock-comment-face))
  ;; File patterns
  '("\\.dockerfile\\'")
  ;; Hooks/indentation
  nil
  "Major mode for editing Dockerfiles.")

(provide 'dockerfile-mode)
;;; dockerfile-mode.el ends here
