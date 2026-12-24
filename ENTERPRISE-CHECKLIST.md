# Enterprise-readiness checklist — repo-side steps

The site-side work (support/security/releases/enterprise/privacy pages, version
single-sourcing via `_data/versions.yml`, self-hosted fonts, footer links) is done in
this repo. These remaining steps live in the five library repositories or on external
services, roughly in order of impact. Verified against GitHub and nuget.org on 2026-12-13.

## Still open

1. **Chart repo governance files** — no SECURITY.md, CONTRIBUTING.md or
   CODE_OF_CONDUCT.md. Once SECURITY.md exists, link it from /security/.
2. **Barcode repo** — no CODE_OF_CONDUCT.md.
3. **GitHub Discussions** — on for Pdf, Html and Docx (/support/ links them); off for
   Chart and Barcode. Add them to /support/ if enabled.
4. **Chart 2.3.0 `projectUrl`** still points at GitHub, not
   `https://terrafluent.dev/chart/`. The other four point at the site.
5. **Reserve the `TerraFluent.` package ID prefix** on nuget.org
   (<https://learn.microsoft.com/en-us/nuget/nuget-org/id-prefix-reservation>).
   Not checked on 2026-12-13.
6. **The failed "Publish NuGet" run** in the Pdf repo (tag v2.0.2). Not rechecked.

## Upstream doc fixes (worked around in scripts/mirror-docs.sh)

The mirror script rewrites these on the way in. Fix them upstream, then delete the
matching `sed` rule.

7. **Pdf `docs/getting-started.md`** — "TerraFluent.Pdf.Reporting 1.4.0 brings…"
   (drop the version number).
8. **Html `docs/01-getting-started.md`** — says the sample writes "thirteen HTML
   files"; it now produces 18 reports.
9. **Chart `docs/showcase.md`** — describes the showcase as "a single browsable
    page". Also strip the UTF-8 BOM from it and from `showcase.html` (the script
    already strips both).
10. **Chart showcase** is split up on this site: `split_showcase.py` fans it out into
    `/chart/showcase/`, 27 type pages, 8 feature pages and `/chart/cookbook/`. If
    upstream adds a chart, the splitter fails and names the card — classify it.

## Policy statements to keep true

The site now publicly commits to these (on /releases/ and /enterprise/):
semantic versioning with breaking changes only in majors; `[Obsolete]` for at least one
minor release before removal; security fixes target the latest release of each package.
If any of these ever change, update `/releases/`, `/security/`, and `/enterprise/`.

## When versions bump

Update `_data/versions.yml` — it drives the product-page hero badges, JSON-LD
`softwareVersion`, and the /releases/ and /enterprise/ pages. The "What's new" chips on
/html/ and /docx/ are intentionally hardcoded to the release they describe; refresh
those sections (chip + bullets together) when shipping notable features.
