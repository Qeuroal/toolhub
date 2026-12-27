.PHONY: h help \
	gm gitmerge

h help:
	bash ./install.sh -h

GITMERGE_INFO ?=
MERGE_MSG = merge dev$(if $(GITMERGE_INFO), ($(GITMERGE_INFO)))
MASTER_WT = $(shell git worktree list --porcelain | awk '/^worktree / {p=substr($$0,10)} /^branch refs\/heads\/master$$/ {print p; exit}')
ifneq ($(filter gm gitmerge,$(MAKECMDGOALS)),)
gm gitmerge:
ifneq ($(MASTER_WT),)
	@git -C "$(MASTER_WT)" pull --ff-only
	@git -C "$(MASTER_WT)" merge --no-ff -m "$(MERGE_MSG)" dev
	@git -C "$(MASTER_WT)" push
else
	@git switch master && \
		git pull --ff-only && \
		git merge --no-ff -m "$(MERGE_MSG)" dev && \
		git push && \
		git switch dev
endif
endif

gsu gitsubmoduleupdate:
	git submodule init
	git submodule update

gsr gitsubmoduleremote:
	# `git submodule update` restores the submodule version in the remote repository
	git submodule update --remote
