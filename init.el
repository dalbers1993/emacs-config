;; MELPA channel hinzufügen für mehr packages
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)


;; Theme einstellen
(add-to-list 'custom-theme-load-path "~/.emacs.d/themes")
(load-theme 'dracula t)
;(load-theme 'mytheme t) ;das überschreibt nur die faces, die ich definiere, das heißt dracula ist backup

;; Grundsätzliche  Konfigurationen
(use-package emacs
  :config
  (setq ring-bell-function 'ignore)
  (global-visual-line-mode 1)
  (global-display-line-numbers-mode 1)
  (global-hl-line-mode 1)
  (repeat-mode 1)
  (scroll-bar-mode 0)
  (tool-bar-mode 0)
  (savehist-mode 1)
  (save-place-mode 1)
  (menu-bar-mode 0)
  (cua-mode 1) 
  (set-language-environment "UTF-8")
  (add-to-list 'default-frame-alist '(fullscreen . maximized)))

;; Automatisch Autocompletion starten
(use-package company
  :ensure t
  :hook (after-init . global-company-mode))

;; Git
(use-package magit
  :ensure t
  :defer t)

;; Move current line  up or down
(use-package move-text
  :ensure t
  :config
  (move-text-default-bindings))


;; Vertico
(use-package vertico
  :ensure t
  :init
  (vertico-mode))

;; R-Einestellungen
(use-package ess
  :ensure t
  :config
  (setq inferior-ess-r-program "C:/Program Files/R/R-4.4.2/bin/R.exe" ; R-Path angeben
	inferior-ess-r-help-command "utils::help(\"%s\")\n" ; R-Hilfe in Emacs anzeigen, nicht im Browser
	ess-R-font-lock-keywords ; Keywords farbig darstellen
        '((ess-R-fl-keyword:keywords . t)
          (ess-R-fl-keyword:constants . t)
          (ess-R-fl-keyword:modifiers . t)
          (ess-R-fl-keyword:fun-defs . t)
          (ess-R-fl-keyword:assign-ops . t)
          (ess-R-fl-keyword:%op% . t)
          (ess-fl-keyword:fun-calls . t)
          (ess-fl-keyword:numbers)
          (ess-fl-keyword:operators)
          (ess-fl-keyword:delimiters)
          (ess-fl-keyword:=)
          (ess-R-fl-keyword:F&T . t))))


;; nächste Zeilen sind damit weiterhin Ctrl+Enter in Ess funktioniert
(with-eval-after-load 'ess-r-mode
  (define-key cua-global-keymap (kbd "C-<return>") nil)
  (define-key ess-r-mode-map (kbd "C-<return>")
   #'ess-eval-line-and-step))

;; Quarto nicht automatisch den Process buffern
(use-package quarto-mode
  :ensure t
  :defer t
  :custom
  (quarto-preview-display-buffer nil))


;; Latex-Einstellungen
(use-package tex
  :ensure auctex
  :defer t
  :config
  (setq TeX-auto-save t
        TeX-parse-self t
        TeX-save-query nil
        LaTeX-csquotes-open-quote "\\enquote{"
        LaTeX-csquotes-close-quote "}"
        LaTeX-csquotes-quote-after-quote nil
        TeX-view-program-selection '((output-pdf "PDF Tools"))
        TeX-source-correlate-mode t
        TeX-source-correlate-method 'synctex
        TeX-source-correlate-start-server t
	TeX-insert-braces t)
  (add-hook 'TeX-after-compilation-finished-functions #'TeX-revert-document-buffer)
  (add-hook 'LaTeX-mode-hook #'TeX-source-correlate-mode))

;; Reftex
(use-package reftex
  :ensure nil
  :hook (LaTeX-mode . turn-on-reftex)
  :custom
  (reftex-plug-into-AUCTeX t))

(use-package company-reftex
  :ensure t
  :after (company)
  :hook
  (LaTeX-mode . (lambda ()
                  (setq-local company-backends
                              '(company-reftex-citations
                                company-reftex-labels
                                company-capf
                                company-dabbrev)))))


;; PDF Tools als PDF-Viewer
(use-package pdf-tools
  :ensure t
  :magic ("%PDF" . pdf-view-mode)
  :config
  (pdf-tools-install :no-query)
  :hook
  (pdf-view-mode . (lambda () (display-line-numbers-mode 0)))
  :custom
  (pdf-view-display-size 'fit-height))

;;YAsnippets
(use-package yasnippet
  :ensure t
  :hook (LaTeX-mode . yas-minor-mode)
  :config
  (yas-reload-all))

;;dashboard
(use-package dashboard
  :ensure t
  :custom
  (dashboard-center-content t)
  (dashboard-items '((recents . 5)
			  (bookmarks . 5)))
  :config
  (dashboard-setup-startup-hook))
  
;; Geöffnete Buffer und Fenster beim Neustart wiederherstellen
;; das muss ganz runter, weil sonst die anderen Einstellungen  beim init nicht geladen werden
;(desktop-save-mode 1)
;(desktop-read)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(auctex autothemer benchmark-init company company-auctex
	    company-reftex dashboard dracula-theme ess jinx magit
	    move-text pdf-tools quarto-mode vertico yasnippet)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
