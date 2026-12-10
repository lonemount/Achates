# Targets and budgets are fixed by PLAN §10. Each target has a one-line description in a `## ` comment after it;
# `make help` prints them. Run everything in the agent image: ops/sh make <target>  (ops/gate runs the gate).
.PHONY: help bootstrap t0 gate deep proofs mutate corpus check-promise check-roles approve-promise

help:            ## list the targets, variables and where to run them
	@echo "Run every target in the agent image, from the repository root: ops/sh make <target>  (ops/gate runs the gate)."
	@echo
	@echo "targets:"
	@grep -E '^[a-z0-9-]+:.*## ' Makefile | sed -E 's/^([a-z0-9-]+):[^#]*## /  \1\t/' | expand -t 20
	@echo
	@echo "variables:"
	@echo "  AFFECTED=1         make deep: limit to what changed since main (AFFECTED_SINCE=<rev> for another base; "achates affected" says what)"
	@echo "  DEEP_MUTATION=later make deep: defer the whole route's mutation analysis (skipped LATER); unset or empty runs it; other values exit 2; affected route unchanged"
	@echo "  ACHATES_CACHE=dir  memo cache for diff, conformance, evidence, gen and eval-corpus (default .achates-cache; the agent image uses /cache/achates)"
	@echo
	@echo "details: docs/testing.md (what each target runs), docs/runs/README.md (run logs), CLAUDE.md (commands)"
bootstrap:       ## check the tools against versions.toml and install the git hooks
	@bash scripts/bootstrap.sh
t0:              ## inner loop, at most 60 s: fast tests, lake build (pre-commit hook runs it)
	@/usr/bin/bash scripts/gate.sh t0
gate:            ## merge gate, at most 10 min (second run at most 30 s): build, checks, review fixtures
	@/usr/bin/bash scripts/gate.sh gate
deep:            ## deep tier, hours: gate plus deepTest (AFFECTED=1 limits it to what achates affected lists)
	@AFFECTED=$(AFFECTED) /usr/bin/bash scripts/gate.sh deep
proofs:          ## M8: build AchatesProof and ProofRegression, check the models against the emitter, audit the axioms
	@bash scripts/proofs.sh
mutate:          ## mutation analysis: all catalog entries at the quick tier (Markdown and JSON in build/)
	@bin/achates mutate --targets all --tier quick
corpus:          ## real-world corpus evaluation (M7): scripts/fetch-corpus-jars.sh first; scan reports in docs/runs/M7-scan, report in build/corpus.md
	@bin/achates eval-corpus --libs realworld/libs.toml --profile quick --report build/corpus.md
check-promise:   ## promise package hashes against docs/promise/APPROVED.lock
	bash scripts/check-promise.sh
check-roles:     ## every commit touches only its role's paths (agents/paths.toml)
	bash scripts/check-role-paths.sh
approve-promise: ## people only, on the host (refuses in the agent image): approve the promise package
ifdef ACHATES_IN_CONTAINER
	@echo "make approve-promise is for people, on the host, not in the agent image; agents never run it." >&2; exit 1
else
	bash scripts/approve-promise.sh
endif
