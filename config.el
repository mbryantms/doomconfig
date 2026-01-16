;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!

;; Suppress cl-lib deprecation warnings (Doom handles cl-lib loading)
(setq byte-compile-warnings '(cl-functions))

;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
(setq doom-font (font-spec :family "NotoSansMono" :size 14))

;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'doom-gruvbox)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type 'relative)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `after!' block, otherwise Doom's defaults may override your settings. E.g.
;;
;;   (after! PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look up their documentation).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.


;;; --- Core Org Setup ---
(after! org
  ;; General settings
  (setq org-startup-indented t
        org-startup-folded 'showall
        org-hide-emphasis-markers t
        org-pretty-entities t
        org-ellipsis " ▾"
        org-hide-leading-stars t
        org-image-actual-width '(400)
        org-return-follows-link t)

  ;; TODO states
  (setq org-todo-keywords
        '((sequence "TODO(t)" "NEXT(n)" "INPROGRESS(i)" "WAITING(w@/!)" "SOMEDAY(s)"
           "|" "DONE(d!)" "CANCELLED(c@)")))

  ;; TODO colors
  (setq org-todo-keyword-faces
        '(("TODO" . (:foreground "#ff6b6b" :weight bold))
          ("NEXT" . (:foreground "#feca57" :weight bold))
          ("INPROGRESS" . (:foreground "#54a0ff" :weight bold))
          ("WAITING" . (:foreground "#c8d6e5" :weight bold))
          ("SOMEDAY" . (:foreground "#a29bfe" :weight bold))
          ("DONE" . (:foreground "#26de81" :weight bold))
          ("CANCELLED" . (:foreground "#636e72" :weight bold))))

  ;; Priorities
  (setq org-priority-highest ?A
        org-priority-lowest ?D
        org-priority-default ?C)

  ;; Tags - contexts, categories, and energy levels
  (setq org-tag-alist
        '(;; Mutually exclusive: work vs personal
          (:startgroup)
          ("@work" . ?w)
          ("@personal" . ?p)
          (:endgroup)

          ;; Context locations (mutually exclusive)
          (:startgroup)
          ("@home" . ?h)
          ("@office" . ?o)
          ("@errand" . ?e)
          ("@anywhere" . ?y)
          (:endgroup)

          ;; Work categories
          ("admin" . ?a)
          ("deepwork" . ?d)
          ("people" . ?P)
          ("strategy" . ?s)
          ("1on1" . ?1)

          ;; Personal categories
          ("family" . ?f)
          ("health" . ?l)
          ("finance" . ?n)
          ("learning" . ?r)
          ("hobby" . ?b)

          ;; Energy / Time
          ("quick" . ?k)
          ("focus" . ?F)
          ("lowenergy" . ?L)
          ("highenergy" . ?H)

          ;; Status modifiers
          ("blocked" . ?B)
          ("delegated" . ?D)
          ("recurring" . ?R)))


  ;; Agenda files - include people directory for 1:1 actions and meetings
  (setq org-agenda-files
        '("~/org/"
          "~/org/people/"
          "~/org/roam/daily/"
          "~/org/roam/meetings/"))

  ;; Stuck projects definition
  (setq org-stuck-projects
        '("+project/-DONE-CANCELLED" ("NEXT" "INPROGRESS") nil ""))

  ;; Log state changes to drawer
  (setq org-log-into-drawer t))

;;; --- org-modern (sleek appearance) ---
(use-package! org-modern
  :hook (org-mode . org-modern-mode)
  :config
  (setq org-modern-star '("◉" "○" "◈" "◇" "▸")
        org-modern-list '((?- . "•") (?+ . "◦") (?* . "‣"))
        org-modern-checkbox '((?X . "☑") (?- . "◐") (?\s . "☐"))
        org-modern-table t
        org-modern-tag t
        org-modern-priority t
        org-modern-todo t
        org-modern-timestamp t))


;;; --- org-appear (reveal markup at cursor) ---
(use-package! org-appear
  :hook (org-mode . org-appear-mode)
  :config
  (setq org-appear-autoemphasis t
        org-appear-autolinks t
        org-appear-autosubmarkers t))

;;; --- Olivetti (centered writing) ---
;; (use-package! olivetti
;;  :hook (org-mode . olivetti-mode)
;;  :config
;;  (setq olivetti-body-width 100))


;;; --- 1:1 Meeting System ---
(defvar my/people-directory "~/org/people/"
  "Directory for storing per-person org files.")

(defun my/slugify-name (name)
  "Convert NAME to slug: 'John Doe' -> 'john-doe'"
  (downcase (replace-regexp-in-string "\\s-+" "-" (string-trim name))))

(defun my/get-person-file (name)
  "Get the org file path for a person NAME."
  (expand-file-name (concat (my/slugify-name name) ".org") my/people-directory))

(defun my/get-existing-people ()
  "Return list of existing people from filenames in people directory."
  (when (file-directory-p my/people-directory)
    (mapcar (lambda (f)
              (capitalize (replace-regexp-in-string "-" " " (file-name-sans-extension f))))
            (directory-files my/people-directory nil "\\.org$"))))

(defun my/read-person-name ()
  "Prompt for a person name with completion from existing people."
  (completing-read "Person: " (my/get-existing-people) nil nil))

(defun my/ensure-person-file-structure (file name)
  "Ensure FILE has the proper structure for person NAME.
Creates file if it doesn't exist, and ensures required headings exist."
  (make-directory (file-name-directory file) t)
  (if (not (file-exists-p file))
      ;; Create new file with full structure
      (with-temp-file file
        (insert (format "#+title: %s\n#+filetags: :person:1on1:\n\n" name)
                "* Info\n:PROPERTIES:\n:ROLE:\n:COMPANY:\n:EMAIL:\n:RELATIONSHIP:\n:CADENCE: weekly\n:END:\n\n"
                "* Standing Topics\n- \n\n"
                "* Actions\n\n"
                "* Meetings\n"))
    ;; File exists - ensure required headings are present
    (with-current-buffer (find-file-noselect file)
      (save-excursion
        (goto-char (point-min))
        ;; Ensure Actions heading exists
        (unless (re-search-forward "^\\* Actions$" nil t)
          (goto-char (point-max))
          (insert "\n* Actions\n"))
        ;; Ensure Meetings heading exists
        (unless (progn (goto-char (point-min))
                       (re-search-forward "^\\* Meetings$" nil t))
          (goto-char (point-max))
          (insert "\n* Meetings\n"))
        (save-buffer)))))

(defun my/capture-1on1 ()
  "Capture a 1:1 meeting note for a person."
  (interactive)
  (let* ((name (my/read-person-name))
         (file (my/get-person-file name)))
    (my/ensure-person-file-structure file name)
    (let ((org-capture-templates
           `(("1" "1:1" entry (file+olp ,file "Meetings")
              ,(concat "* %<%Y-%m-%d %A> :1on1:\n"
                       ":PROPERTIES:\n"
                       ":ATTENDEES: " name "\n"
                       ":END:\n\n"
                       "** Check-in\n%?\n\n"
                       "** Their Updates\n\n"
                       "** My Updates\n\n"
                       "** Discussion\n\n"
                       "** Action Items\n")
              :prepend t :empty-lines 1))))
      (org-capture nil "1"))))

(defun my/capture-1on1-action ()
  "Capture an action item for a person's 1:1."
  (interactive)
  (let* ((name (my/read-person-name))
         (file (my/get-person-file name)))
    (my/ensure-person-file-structure file name)
    (let ((org-capture-templates
           `(("A" "Action" entry (file+olp ,file "Actions")
              "* TODO %? :1on1:\nDEADLINE: %^{Deadline}t\n%U" :prepend t))))
      (org-capture nil "A"))))

(defun my/goto-person-file ()
  "Open a person's org file with completion."
  (interactive)
  (let* ((name (my/read-person-name))
         (file (my/get-person-file name)))
    (my/ensure-person-file-structure file name)
    (find-file file)))

(defun my/1on1-prep ()
  "Prepare for a 1:1 by showing the person's file and their pending actions."
  (interactive)
  (let* ((name (my/read-person-name))
         (file (my/get-person-file name)))
    (my/ensure-person-file-structure file name)
    (delete-other-windows)
    (find-file file)
    ;; Go to Actions section
    (goto-char (point-min))
    (when (re-search-forward "^\\* Actions$" nil t)
      (org-show-subtree))
    ;; Show agenda in side window with this person's actions
    (split-window-right)
    (other-window 1)
    (let ((org-agenda-files (list file)))
      (org-agenda nil "t"))))


;;; --- General Meeting System (non-1:1) ---
(defvar my/meetings-directory "~/org/roam/meetings/"
  "Directory for storing individual meeting org-roam files.")

(defun my/capture-meeting-file ()
  "Create and return path for a new meeting file.
Prompts for meeting title and creates timestamped org-roam file."
  (let* ((title (read-string "Meeting title: "))
         (slug (my/slugify-name title))
         (timestamp (format-time-string "%Y%m%d%H%M%S"))
         (filename (concat timestamp "-" slug ".org"))
         (filepath (expand-file-name filename my/meetings-directory)))
    (make-directory my/meetings-directory t)
    ;; Create the file with org-roam header
    (with-temp-file filepath
      (insert (format ":PROPERTIES:\n:ID:       %s\n:END:\n" (org-id-uuid))
              (format "#+title: %s\n" title)
              (format "#+date: %s\n" (format-time-string "[%Y-%m-%d %a %H:%M]"))
              "#+filetags: :meeting:\n\n"))
    filepath))

(defun my/goto-meeting-file ()
  "Open a meeting file with completion from existing meetings."
  (interactive)
  (let* ((files (directory-files my/meetings-directory nil "\\.org$"))
         (choices (mapcar (lambda (f)
                            (cons (replace-regexp-in-string
                                   "^[0-9]+-\\(.*\\)\\.org$" "\\1"
                                   (replace-regexp-in-string "-" " " f))
                                  f))
                          files))
         (choice (completing-read "Meeting: " (mapcar #'car choices)))
         (file (cdr (assoc choice choices))))
    (when file
      (find-file (expand-file-name file my/meetings-directory)))))

(defun my/meetings-dashboard ()
  "Show a dashboard of recent meetings with calendar and list view."
  (interactive)
  (delete-other-windows)
  ;; Show calendar in top window
  (calendar)
  (split-window-below)
  (other-window 1)
  ;; Show meetings agenda in bottom window
  (let ((org-agenda-files (list my/meetings-directory "~/org/people/")))
    (org-agenda nil "M")))

(defun my/list-recent-meetings (&optional days)
  "List meetings from the last DAYS days (default 30).
Opens a buffer with clickable meeting links."
  (interactive "P")
  (let* ((days (or days 30))
         (cutoff (time-subtract (current-time) (days-to-time days)))
         (files (directory-files my/meetings-directory t "\\.org$"))
         (recent-meetings '()))
    ;; Filter and sort meeting files by date
    (dolist (file files)
      (let* ((mtime (nth 5 (file-attributes file)))
             (basename (file-name-nondirectory file)))
        (when (time-less-p cutoff mtime)
          (push (cons mtime file) recent-meetings))))
    (setq recent-meetings (sort recent-meetings (lambda (a b) (time-less-p (car b) (car a)))))
    ;; Display in a buffer
    (with-current-buffer (get-buffer-create "*Recent Meetings*")
      (read-only-mode -1)
      (erase-buffer)
      (insert (format "=== Meetings from last %d days ===\n\n" days))
      (dolist (meeting recent-meetings)
        (let* ((file (cdr meeting))
               (title (with-temp-buffer
                        (insert-file-contents file nil 0 500)
                        (if (re-search-forward "^#\\+title: \\(.+\\)" nil t)
                            (match-string 1)
                          (file-name-sans-extension (file-name-nondirectory file)))))
               (date (format-time-string "%Y-%m-%d %a" (car meeting))))
          (insert-button (format "[%s] %s" date title)
                         'action (lambda (_) (find-file file))
                         'file file
                         'follow-link t)
          (insert "\n")))
      (goto-char (point-min))
      (read-only-mode 1)
      (local-set-key "q" 'quit-window)
      (switch-to-buffer (current-buffer)))))


;;; --- Org-roam (knowledge management) ---
(after! org-roam
  (setq org-roam-directory "~/org/roam/"
        org-roam-db-location "~/org/roam/org-roam.db"
        org-roam-completion-everywhere t
        org-roam-dailies-directory "daily/")

  ;; Templates for new nodes
  (setq org-roam-capture-templates
        '(("d" "Default" plain "%?"
           :target (file+head "%<%Y%m%d%H%M%S>-${slug}.org"
                              "#+title: ${title}\n#+date: %U\n#+filetags:\n\n")
           :unnarrowed t)

          ("p" "Project" plain "* Overview\n%?\n\n* Goals\n\n* Resources\n\n* Log\n"
           :target (file+head "projects/%<%Y%m%d%H%M%S>-${slug}.org"
                              "#+title: ${title}\n#+date: %U\n#+filetags: :project:\n\n")
           :unnarrowed t)

          ("m" "Meeting" plain "* Attendees\n- %?\n\n* Agenda\n\n* Notes\n\n* Actions\n"
           :target (file+head "meetings/%<%Y%m%d%H%M%S>-${slug}.org"
                              "#+title: ${title}\n#+date: %U\n#+filetags: :meeting:\n\n")
           :unnarrowed t)

          ("r" "Reference" plain "* Source\n%?\n\n* Summary\n\n* Key Points\n\n* Thoughts\n"
           :target (file+head "references/%<%Y%m%d%H%M%S>-${slug}.org"
                              "#+title: ${title}\n#+date: %U\n#+filetags: :reference:\n\n")
           :unnarrowed t)

          ("c" "Concept" plain "%?"
           :target (file+head "concepts/%<%Y%m%d%H%M%S>-${slug}.org"
                              "#+title: ${title}\n#+date: %U\n#+filetags: :concept:\n\n")
           :unnarrowed t)))

  ;; Dailies templates - enhanced with structure
  (setq org-roam-dailies-capture-templates
        '(("d" "Default" entry "* %<%H:%M> %?"
           :target (file+head "%<%Y-%m-%d>.org"
                              "#+title: %<%Y-%m-%d %A>\n#+filetags: :daily:\n\n* Priorities\n1. \n2. \n3. \n\n* Schedule\n\n* Journal\n\n* Reflection\n"))

          ("t" "Task" entry "* TODO %?"
           :target (file+head "%<%Y-%m-%d>.org"
                              "#+title: %<%Y-%m-%d %A>\n#+filetags: :daily:\n\n"))

          ("j" "Journal" entry "* %<%H:%M> Journal\n%?"
           :target (file+head "%<%Y-%m-%d>.org"
                              "#+title: %<%Y-%m-%d %A>\n#+filetags: :daily:\n\n"))

          ("m" "Meeting" entry "* %<%H:%M> Meeting: %^{Title}\n** Attendees\n- %?\n** Notes\n\n** Actions\n"
           :target (file+head "%<%Y-%m-%d>.org"
                              "#+title: %<%Y-%m-%d %A>\n#+filetags: :daily:\n\n")))))


;;; --- Org-roam-ui (graph visualization) ---
(use-package! org-roam-ui
  :after org-roam
  :config
  (setq org-roam-ui-sync-theme t
        org-roam-ui-follow t
        org-roam-ui-update-on-save t))

;;; --- Consult-org-roam (better search) ---
(use-package! consult-org-roam
  :after org-roam
  :config
  (consult-org-roam-mode 1)
  (setq consult-org-roam-grep-func #'consult-ripgrep
        consult-org-roam-buffer-narrow-key ?r))

;;; --- Org Capture Templates ---
(after! org
  (setq org-capture-templates
        '(;; Quick capture to inbox
          ("t" "Todo (Inbox)" entry (file+headline "~/org/inbox.org" "Inbox")
           "* TODO %?\n%U\n%a" :prepend t)

          ;; Quick task with deadline
          ("T" "Todo with Deadline" entry (file+headline "~/org/inbox.org" "Inbox")
           "* TODO %? \nDEADLINE: %^{Deadline}t\n%U" :prepend t)

          ;; Notes
          ("n" "Note" entry (file+headline "~/org/notes.org" "Notes")
           "* %?\n%U\n" :prepend t)

          ;; Meeting (ad-hoc, not 1:1) - uses org-roam for individual files
          ;; Use SPC n z m for 1:1 meetings (goes to person file)
          ("m" "Meeting" entry (file my/capture-meeting-file)
           "* Attendees\n- %?\n\n* Agenda\n\n* Notes\n\n* Actions\n" :prepend t)

          ;; Idea capture
          ("i" "Idea" entry (file+headline "~/org/ideas.org" "Ideas")
           "* %?\n%U\n" :prepend t)

          ;; Someday/Maybe
          ("s" "Someday" entry (file+headline "~/org/someday.org" "Someday")
           "* SOMEDAY %?\n%U\n" :prepend t)

          ;; Weekly Review
          ("w" "Weekly Review" entry (file+olp+datetree "~/org/reviews.org")
           "* Weekly Review %<%Y-W%V>\n** Wins\n- %?\n** Challenges\n- \n** Lessons\n- \n** Next Week Focus\n1. \n2. \n3. \n"))))


;;; --- Org Agenda & Super Agenda ---
(after! org-agenda
  (setq org-agenda-span 'week
        org-agenda-start-day nil
        org-agenda-start-on-weekday nil
        org-agenda-skip-scheduled-if-done t
        org-agenda-skip-deadline-if-done t
        org-agenda-include-deadlines t
        org-agenda-window-setup 'current-window
        org-agenda-prefix-format '((agenda . " %i %-12:c%?-12t% s")
                                   (todo . " %i %-12:c")
                                   (tags . " %i %-12:c")
                                   (search . " %i %-12:c"))))

(use-package! org-super-agenda
  :after org-agenda
  :hook (org-agenda-mode . org-super-agenda-mode)
  :config
  ;; Fix evil navigation in super-agenda headers
  (setq org-super-agenda-header-map (make-sparse-keymap))

  ;; Default grouping for standard agenda views
  (setq org-super-agenda-groups
        '((:name "Overdue"
           :deadline past
           :scheduled past
           :face (:foreground "#ff6b6b")
           :order 0)
          (:name "Due Today"
           :deadline today
           :order 1)
          (:name "Scheduled Today"
           :scheduled today
           :order 2)
          (:name "In Progress"
           :todo "INPROGRESS"
           :order 3)
          (:name "Important"
           :priority "A"
           :order 4)
          (:name "Next Actions"
           :todo "NEXT"
           :order 5)
          (:name "1:1 Actions"
           :tag "1on1"
           :order 6)
          (:name "Blocked"
           :tag "blocked"
           :order 7)
          (:name "Waiting"
           :todo "WAITING"
           :order 8)
          (:name "Delegated"
           :tag "delegated"
           :order 9)
          (:name "Tasks"
           :todo "TODO"
           :order 10)
          (:name "Someday"
           :todo "SOMEDAY"
           :order 99))))

;; Custom agenda commands - use appendq! to add to Doom's defaults
(after! org-agenda
  (appendq! org-agenda-custom-commands
            ;; Use backquote to allow proper quoting of symbols
            `(;; === DAILY DASHBOARD ===
              ("d" "Dashboard"
               ((agenda "" ((org-agenda-span 1)))
                (alltodo "" ((org-agenda-overriding-header "Active Work")))))

              ;; === CONTEXT VIEWS ===
              ("c" . "Context")
              ("cw" "Work Tasks" tags-todo "+@work")
              ("cp" "Personal Tasks" tags-todo "+@personal")
              ("ch" "At Home" tags-todo "+@home")
              ("co" "At Office" tags-todo "+@office")
              ("ce" "Errands" tags-todo "+@errand")
              ("ca" "Anywhere" tags-todo "+@anywhere")

              ;; === ENERGY-BASED VIEWS ===
              ("e" . "Energy")
              ("eq" "Quick Wins" tags-todo "+quick")
              ("ef" "Deep Focus" tags-todo "+deepwork|+focus")
              ("el" "Low Energy" tags-todo "+lowenergy")
              ("eh" "High Energy" tags-todo "+highenergy")

              ;; === PEOPLE / 1:1 ===
              ("p" . "People")
              ("pa" "All 1:1 Actions" tags-todo "+1on1"
               ((org-agenda-files '("~/org/people/" "~/org/"))))
              ("pp" "People Files" alltodo ""
               ((org-agenda-files '("~/org/people/"))))

              ;; === GTD WORKFLOW ===
              ("g" . "GTD")
              ("gi" "Inbox" alltodo ""
               ((org-agenda-files '("~/org/inbox.org"))
                (org-agenda-overriding-header "Inbox - Process These")))
              ("gn" "Next Actions" todo "NEXT")
              ("gp" "In Progress" todo "INPROGRESS")
              ("gw" "Waiting For" todo "WAITING")
              ("gs" "Someday/Maybe" todo "SOMEDAY")
              ("gd" "Delegated" tags-todo "+delegated")

              ;; === WEEKLY REVIEW ===
              ("w" "Weekly Review"
               ((agenda "" ((org-agenda-span 7)
                            (org-agenda-start-on-weekday 1)))
                (todo "WAITING" ((org-agenda-overriding-header "Waiting For")))
                (todo "NEXT" ((org-agenda-overriding-header "Next Actions")))
                (todo "SOMEDAY" ((org-agenda-overriding-header "Someday/Maybe")))
                (tags-todo "+1on1" ((org-agenda-overriding-header "1:1 Actions")
                                    (org-agenda-files '("~/org/people/"))))))

              ;; === FOCUS MODES ===
              ("f" . "Focus")
              ("fd" "Today" agenda ""
               ((org-agenda-span 1)))
              ("fw" "This Week" agenda ""
               ((org-agenda-span 7)))

              ;; === MEETINGS ===
              ("M" "All Meetings"
               ((tags "meeting"
                      ((org-agenda-overriding-header "General Meetings")
                       (org-agenda-files '("~/org/roam/meetings/"))))
                (tags "1on1"
                      ((org-agenda-overriding-header "1:1 Meetings")
                       (org-agenda-files '("~/org/people/")))))))))


;;; --- Refiling ---
(after! org
  (setq org-refile-targets '((nil :maxlevel . 3)
                             (org-agenda-files :maxlevel . 3))
        org-refile-use-outline-path 'file
        org-outline-path-complete-in-steps nil
        org-refile-allow-creating-parent-nodes 'confirm))

;;; --- Archiving ---
(after! org
  (setq org-archive-location "~/org/.archive/%s_archive::"
        org-archive-save-context-info '(time file olpath category todo itags)))

;;; --- Attachment Management ---
(after! org
  (setq org-attach-id-dir (expand-file-name ".attach/" org-directory)
        org-attach-dir-relative t
        org-attach-store-link-p 'attached
        org-attach-use-inheritance t
        org-attach-preferred-new-method 'id
        org-attach-auto-tag "ATTACH"))  ; Add :ATTACH: tag to headings

;; Auto-insert link after attaching a file
(defun my/org-attach-and-insert-link ()
  "Attach a file and insert a link to it."
  (interactive)
  (call-interactively #'org-attach-attach)
  ;; Insert link to most recent attachment
  (when-let* ((dir (org-attach-dir))
              (files (org-attach-file-list dir))
              (latest (car (last files))))
    (save-excursion
      (org-end-of-meta-data t)
      (unless (bolp) (insert "\n"))
      (insert (format "[[attachment:%s]]\n" latest)))
    (message "Attached and linked: %s" latest)))

(after! org-download
  (setq org-download-method 'attach
        org-download-heading-lvl nil
        org-download-timestamp "%Y%m%d_%H%M%S_"
        org-download-screenshot-method "maim -s %s"
        ;; Auto-insert link for images
        org-download-link-format "[[attachment:%s]]\n"
        org-download-abbreviate-filename-function #'file-name-nondirectory))

;;; --- PDF Annotation with org-noter ---
(after! org-noter
  (setq org-noter-notes-search-path (list org-roam-directory org-directory)
        org-noter-auto-save-last-location t
        org-noter-separate-notes-from-heading t
        org-noter-always-create-frame nil
        org-noter-kill-frame-at-session-end nil))

(defun my/org-noter-create-roam-note ()
  "Create an org-roam note for the current PDF and start org-noter."
  (interactive)
  (let* ((pdf-file (buffer-file-name))
         (pdf-name (file-name-sans-extension (file-name-nondirectory pdf-file)))
         (title (read-string "Note title: " pdf-name)))
    (org-roam-capture-
     :node (org-roam-node-create :title title)
     :templates
     `(("n" "noter" plain
        ,(concat "#+title: ${title}\n#+date: %U\n#+filetags: :reference:pdf:\n\n"
                 "* Source\n:PROPERTIES:\n:NOTER_DOCUMENT: " pdf-file "\n:END:\n\n* Notes\n%?")
        :target (file+head "references/%<%Y%m%d%H%M%S>-${slug}.org" "")
        :unnarrowed t)))))

;;; --- Attachment Keybindings ---
(after! org
  (map! :map org-mode-map
        :localleader
        (:prefix ("a" . "attachments")
         :desc "Attach file + link"    "f" #'my/org-attach-and-insert-link
         :desc "Attach (no link)"      "F" #'org-attach-attach
         :desc "Attach from URL"       "u" #'org-attach-url
         :desc "Reveal attach dir"     "v" #'org-attach-reveal
         :desc "Delete attachment"     "d" #'org-attach-delete-one
         :desc "Open attachment"       "o" #'org-attach-open
         :desc "Insert link to attach" "l" #'org-attach-open-link)))

(after! pdf-tools
  (map! :map pdf-view-mode-map
        :localleader
        (:prefix ("n" . "noter")
         :desc "Start org-noter"       "n" #'org-noter
         :desc "Create roam note"      "r" #'my/org-noter-create-roam-note
         :desc "Insert note"           "i" #'org-noter-insert-note
         :desc "Insert precise note"   "I" #'org-noter-insert-precise-note)))


;;; --- LaTeX preview ---
(use-package! org-fragtog
  :hook (org-mode . org-fragtog-mode))

(use-package! pomm
  :commands (pomm pomm-third-time)
  :config
  (pomm-mode-line-mode))

;;; --- Daily Workflow Helpers ---
(defun my/daily-start ()
  "Morning workflow: daily note + dashboard side by side."
  (interactive)
  (delete-other-windows)
  (org-roam-dailies-goto-today)
  (split-window-right)
  (other-window 1)
  (org-agenda nil "d"))

(defun my/daily-end ()
  "Evening reflection in today's daily note."
  (interactive)
  (org-roam-dailies-goto-today)
  (goto-char (point-max))
  (unless (search-backward "* Reflection" nil t)
    (insert "\n* Reflection\n** What went well?\n\n** What to improve?\n"))
  (search-forward "went well" nil t)
  (end-of-line)
  (insert "\n- "))

;;; --- Keybindings ---
;; Custom agenda views accessible via SPC n a (org-agenda) then:
;;   d - Dashboard,  W - Weekly review,  P - People actions
;;   g - GTD prefix (gi/gn/gw/gs),  c - Context prefix (cw/ch/ce)

;; Add custom functions to Doom's existing prefixes
(after! org
  (map! :leader
        (:prefix-map ("n" . "notes")
                     ;; 1:1 / People functions (person-centric meetings)
                     (:prefix ("z" . "1:1/people")
                      :desc "1:1 prep view"     "p" #'my/1on1-prep
                      :desc "New 1:1 meeting"   "m" #'my/capture-1on1
                      :desc "1:1 action item"   "a" #'my/capture-1on1-action
                      :desc "Goto person file"  "g" #'my/goto-person-file)
                     ;; General meetings (non-1:1, individual roam files)
                     (:prefix ("M" . "meetings")
                      :desc "Meetings dashboard" "d" #'my/meetings-dashboard
                      :desc "Goto meeting file"  "g" #'my/goto-meeting-file
                      :desc "All meetings view"  "a" (cmd! (org-agenda nil "M"))
                      :desc "Recent meetings"    "r" #'my/list-recent-meetings)
                     ;; Daily workflow
                     :desc "Start day workflow" "1" #'my/daily-start
                     :desc "End day reflection" "0" #'my/daily-end)))

;; Extend org-roam bindings
(after! org-roam
  (map! :leader
        (:prefix ("n" . "notes")
                 (:prefix ("r" . "roam")
                  :desc "Roam UI graph"     "u" #'org-roam-ui-open
                  :desc "Consult search"    "/" #'consult-org-roam-search))))

;;; --- Auto-save (super-save) ---
(use-package! super-save
  :config
  (setq super-save-auto-save-when-idle t
        super-save-idle-duration 30
        super-save-remote-files nil)
  (super-save-mode 1))

;;; --- Web Capture with org-protocol ---
(use-package! org-protocol
  :defer t
  :config
  (setq org-protocol-default-template-key "b"))

(defvar my/web-archive-directory "~/org/roam/web-archive/"
  "Directory for web archive files.")

(defun my/web-capture-fetch-as-org (url)
  "Fetch URL and convert to org using pandoc."
  (let ((temp-file (make-temp-file "web-" nil ".html")))
    (unwind-protect
        (progn
          (call-process "curl" nil `(:file ,temp-file) nil "-sL" "-A" "Mozilla/5.0" url)
          (with-temp-buffer
            (call-process "pandoc" nil t nil "-f" "html" "-t" "org" "--wrap=none" temp-file)
            ;; Clean up excessive blank lines
            (goto-char (point-min))
            (while (re-search-forward "\n\\{3,\\}" nil t)
              (replace-match "\n\n"))
            (buffer-string)))
      (delete-file temp-file))))

;;; --- Web Capture Templates ---
;; Using 'b' prefix for browser/web captures to avoid conflict with 'w' (Weekly Review)
(after! org
  (add-to-list 'org-capture-templates
               '("b" "Browser Selection" entry
                 (file+headline "~/org/inbox.org" "Web Captures")
                 "* %:description\n:PROPERTIES:\n:URL: %:link\n:CAPTURED: %U\n:END:\n\n%:initial\n\n** My Notes\n%?"
                 :prepend t) t)

  (add-to-list 'org-capture-templates
               '("B" "Browser Archive (full)" entry
                 (file+headline "~/org/inbox.org" "Web Archives")
                 "* %:description\n:PROPERTIES:\n:URL: %:link\n:CAPTURED: %U\n:END:\n\n%(my/web-capture-fetch-as-org \"%:link\")\n\n** My Notes\n%?"
                 :prepend t) t)

  (add-to-list 'org-capture-templates
               '("l" "Link from browser" entry
                 (file+headline "~/org/inbox.org" "Links")
                 "* [[%:link][%:description]]\n%U\n%?"
                 :prepend t) t))

;;; --- org-roam Web Archive ---
(after! org-roam
  (setq org-roam-capture-ref-templates
        '(("r" "ref" plain "%?"
           :target (file+head "references/%<%Y%m%d%H%M%S>-${slug}.org"
                              ":PROPERTIES:\n:ROAM_REFS: ${ref}\n:END:\n#+title: ${title}\n#+date: %U\n#+filetags: :reference:\n\n")
           :unnarrowed t)
          ("w" "Web Archive" plain
           "* Content\n%(my/web-capture-fetch-as-org \"${ref}\")\n\n* Notes\n%?"
           :target (file+head "web-archive/%<%Y%m%d%H%M%S>-${slug}.org"
                              ":PROPERTIES:\n:ROAM_REFS: ${ref}\n:END:\n#+title: ${title}\n#+date: %U\n#+filetags: :web:archive:\n\n")
           :unnarrowed t))))

;;; --- Web Capture Keybindings ---
(defun my/capture-url-from-clipboard ()
  "Archive a URL from clipboard as org-roam node."
  (interactive)
  (let ((url (current-kill 0)))
    (if (string-match-p "^https?://" url)
        (let ((title (read-string "Title: ")))
          (org-roam-capture-
           :node (org-roam-node-create :title title)
           :info (list :ref url)
           :templates org-roam-capture-ref-templates
           :keys "w"))
      (user-error "Clipboard doesn't contain a URL"))))

(map! :leader
      (:prefix ("n" . "notes")
               (:prefix ("w" . "web")
                :desc "Capture URL from clipboard" "c" #'my/capture-url-from-clipboard
                :desc "Browse web archives"        "o" (cmd! (doom-project-browse (expand-file-name "web-archive/" org-roam-directory))))))

;;; --- Theme tweaks for org ---
(custom-set-faces!
  '(org-level-1 :height 1.3 :weight bold)
  '(org-level-2 :height 1.2 :weight bold)
  '(org-level-3 :height 1.1 :weight bold)
  '(org-document-title :height 1.5 :weight bold))
