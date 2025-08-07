;; Включить репозитории пакетов (MELPA)
(require 'package)
(setq package-archives '(("gnu" . "http://elpa.gnu.org/packages/")
                         ("melpa-stable" . "https://stable.melpa.org/packages/")
                         ("melpa" . "https://melpa.org/packages/"))
      package-archive-priorities '(("melpa-stable" . 10)
                                   ("gnu"          . 5)
                                   ("melpa"        . 0)))
(package-initialize)

;; Автоматическая установка use-package (менеджер плагинов)
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(require 'use-package)

(unless package-archive-contents (package-refresh-contents))
(setq package-archive-column-width 12)


(use-package web-mode
  :ensure t
  :mode (("\\.blade\\.php\\'" . web-mode)
         ("\\.html?\\'"       . web-mode)
         ("\\.twig\\'"        . web-mode)
         ("\\.j2\\'"          . web-mode)
         ("\\.erb\\'"         . web-mode)
         ("\\.mustache\\'"    . web-mode)
         ("\\.hbs\\'"         . web-mode)
         ("\\.xml\\'"         . web-mode)
         ("\\.yml\\'"         . yaml-mode)
         ("\\.yaml\\'"        . yaml-mode))
  :config
  (setq web-mode-enable-auto-pairing t
        web-mode-enable-auto-indentation t
        web-mode-markup-indent-offset 2
        web-mode-code-indent-offset 4
        web-mode-css-indent-offset 2))


;; Настройки интерфейса
(tab-bar-mode 1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(tool-bar-mode -1)
(global-display-line-numbers-mode t)

;; other packages
(use-package dockerfile-mode
  :pin melpa-stable)

(use-package go-mode
  :pin melpa-stable)

(use-package groovy-mode
  :pin melpa-stable)

(use-package jinja2-mode
  :pin melpa-stable)

(use-package json-mode
  :pin melpa-stable)

(use-package markdown-mode
  :pin melpa-stable)

(use-package php-mode
  :pin melpa-stable)

(use-package terraform-mode
  :pin melpa-stable)

(use-package yaml-mode
  :pin melpa-stable)

(use-package vterm
  :pin melpa
  :ensure-system-package cmake)

(setq yaml-indent-offset 2) ; стандартный отступ 2 пробела

(setq doom-font (font-spec :family "JetBrains Mono" :size 14))

;; Настройки редактора
(setq-default tab-width 2)
(setq-default indent-tabs-mode nil)
(setq backup-directory-alist '(("." . "~/.emacs_backups")))
(mkdir "~/.emacs_backups" t)

(use-package deadgrep
  :ensure t
  :bind ("C-c s" . deadgrep))


(setq projectile-switch-project-action 'projectile-dired)

(use-package yaml-mode
  :ensure t
  :mode ("\\.yml\\'" "\\.yaml\\'"))

(use-package dockerfile-mode
  :ensure t
  :mode ("Dockerfile\\'" . dockerfile-mode))

(setq-default left-fringe-width 8
              right-fringe-width 8)



(use-package projectile
  :ensure t
  :init
  (projectile-mode +1)
  :bind-keymap
  ("C-c p" . projectile-command-map)
  :config
  (setq projectile-completion-system 'default))

(add-hook 'emacs-startup-hook
          (lambda ()
            (projectile-discover-projects-in-directory "~/repos/")))

(defun my/projectile-switch-project-in-new-tab ()
  "Создаёт новую вкладку и переключается на проект через Projectile."
  (interactive)
  (let ((project (projectile-completing-read "Switch to project: "
                                             (projectile-relevant-known-projects))))
    (tab-new)
    (tab-rename (file-name-nondirectory (directory-file-name project)))
    (projectile-switch-project-by-name project)))

(global-set-key (kbd "C-c t p") #'my/projectile-switch-project-in-new-tab)


;; Русская раскладка
(use-package reverse-im
  :ensure t
  :custom
  (reverse-im-input-methods '("russian-computer"))
  :config
  (reverse-im-mode t))

;; Шрифты для кириллицы
(defun setup-cyrillic-monospace-font (&optional frame)
  (set-fontset-font t 'cyrillic "DejaVu Sans Mono"))
(add-hook 'after-make-frame-functions #'setup-cyrillic-monospace-font)
(setup-cyrillic-monospace-font)

(global-set-key (kbd "C-c i") 'window-swap-states)

;; (add-hook 'php-mode-hook 'electric-pair-mode) 

(use-package smartparens
  :ensure t
  :config
  (smartparens-global-mode t)
  (add-hook 'php-mode-hook 'smartparens-mode))

;; Подсветка синтаксиса
(use-package tree-sitter
  :ensure t
  :config
  (global-tree-sitter-mode))

;; Пакеты для языков программирования
(use-package php-mode :ensure t)

(use-package sh-script
  :ensure t
  :config
  (setq-default sh-basic-offset 2)
  (setq-default sh-indentation 2))

(use-package ansible
  :ensure t
  :init       ; Initialize variables before loading
  (setq ansible-file-patterns '("\\.yml\\'" "\\.yaml\\'"))  ; Define the variable first
  :hook
  (yaml-mode . ansible))

(use-package yaml-mode :ensure t)
(use-package terraform-mode :ensure t)
(use-package js2-mode :ensure t)
(use-package typescript-mode :ensure t)


(defun my/enable-smerge-maybe ()
  "Включить smerge-mode, если есть конфликтные маркеры."
  (save-excursion
    (goto-char (point-min))
    (when (re-search-forward "^<<<<<<< " nil t)
      (smerge-mode 1))))

(add-hook 'find-file-hook #'my/enable-smerge-maybe)

;; Горячие клавиши для smerge
(with-eval-after-load 'smerge-mode
  (define-key smerge-mode-map (kbd "C-c n") 'smerge-next)
  (define-key smerge-mode-map (kbd "C-c p") 'smerge-prev)
  (define-key smerge-mode-map (kbd "C-c u") 'smerge-keep-upper)
  (define-key smerge-mode-map (kbd "C-c l") 'smerge-keep-lower)
  (define-key smerge-mode-map (kbd "C-c a") 'smerge-keep-all)
  (define-key smerge-mode-map (kbd "C-c b") 'smerge-keep-base)
  (define-key smerge-mode-map (kbd "C-c C-c") 'smerge-resolve))


;; Дополнительные инструменты
(use-package multiple-cursors
  :ensure t
  :bind ("C-x C-m" . mc/mark-all-like-this))

(use-package treemacs
  :ensure t
  :defer t
  :bind
  ("C-x t t" . treemacs)
  :config
  (setq treemacs-width 35))

(use-package treemacs-projectile
  :after (treemacs projectile))

(use-package treemacs-icons-dired
  :hook (dired-mode . treemacs-icons-dired-enable-once))

(use-package treemacs-all-the-icons
  :if (display-graphic-p)
  :config
  (treemacs-load-theme "all-the-icons"))

;; Создание директорий при необходимости
(make-directory (expand-file-name "backups/" user-emacs-directory) t)
(make-directory (expand-file-name "auto-saves/" user-emacs-directory) t)

;; Бэкапы в ~/.emacs.d/backups/
(setq backup-directory-alist
      `(("." . ,(expand-file-name "backups/" user-emacs-directory))))
(setq make-backup-files t)        ;; включить бэкапы
(setq backup-by-copying t)        ;; не перемещать оригиналы
(setq version-control t)          ;; версии бэкапов
(setq delete-old-versions t)      ;; удалять старые
(setq kept-new-versions 6)
(setq kept-old-versions 2)

;; Автосохранения в ~/.emacs.d/auto-saves/
(setq auto-save-file-name-transforms
      `((".*" ,(expand-file-name "auto-saves/" user-emacs-directory) t)))
(setq auto-save-default t)


(use-package terraform-mode
  :ensure t
  :hook (terraform-mode . lsp-deferred))

(use-package lsp-mode
  :ensure t)

(use-package company-terraform
  :ensure t
  :after terraform-mode
  :config
  (company-terraform-init))

(use-package magit
  :ensure t
  :config
  (global-set-key (kbd "C-x m") 'magit-status)
  (setq magit-clone-set-remote.pushDefault t))

;; (use-package vscode-dark-plus-theme
;;   :ensure t
;;   :config
;;   (load-theme 'vscode-dark-plus t))

(use-package vertico
  :ensure t
  :init (vertico-mode))
(use-package consult
  :ensure t
  :bind ("C-x b" . consult-buffer))

(use-package docker
  :ensure t
  :bind ("C-c d" . docker))

;; Настройки для TRAMP и LSP
(use-package exec-path-from-shell
  :ensure t
  :config
  (when (or (daemonp) (display-graphic-p))
    (exec-path-from-shell-initialize)))
(setq lsp-shell "/bin/bash")
(setq tramp-remote-shell "/bin/bash --login -i")
(setq tramp-shell-prompt-pattern ".*[#$%>] *")
(setq tramp-default-method "ssh")
(setq tramp-verbose 6)

(setq read-process-output-max (* 1024 2048)) ;; 2MB для чтения данных от сервера

(use-package window-numbering
  :ensure t
  :config
  (window-numbering-mode 1))

(dotimes (i 9)
  (let ((n (+ i 1)))
    (global-set-key (kbd (format "s-%d" n))
                    `(lambda () (interactive) (tab-bar-select-tab ,n)))))

(setq split-width-threshold 250   ;; окно должно быть минимум 200 колонок шириной
      split-height-threshold 80) ;; и минимум 80 строк высотой


;; Быстрое открытие удалённых проектов
(defun my/open-remote-project ()
  "Быстро открыть удалённый проект через SSH+Tramp с автодополнением и запуском bash."
  (interactive)
  (let* ((servers '("antrwdev"))
         (server (completing-read "Server: " servers nil nil nil nil (car servers)))
         (default-path (cond
                        ((string= server "antrwdev") "/home/AntrwEls")
                        (t "~/")))
         (path (read-string (format "Remote path [%s]: " default-path)
                            nil nil default-path))
         (remote-path (format "/ssh:%s:%s" server (expand-file-name path))))
    (if (file-remote-p remote-path)
        (progn
          (dired remote-path)
          (let ((default-directory remote-path))
            (comint-send-string (get-buffer-process (current-buffer))
                                "exec bash -l\n")))
      (message "Invalid remote path"))))

(global-set-key (kbd "C-c r") 'my/open-remote-project)
(global-set-key (kbd "C-c ]") 'open_initel_config)

;; Выравнивание комментариев в Ansible
(defun align-ansible-comments (start end)
  "Align comments in YAML playbooks after key: value # comment."
  (interactive "r")
  (align-regexp start end ":\\s-*[^#\n]+\\(\\s-*\\)#\\s-*" 1 1 t))

(global-set-key (kbd "C-c a") 'align-ansible-comments)

;; Настройки пакетов
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(@ ansible company company-lsp company-terraform deadgrep docker
       doom-themes flycheck-phpstan flycheck-terraform go-mode
       groovy-mode jinja2-mode js2-mode json-mode lsp-mode lsp-ui
       magit multiple-cursors php-auto-yasnippets php-mode projectile
       reformatter terraform-mode tree-sitter treemacs-all-the-icons
       treemacs-icons-dired treemacs-projectile typescript-mode
       vscode-dark-plus-theme vterm window-numbering yaml-mode
       yaml-pro yasnippet yasnippet-snippets)))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

;; Разрешить команды для региона
(put 'downcase-region 'disabled nil)
(put 'upcase-region 'disabled nil)

(use-package doom-themes
  :ensure t
  :config
  ;; Global settings (defaults)
  (setq doom-themes-enable-bold t    ; if nil, bold is universally disabled
        doom-themes-enable-italic t) ; if nil, italics is universally disabled
  (load-theme 'doom-one t)

  ;; Enable flashing mode-line on errors
  (doom-themes-visual-bell-config)
  ;; Enable custom neotree theme (nerd-icons must be installed!)
  (doom-themes-neotree-config)
  ;; or for treemacs users
  (setq doom-themes-treemacs-theme "doom-atom") ; use "doom-colors" for less minimal icon theme
  (doom-themes-treemacs-config)
  ;; Corrects (and improves) org-mode's native fontification.
  (doom-themes-org-config))

(setq doom-theme 'doom-dracula)

;;; php-config.el --- PHP configuration -*- lexical-binding: t; -*-

;; Пакеты:
(use-package php-mode
  :ensure t
  :hook ((php-mode . lsp)
         (php-mode . company-mode)
         (php-mode . flycheck-mode)
         (php-mode . php-enable-format-on-save))
  :config
  (setq php-mode-coding-style 'psr2)
  ;; Отключаем smartparens для php-mode (иначе дублируются скобки)
  (remove-hook 'php-mode-hook 'smartparens-mode))

(setq tags-table-list nil)  ;; Отключить использование tags

(setq read-process-output-max (* 1024 1024 4)) ;; 4 MB для LSP производительности

(use-package lsp-mode
  :ensure t
  :commands lsp
  :init
  (setq lsp-keymap-prefix "C-c l")
  :hook ((php-mode . lsp))
  :config
  (setq lsp-enable-snippet t
        lsp-enable-symbol-highlighting t
        lsp-headerline-breadcrumb-enable t
        lsp-enable-file-watchers nil
        lsp-before-save-edits t
        lsp-clients-php-language-server-command
        '("bash" "-c" "intelephense --stdio")))

(use-package lsp-ui
  :ensure t
  :commands lsp-ui-mode)

(use-package company
  :ensure t
  :hook (prog-mode . company-mode)
  :config
  (setq company-minimum-prefix-length 1
        company-idle-delay 0.0))

(use-package flycheck
  :ensure t
  :init (global-flycheck-mode))

(use-package reformatter
  :ensure t)

;; Настраиваем форматирование через php-cs-fixer
(reformatter-define php-cs-fixer-format
  :program "php-cs-fixer"
  :args '("fix" "--using-cache=no" "--no-interaction" "--quiet"))

(defun php-enable-format-on-save ()
  "Включить автоформатирование перед сохранением."
  (add-hook 'before-save-hook #'php-cs-fixer-format-buffer nil t))

;; Горячая клавиша для ручного форматирования
(global-set-key (kbd "C-c f") 'php-cs-fixer-format-buffer)

(defun my/yamlfmt-buffer ()
  (when (and (eq major-mode 'yaml-mode)
             (executable-find "yamlfmt"))
    (let* ((tmpfile (make-temp-file "yamlfmt" nil ".yaml"))
           (curbuf (current-buffer)))
      (write-region nil nil tmpfile)
      (with-temp-buffer
        (when (zerop (call-process "yamlfmt" nil t nil "-in" tmpfile))
          (erase-buffer)
          (insert-file-contents tmpfile)
          (copy-to-buffer curbuf (point-min) (point-max))))
      (delete-file tmpfile))))

(add-hook 'yaml-mode-hook
          (lambda ()
            (add-hook 'before-save-hook #'my/yamlfmt-buffer nil t)))

(provide 'php-config)
;;; php-config.el ends here

;; Режим автодополнения
(ido-mode t)
