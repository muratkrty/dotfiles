;;; init.el -*- lexical-binding: t; -*-
(setq native-comp-async-report-warnings-errors 'silent)


;; Suppress missing lexical-binding cookie warnings
(add-to-list 'warning-suppress-types
             '(files missing-lexbind-cookie))


;; load markdown mode by default
(require 'markdown-mode)
(add-to-list 'auto-mode-alist '("\\.md\\'" . markdown-mode))

;; do not auto save
(setq auto-save-default nil)

;; Highlight cursor location
(use-package pulsar
  :ensure t
  :config
  (pulsar-global-mode 1))

;; disable lock files
(setq create-lockfiles nil)

;; neotree

(require 'neotree)

(setq neo-theme 'arrow
      neo-window-width 30
      neo-smart-open t
      neo-show-hidden-files t)

(global-set-key [f8] #'neotree-toggle)

;; Startup
(setq inhibit-startup-message t
      initial-scratch-message nil)

(defun display-startup-echo-area-message ()
  (message "Happy Hacking!!! Much to learn you still have!!, Yoda"))

;; Disable backup files
(setq make-backup-files nil)

;; Short yes/no prompts
(setq use-short-answers t)

;; Minimal interface
(when (fboundp 'tool-bar-mode)
  (tool-bar-mode -1))

(menu-bar-mode -1)

(when (fboundp 'scroll-bar-mode)
  (scroll-bar-mode -1))

;; Fullscreen
(global-set-key [f9] #'toggle-frame-fullscreen)

;; Line numbers (optional)
;;(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(global-display-line-numbers-mode 1)


;; Package management
(require 'package)
(add-to-list 'package-archives
             '("melpa" . "https://melpa.org/packages/") t)

;; Enable disabled commands
(put 'set-goal-column 'disabled nil)
(put 'upcase-region 'disabled nil)

;; Org mode task states
(setq org-todo-keywords
      '((sequence "TODO" "DOING" "WAITING"
                  "|" "DONE" "CANCELLED"))
      org-use-fast-todo-selection nil)

(setq org-agenda-files '("~/Dropbox/plan/"))

(global-set-key (kbd "C-c a") #'org-agenda)

;; blog
(load "~/Dropbox/github-projects/blog/system/on-save.el")

;; change C w behavior

(defun my/smart-kill-word (arg)
  "Kill the selected region or the previous word."
  (interactive "p")
  (if (use-region-p)
      (kill-region (region-beginning) (region-end))
    (backward-kill-word arg)))

(global-set-key (kbd "C-w") #'my/smart-kill-word)

;; macOS keyboard modifiers
(when (eq system-type 'darwin)
  (setq mac-option-modifier 'meta
        mac-command-modifier 'super))
