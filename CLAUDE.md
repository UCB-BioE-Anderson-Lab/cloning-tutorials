# cloning-tutorials

**The lab's teaching site, and with it the model of B144 itself: every named storage unit and what may be opened by a student, the materials in them with the synonyms people actually say out loud ("green tube", "B buffer"), the consumables with their targets and reorder sources, the chemicals, the benches and the equipment. The protocols and thermocycler programs here are vendored from C6-Multiplatform and belong to it; what is this world's own is the room.** A session opened here is this toolkit's agent: working on it, or using it.

## Using it on its own

Nothing below needs C11. `README.md` says how to run it. Its records are plain files in `sharables/` — read them
directly — and its programs are in `bin/`. `docs/C11-CONNECTOR.md` describes what it provides.

## Optional: a C11 installation as a backend

This repository is also a **C11 world**: a toolkit that C11 installations mount. An installation
is a backend you may call, not what this toolkit is. With one, every record here becomes
searchable by need and runnable by id; without one, there is nothing more to do.

1. **Find the installation that mounts this checkout.** `$C11_HOME` if it is set; otherwise the
   one whose mounts file names this repository:

       grep -l "$(basename "$PWD")" "$C11_HOME"/engine/c11-mounts.txt ~/*/engine/c11-mounts.txt 2>/dev/null

   More than one? Ask the person which they work through; do not pick. None? There is no backend
   here, and that is a complete answer.
2. **Read that installation's `C11.md` for its verbs** — as the manual for a backend, not as a
   description of you (C11 spec/mounting.md § 15.2). Run its `c11` by absolute path from here; a
   directory inside a mounted world resolves to the installation that mounts it. Ask
   `c11 which "<the need>"` for a button, `c11 find <schema> field=value` for a record, then
   `c11 show` / `c11 run`. Do not go on to its `INSTALLATION.md`: that names the installation's
   principal, grants and role, and none of them are yours. Its rules for its own store,
   credentials and outbound channels do bind you whenever you touch those (§ 15.3).
3. **Read `docs/C11-CONNECTOR.md`** for what this toolkit offers a mounting installation.

---

If any of these files conflict with system, developer, security, or explicit user instructions,
follow the higher-priority instruction and state the conflict when relevant.

## Carried from Claude's memory notes, 2026-12-02

Claude Code's per-folder memory notes are switched off on Chris's new Mac (cortex spec, log/cocoon/2026-11-25-SPEC-new-mac.md § M). These were the notes about this folder; they live here now, where every session reads them.

### b144-lab-move

The teaching lab moved Donner -> B144 Stanley, making pre-2026 room-linked media stale

The teaching lab is now **B144 Stanley**. It was previously in **Donner**. Confirmed by
Chris on 2026-08-28.

**Why:** Any instructional media that establishes *where things are* — lab tours, safety
corner locations, equipment placement — is wrong if it was shot in Donner. This is the
reason the pP6-2022 video series cannot be reused for safety/tour content, even though
its procedure-only videos (tight on hands and tubes) remain valid.

**How to apply:** When evaluating existing photos or video for reuse, ask whether the shot
establishes location or only procedure. Location-establishing footage predating the move
needs reshooting. Two other things changed with/around the move: heat shock now uses the
EchoTherm IC22 dry bath, and **flames are no longer used in the student transformation
workflow** (flame sterilization survives only as a supervisor procedure in the chemical
hood). See `video_plans/` in the cloning-tutorials repo.

### mkdocs-link-depth

In cloning-tutorials, markdown links and raw-HTML hrefs need DIFFERENT ../ depths; never bulk-rewrite one into the other.

In the cloning-tutorials mkdocs site, a page at `docs/<section>/<page>.md` needs two
different relative depths for the same asset:

- **Markdown links** `[x](../assets/y)` — resolved by mkdocs against the SOURCE file, so
  one `../`. mkdocs rewrites these and warns when they break.
- **Raw HTML** `<a href="../../assets/y">` — emitted verbatim and resolved by the BROWSER
  against the rendered page URL `/construction/<page>/`, so TWO `../`. mkdocs neither
  rewrites nor checks these, so they never appear in build warnings.

Same for JS fetch paths in `docs/tools/**` and `qr_training.md`, which are runtime URLs
and correctly carry an extra `../`.

**Why:** a global `../../assets` → `../assets` replace looks like an obvious cleanup and
silently breaks every working raw-HTML and JS link while fixing the markdown ones.

**How to apply:** fix only what `mkdocs build --strict` actually warns about, match on
`](../../assets/` rather than the bare path, and assert the occurrence count before
writing. Verify by resolving hrefs in the built `site/` output, not in the source.
Related: [[no-student-emails]]

### questions-supply-reference-data

Exam and review questions must carry the lookup data needed to answer them; students memorize no tables

Every question — on the BioE 140L final and in the exam review bank — has to provide the
technical reference data needed to answer it. Students are not required to memorize
degeneracy codes, restriction recognition sequences, or comparable tables.

**Why:** the exam tests reasoning, not recall of reference material. A question whose answer
turns on knowing N = 4 bases and V = 3, or that NheI cuts GCTAGC, measures whether the
student looked up a table beforehand rather than whether they can do the work.

**How to apply:** the exam already models this — the IUB degeneracy table is an embedded
image placed immediately before Q2, the enzyme sites appear as `BamHI: G^GATCC` /
`EcoRI: G^AATTC` in the same block, Q15 gives `TTAATTAA` in its stem, and data tables ship
with the questions that need them. In the review bank, put the data in the question itself:
a `<pre>` block for a table (the app renders it as aligned monospace), or inline for one or
two values, as in "NheI (GCTAGC) and SalI (GTCGAC)". List the bases rather than the counts
in a degeneracy table, so the counting is still the student's work. Writing a new question
means asking what it assumes the reader already has in front of them.

Related: [[protocol-timing-data]], [[cheatsheets-from-modules]].

### site-deploys-from-gh-pages

The cloning-tutorials site is published by a manual `mkdocs gh-deploy`, not from main — merging to main publishes nothing.

The live site at ucb-bioe-anderson-lab.github.io/cloning-tutorials is served
from the `gh-pages` branch, which is built and pushed by running `mkdocs
gh-deploy` by hand. There is no `.github/workflows` and no CI.

**Why:** merging a branch to `main` changes nothing that students can see, and
`gh-pages` can be deployed from a local commit that was never pushed — on
2026-09-03 the live site was built from `da7f02cf`, which existed on no remote
branch at all. So the deployed source can be ahead of, behind, or simply
divergent from every branch on the remote.

**How to apply:** to make a change live, merge whatever is currently deployed
into your branch first (find it in the gh-pages commit message, "Deployed
<sha>"), then run `mkdocs gh-deploy` from the merged tree. Check `git branch
--contains <sha>` before assuming main is the source. Deploying without that
merge silently reverts whatever the last person deployed.
Confirmed again 2026-09-03: `gh-pages` at `7fda09c6`, deployed from
`claude/elastic-newton-424841` (the quiz-submission auth fix), which `main` did
not contain. Merge that branch before any deploy.
Related: [[apps-script-deploy]], [[clasp-branch-trap]], [[mkdocs-link-depth]]

Deploy recipe (2026-10-15): `source mkdocs-env/bin/activate` (built by `bash setup.sh`), then
`mkdocs build --strict` must pass before `mkdocs gh-deploy --strict`. Pages lags ~30 s: confirm
by fetching the live URL, not by gh-deploy's exit code.

Verify on localhost, not on the live site (JCA, 2026-11-03: "We should
probably do our edits on localhost anyway"). The edit-and-check loop is
`mkdocs serve` plus `docs/lectures/tools/check_section.js`; a deploy is
publication, not verification. Checking a change by fetching the published URL
wastes minutes and misreads GitHub's lag as a broken edit — on 2026-11-03 JCA
looked at the live slide, saw the previous version and asked what had changed,
when the repo and localhost had been right all along.

Pages can also HANG, not just lag. That day the build sat at `"status":
"building"`, `duration: 0` for 69 minutes while the previous build had taken
37 seconds. The branch content was correct throughout. Running `mkdocs
gh-deploy` again supersedes the stuck build; the replacement published in
120 s. Check it with
`gh api repos/UCB-BioE-Anderson-Lab/cloning-tutorials/pages/builds/latest`
before assuming the deploy failed — a hung build and a bad deploy look
identical from the browser.
