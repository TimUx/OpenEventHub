# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.28.6] - 2027-01-01

### Fixed

- "Show on map" now works for events outside the first 100: the map loads the linked event on its own and highlights its marker once it is available, and keeps it in view no matter how fast the API answers
- Docker Stack defaults and the documented deploy command use the current release instead of 0.21.0; `npm run validate:versions` (CI) keeps Compose, Stack, `.env.example` and docs in line with `package.json`

### Changed

- Local tooling requires Node 22.13+ (22.x) or 24+, matching the installed dependencies (Prisma, ESLint, graphql); containers already use Node 22
- Frontend and Admin ship Roboto from the `@fontsource-variable/roboto` package instead of downloading it from Google Fonts during the build, which made image builds fail at random
- Upgraded Next.js to 16.5 (Turbopack builds); the locale middleware is now `proxy.ts`. Supported browsers: Chrome, Edge and Firefox 111+, Safari 16.4+
- Dependabot only checks npm and skips TypeScript versions that typescript-eslint does not support yet
- Updated dependencies: @nestjs/common 12.7.6, @nestjs/bullmq 12.1.0, @nestjs/jwt 12.0.6, @nestjs/swagger 12.1.3, @nestjs/throttler 6.8.0, bullmq 6.9.5, ioredis 6.2.0, @tanstack/react-query 5.109.0, lucide-react 1.96.0, tailwind-merge 3.7.3, @playwright/test 1.66.1, prettier 3.10.3 and eslint-config-prettier 10.2.0
- Aligned platform and service package/image versions for the patch release

## [0.28.5] - 2026-12-15

### Changed

- Updated dependencies: ioredis 6.1.1 (major), @nestjs/core 12.6.3, bullmq 6.7, prettier 3.10.2 and @types/react 19.3.3
- Aligned platform and service package/image versions for the patch release

## [0.28.4] - 2026-12-12

### Changed

- Updated dependencies: @nestjs/platform-express 12.5.0, graphql 17.1.0, autoprefixer 10.6.2, @types/react-dom 19.3.0 and supertest 7.3.2
- Forced `effect` to ^3.22.1 via npm override (ReDoS advisory in the version pinned by Prisma)
- Aligned platform and service package/image versions for the patch release

## [0.28.3] - 2026-11-15

### Changed

- Upgraded Prisma to 7.10: the connection URL moved from `schema.prisma` to `packages/database/prisma.config.ts` (Migrate) and the `PrismaPg` driver adapter (runtime); all services and scripts create their client through `createPrismaClient()`. Prisma no longer reads `.env` files, so `DATABASE_URL` has to be set in the environment (as Compose, Stack and `scripts/db-*.sh` already do). The `binaryTargets` setting is gone with the query engine.
- Updated development dependencies: @eslint/js 10.0.1, tsx 4.23.15 and @types/leaflet 1.9.22. ESLint's new `preserve-caught-error` rule is applied: the AI client keeps the original error as `cause` when a request times out or fails
- Aligned platform and service package/image versions for the patch release

## [0.28.2] - 2026-11-04

### Fixed

- Aligned React and React DOM at 19.3.1 so frontend and admin production builds use compatible runtime versions

### Changed

- Updated runtime and development dependencies: @types/react 19.3.0, Tesseract.js 7.0.0, lucide-react 1.61.0, Playwright 1.64.1, and typescript-eslint 8.72.0
- Aligned platform and service package/image versions for the patch release

## [0.27.0] - 2026-08-20

### Added

- Admin Import settings **coverage** as expandable region hierarchy (like Regions); selecting a parent checks all child regions

## [0.26.1] - 2026-08-20

### Fixed

- Venue locality normalize no longer strips brand/site names (`Museum der Schwalm`, `Gasthaus Simmen`, …); without a region hint only compound `*kirche` labels drop the settlement suffix

## [0.26.0] - 2026-08-20

### Changed

- Admin Events: **Lokalität** (Venue.name) vs **Ort (Region)** vs **Adresse** klar getrennt; Tabellenspalte zeigt `Lokalität · Ort`
- Compound-POI-Heuristik erkennt `Schlosskirche`/`*kirche` für Siedlungs-Extract (`settlementQueryFromLabel`)
- Venue-Persistenz kürzt Adresse auf Straßenzeile (`Paradeplatz`) und Lokalität ohne Siedlungs-Suffix (`Schlosskirche`); Toubiz liefert nur Straße; DEV-Repair normalisiert bestehende Venues

## [0.25.0] - 2026-08-20

### Added

- Admin Regions bulk parent/root assign and delete (`PATCH /api/v1/admin/regions/bulk-parent`, `POST /api/v1/admin/regions/bulk-delete`) with checkbox selection UI
- Admin Regions **hierarchy tree** view (expand/collapse Land → … → Ort, path column, filter keeps ancestors)

### Fixed

- AI queue `fetch failed` against missing hostname `ollama`: clearer LLM fetch errors (include DNS/connect cause); AI worker concurrency 1; seed/default Ollama URL prefers `host.docker.internal` for external Ollama

### Changed

- AI ingest creates regions only via catalog match or Nominatim-verified settlement/admin hierarchy (no blind create from venue/POI LLM labels); classification prompt **1.0.6**
- DEV region repair also removes pseudo-Ort names (Kirche, Parkplatz, Straße, …) and reattaches venues

## [0.24.1] - 2026-08-20

### Fixed

- Admin Events bulk status/delete no longer hits `429 Too Many Requests`: batch endpoints (`PATCH /api/v1/admin/events/bulk-status`, `POST /api/v1/admin/events/bulk-delete`) plus rate-limit skip for JWT admin routes
- Toubiz ingest (Rotkäppchenland etc.): keep EMS category (`Tanzkurs`), street address, and long description; plugin fields win over LLM gaps; classification prompt **1.0.5**

### Added

- Curated categories **Tanzkurs**, **Vortrag**, **Ausstellung** (seed/alias catalog; `db:seed` upserts them on existing installs)

## [0.24.0] - 2026-08-09

### Added

- **Geocoding worker** (BullMQ `geocoding`): Nominatim → venue/region latitude/longitude; enqueue after AI ingest and admin place assignment; Admin backfill `POST /api/v1/admin/geocoding/backfill`
- Region **lat/lng** columns + migration; Admin venues endpoints; worker joins Compose/Stack `edge` network for outbound Nominatim
- Event **media** from HTML `og:image` / JSON-LD → `Media` rows; public API media on event detail; frontend detail images + JSON-LD
- Admin Events: **Ort/Adresse** (no Stadt field), `regionId`, category edit + table column; category inference falls back to **Sonstiges**
- Admin **i18n** labels for dashboard, crawler, queues, sources, moderation, and roles via shared `labels`

### Changed

- Shared Nominatim client; docs (DE/EN): Geocoding, REST, Database, Queue/Workers, Roadmap, AI/Classification/Regions

## [0.23.0] - 2026-08-08

### Added

- Admin **left sidebar** navigation (grouped, always visible; mobile overlay drawer)
- **My profile** (`/profile`, `GET|PATCH /api/v1/admin/me`): any signed-in admin can change email/password (current password required); session reloads user from `/me`
- Admin users: **Edit** (email/role/optional password) beside delete
- Admin regions **place lookup** via OpenStreetMap Nominatim (DE): auto hierarchy Land→…→Ort, ambiguous-name picker, `GET /api/v1/admin/regions/lookup`, `POST /api/v1/admin/regions/from-lookup`

### Changed

- Admin chrome: slim top header (pending/locale/user); docs (DE/EN) Admin Center, Regions, Geocoding, REST

## [0.22.0] - 2026-08-08

### Added

- Admin **Import-Einstellungen** (`/import-settings`): coverage scope and category import allowlist on one page (nav under Quellen)
- **Category import allowlist** (`category_import_allowlist`, `GET|PUT /api/v1/admin/category-import-allowlist`); AI ingest drops events whose resolved categories are outside the set; empty = filter off; parent includes children
- Curated rural DE **default category catalog** (`DEFAULT_EVENT_CATEGORIES`); seed + AI alias match only (no invent); classification prompts **1.0.3** / **1.0.4**
- Region hierarchy labels Land → Bundesland → Landkreis → Kommune → Ort; public `RegionFilter` / region-tree helpers; DEV repair/reset scripts

### Changed

- Coverage scope UI moved off Regionen CRUD onto Import-Einstellungen
- Heatmap/list/map/search region filters use the hierarchical region picker
- Docs (DE/EN): Admin Center, Regions & Categories, Database, REST, Roadmap

## [0.21.0] - 2026-08-08

### Added

- Public **Termindichte** page `/heatmap`: Apache ECharts calendar heatmap (year → month → week → weekend → day), category/region filters, click-to-drill
- Nav, home feature, sitemap entry; frontend dependency `echarts`

### Changed

- Classic calendar unchanged; docs (DE/EN) FRONTEND / SEO / ROADMAP describe the separate heatmap route

## [0.20.2] - 2026-08-08

### Added

- Admin **coverage scope** (Abdeckungsgebiet): select one or more regions; Landkreis includes descendants; AI ingest drops out-of-area events (`coverage_scope_regions`, `GET|PUT /api/v1/admin/coverage-scope`)
- ADR 0007: Social / flyer-first — OCR mandatory; no Meta/Instagram OAuth in v1

### Changed

- Region auto-link hierarchy: State → District (Landkreis) → Municipality
- Classification prompt wording for Bundesland / Landkreis; docs (DE/EN) for regions, OCR, REST, Admin

## [0.20.1] - 2026-08-08

### Added

- Cross-source event consolidation on AI ingest: title + UTC-day match (venue-compatible) links `EventSource` and fills missing fields instead of creating duplicates
- Place-from-title enrichment when venue is missing (shared helper + prompts `event-extraction` / `event-classification` **1.0.2**)
- Admin white-label build args: `NEXT_PUBLIC_ADMIN_TITLE`, `NEXT_PUBLIC_ADMIN_LOGO_URL`

### Changed

- Admin nav: collapsible groups (Übersicht / Inhalt / Quellen / Betrieb / System)
- Docs (DE/EN): Deduplication, EIE, LLM extraction, Admin Center

## [0.20.0] - 2026-08-06

### Added

- Admin Events filters: status, date from/to, venue/place, text search (`q`), all-day; clear/apply in UI
- `GET /api/v1/admin/events` query params wired to repository (`AdminEventListOptions`); list includes venue relations

### Changed

- Docs (DE/EN): Admin Center, REST; UI screenshot `admin-events.png` refreshed

## [0.19.0] - 2026-08-06

### Added

- Admin Events: checkbox multi-select, bulk status apply / bulk delete, “select all”; per-event **edit** only
- Admin header badge for events awaiting moderation (`pending_moderation`); `GET /api/v1/admin/events/counts`
- Future-only crawl ingest across plugins, crawler filter, and AI create (`endAt` ?? `startAt` ≥ now)
- Scheduler hourly (and on startup) deletion of expired events
- Event `allDay` flag: date-only sources no longer invent clock times in UI/ICS; midnight-UTC backfill migration

### Changed

- Docs (DE/EN): Admin, Scheduler, Crawler, EIE, REST; UI screenshots refreshed

### Fixed

- Date-only listings (e.g. brewery calendars) no longer display as 01:00/02:00 local from UTC midnight placeholders

## [0.18.0] - 2026-08-06

### Added

- HTML listing plugin **1.3.0**: multi-format extraction (tables, lists, Divi/div cards, JSON-LD, `<time>`, DE/EN/ISO plain-text date lines)
- Embedded online EMS support: Toubiz (`<toubiz-widget>`) → `mein.toubiz.de` API; paginated fetch of **all future** occurrences (`dateIntervals`)
- Dedicated `toubiz` first-party plugin; selectable in Admin sources and public source submit
- Crawler: one AI job per plugin event candidate (structured short text) instead of one LLM pass over full HTML
- Admin sources: edit existing sources (name, plugin, URL, schedule, status) in addition to enable/disable/delete

### Changed

- AI service persists structured plugin candidates even when the LLM sets `isEvent=false`
- Docs (DE/EN): Plugin SDK/example, Crawler, EIE, Admin, Roadmap; UI screenshots refreshed

### Fixed

- HTML-only pages with no static markup (EMS widgets) no longer yield empty crawls when a Toubiz widget is present

## [0.17.0] - 2026-08-06

### Added

- Optional / external Ollama: `OLLAMA_DEPLOY`, `OLLAMA_EXTERNAL_NETWORK`, GPU overlay; Swarm Ollama as optional stack files
- Admin **Error log** (`/logs`) and `GET /api/v1/admin/logs/errors` (queues, crawl jobs, source errors)
- Admin CRUD for categories, regions, and events (event updates write `EventVersion`)
- Schedule presets (shared) for sources / public submit; one scheduler tick per distinct cron; serial crawls
- AI ingest creates `pending_moderation` events from extraction; taxonomy **find-or-create** linking
- Content preparation for large HTML before LLM calls; extraction/classification prompts 1.0.1

### Changed

- Brand mark (calendar binders + hub); quieter homepage hero
- Bundled Ollama no longer required in Compose/Swarm base; seed/profile still default to Local Ollama URL from env
- Docs (DE/EN) and UI screenshots refreshed

### Fixed

- Unchanged content-hash crawls still re-enqueue OCR/AI for recovery
- Admin `logs` route was blocked by root `logs/` gitignore; ignore narrowed to `/logs/`

## [0.16.1] - 2026-08-06

### Changed

- Event list filters and calendar export/subscribe are collapsible panels (collapsed by default) so the focus stays on events
- Docs and UI screenshots refreshed for the quieter tools chrome

## [0.16.0] - 2026-08-06

### Added

- Bulk calendar download: export all currently visible (filtered) events as one `.ics` file
- Online calendar subscription feed: `GET /calendar.ics` (portal) and `GET /api/v1/calendar.ics` (API), with optional category/region/date filters
- Shared ICS builder (`@openeventhub/shared`) used by API feed and portal downloads
- Subscribe UI on `/events` and `/calendar` (copy HTTPS URL + `webcal://` subscribe)

### Changed

- Docs (`FRONTEND`, `REST_ENDPOINTS`) and UI screenshots refreshed for calendar export/subscribe

## [0.15.0] - 2026-08-06

### Added

- Event list flat filter bar: category, region, date range (from/to), sort by start date or title, ascending/descending

### Changed

- Event actions (map / calendar) are icon-only buttons with hover/`aria-label` tooltips
- Public event cards no longer show a redundant `PUBLISHED` status label
- Docs and UI screenshots refreshed

## [0.14.1] - 2026-08-06

### Changed

- Portal/Admin header: language and accent controls are compact icon buttons (like dark/light); language click toggles DE ↔ EN
- Docs and UI screenshots refreshed for the quieter header chrome

## [0.14.0] - 2026-08-05

### Added

- SEO: richer sitemap (static routes + published events), hardened `robots.txt`, canonical/Open Graph/Twitter metadata, Organization/WebSite JSON-LD, crawlable event links on calendar/map
- PWA: web app manifest, install icons (192/512 + maskable), Apple touch icon, production service worker for shell caching
- Brand mark assets in portal/admin headers and docs (`docs/assets/brand/`)
- Responsive portal: bottom navigation on phones/tablets, safe-area insets, touch-friendly controls

### Changed

- Search pages are `noindex` and omitted from the sitemap
- Docs: `SEO.md`, `FRONTEND.md` (mobile/PWA), screenshots refreshed

## [0.13.0] - 2026-08-05

### Added

- Event actions on lists and detail pages: **Show on map** (`/map?event=<id>`) and **Add to calendar** (`.ics` download)
- Selectable portal accent colors (WCAG AA-safe light/dark pairs) next to light/dark mode
- Admin AI Settings: edit (PATCH) and delete provider profiles
- Compose/Stack **Ollama** service on the internal network plus one-shot `ollama-pull` for the default model
- Seed keeps **Local Ollama** (`http://ollama:11434/v1`) and activates it when no provider is active

### Changed

- Locale switcher on primary app bars uses a solid light chip for readable native dropdowns
- Default AI catalog/seed Ollama base URL points at the Compose service DNS name `ollama`
- Docs: AI configuration, Admin Center, Frontend appearance, Compose service list, REST AI endpoints

### Fixed

- Provider profiles could not be edited or deleted in the Admin UI (API already supported both)

## [0.12.0] - 2026-08-05

### Added

- Embedded OpenStreetMap map (Leaflet) with search/filters and auto-fitBounds
- Public submission UI (`/submit`) for events and sources → moderation queue
- Flat FestSchmiede-inspired UI tokens (primary blue, teal, green; Roboto; solid app bar)
- Optional Compose overlay `docker-compose.dev-ports.yml` for local host tooling ports
- Event list/API payloads include venue coordinates and categories for map filtering
- Bilingual docs under `docs/` (DE primary) and `docs/en/`; UI screenshots refreshed

### Changed

- Docker networking: `internal` (`internal: true`) for data plane; host publishes only Traefik HTTP/HTTPS
- Workers/crawler/AI/OCR/search no longer attach to the public `edge` network
- Postgres, Redis, SeaweedFS, Prometheus, Loki no longer publish host ports by default
- Migrate/seed scripts attach to the internal Docker network instead of host networking
- Traefik dashboard reachable via `traefik.${DOMAIN}` on the main HTTP port (no dedicated dashboard port)
- Frontend views: calendar day/week/month/year; events list/details/tiles; i18n `de`/`en`

## [0.11.0] - 2026-08-05

### Added

- Production Docker Swarm stack with secrets, configs, rolling updates, placement, and resource limits
- Secrets entrypoint for Nest images (`docker/scripts/load-secrets-entrypoint.sh`)
- Monitoring overlay: Prometheus, Grafana, Loki, Promtail (`docker/monitoring/`)
- Backup + restore dry-run scripts; E2E and performance smoke scripts
- Domain Prometheus metrics: HTTP latency, crawl/AI duration, failed imports, queue depth
- Ops docs: DEPLOYMENT, DOCKER_STACK, MONITORING, BACKUP, TESTING updates

### Changed

- CI integration job validates monitoring compose and restore dry-run

## [0.10.0] - 2026-08-05

### Added

- Complete Cursor rule set (`.cursor/rules/`) plus `AGENTS.md` and `docs/CURSOR_DEVELOPMENT.md`
- Quality Gates CI: lint/typecheck/tests, plugin verify, compose/stack validate, Docker builds, Trivy + npm audit
- Release workflow for `v*` tags: GHCR image publish and GitHub Release from CHANGELOG

### Changed

- CI/CD, RELEASE, and TESTING docs aligned with automated gates

## [0.9.0] - 2026-08-05

### Added

- Contributor Developer Guide aligned with Compose stack, packages, and services
- Plugin SDK / development / HTML example docs verified against `plugins/` and crawler loader
- `npm run verify:plugins` smoke check for manifests and `createPlugin` factories
- Release process doc (`docs/RELEASE.md`) for SemVer + Keep a Changelog discipline

### Changed

- Compose, Contributing, GitHub workflow, and plugins README updated for M5–M8 reality

## [0.8.0] - 2026-08-05

### Added

- Admin API for dashboard, sources CRUD + crawl trigger, moderation decisions, users/roles, crawler jobs, scheduler reload, and queue visibility
- Admin center UI with JWT auth shell covering all Admin Center views
- Database repositories for moderation and admin users; expanded source/crawl/event queries
- BullMQ integration in API for operator enqueue and queue introspection

## [0.7.0] - 2026-08-05

### Added

- Public Next.js portal with Tailwind and shadcn-style UI primitives
- Views: Home, Event List, Event Detail, Calendar, Map, Search
- Dark mode, Schema.org JSON-LD, OpenGraph metadata, sitemap and robots
- TanStack Query client integration against `/api/v1`
- Frontend Compose wiring (`NEXT_PUBLIC_API_BASE_URL`, `API_INTERNAL_URL`, site URL)

## [0.6.0] - 2026-08-05

### Added

- Public REST `/api/v1` resources: events, categories, regions, search, submissions
- GraphQL endpoint (`POST /graphql`) with events/search queries and submit mutations
- OpenAPI document + Swagger UI (`/api/docs`, `/api/docs-json`)
- Global API rate limiting (skips health probes)
- RBAC roles guard for admin AI routes and audit log hooks

## [0.5.0] - 2026-08-05

### Added

- Plugin SDK (`@openeventhub/plugin-sdk`) and first plugins: HTML, RSS, ICS
- Crawler BullMQ consumer for `crawl` with plugin auto-registration and SeaweedFS/S3 raw storage
- Scheduler registers repeatable crawl jobs from `Source.scheduleCron`
- OCR service BullMQ consumer for `ocr` (Tesseract.js) with AI hand-off
- Content-hash skip for unchanged crawl payloads
- Crawl/OCR job contracts in `@openeventhub/shared`

### Changed

- Crawler and OCR default to S3 object storage in Compose (`OBJECT_STORAGE_ADAPTER=s3`)

## [0.4.1] - 2026-07-31

### Added

- Admin-managed AI provider profiles (ChatGPT/OpenAI, Claude/Anthropic, Gemini/Google, Azure, OpenRouter, Ollama, custom)
- `@openeventhub/ai-core` with OpenAI-compatible, Anthropic, and Gemini adapters + AES-GCM key encryption
- Admin auth (`POST /api/v1/auth/login`) and AI Settings API (`/api/v1/admin/ai/*`)
- Admin UI page `/ai-settings`
- ADR 0006: admin-managed AI configuration

### Changed

- AI provider credentials no longer come from `AI_*` environment variables (ADR 0005 §3 superseded)
- Seed creates bootstrap admin user and default Local Ollama profile
- Traefik bumped to `v3.6.7` (Docker Engine API negotiation)
- Prisma `binaryTargets` include `debian-openssl-3.0.x` for container runtime

## [0.4.0] - 2026-07-31

### Added

- Event Intelligence Engine in `ai-service` (extraction → classification → confidence)
- Central prompt catalog under `prompts/` (`event-extraction`, `event-classification`)
- OpenAI-compatible LLM provider adapter (OpenAI, Azure, OpenRouter, Ollama via env)
- BullMQ consumer for the `ai` queue
- ADR 0005: exchangeable OpenAI-compatible AI provider

## [0.3.1] - 2026-07-31

### Changed

- Replace MinIO with SeaweedFS (`object-storage`) as S3-compatible object store (ADR 0004)
- Rename database columns `minio_key` → `object_key`

## [0.3.0] - 2026-07-31

### Added

- `@openeventhub/database` Prisma package with full domain schema and initial migration
- Event and Source repository classes with unit and integration tests
- Seed data for regions (Germany → Bayern → München) and categories (Music, Sports, Culture)
- Root database scripts: `db:generate`, `db:migrate`, `db:seed`, `db:studio`
- Container migration/seed scripts: `scripts/db-migrate.sh`, `scripts/db-seed.sh`
- ADR 0003: Prisma as the sole data access layer
- Expanded `docs/DATABASE_SCHEMA.md` matching the implemented schema

## [0.2.0] - 2026-07-31

### Added

- `@openeventhub/service-runtime` NestJS module for `/health`, `/ready`, `/metrics`
- Backend service shells: api, scheduler, worker, crawler, ai-service, ocr-service, search
- Frontend and admin Next.js shells with the same probe contracts
- Docker Compose apps overlay and Traefik routes for api/frontend/admin
- ADR 0002: service shell pattern
- Application health script (`npm run apps:health`)

## [0.1.0] - 2026-07-31

### Added

- Monorepo foundation with npm workspaces and shared TypeScript baseline
- `@openeventhub/shared` contracts (service names, queues, health payloads)
- Docker Compose infrastructure: Traefik, PostgreSQL, Redis, MinIO
- Docker Stack (Swarm) skeleton with secrets/placement placeholders
- Bootstrap and infrastructure health scripts
- Containerized Node 22 tooling (`scripts/run-in-node.sh`, `npm run tools:*`)
- GitHub Actions CI (lint, typecheck, tests, compose validation)
- Cursor rules enforcing documentation-driven development
- ADR 0001: Monorepo & container-first foundation
- Detailed milestone roadmap (`docs/ROADMAP.md`)
- Apache-2.0 license, contributing guide, environment template
