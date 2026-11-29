# Content inventory — legacy site → new content model

Source: `wget --mirror` of http://quantum.phys.uni-sofia.bg (in `Сайт КЕ/quantum.phys.uni-sofia.bg/`, outside the repository).
Page-level mapping of all 224 HTML pages: [`inventory.csv`](inventory.csv) (columns: old path, title, language, encoding, text size, target, action, note).
Analysis date: 2026-11-27. Related: ARCHITECTURE.md §7 (content model), §10 (media), §17 phase 2.

## 1. Summary

| | Count | Size |
|---|---|---|
| Files | 668 | 606 MB |
| HTML pages | 224 (98 of them paper-abstract pages in `dreischuh/`) | 3 MB |
| PDF | 282 | 226 MB — 258 of them (194 MB) are paper PDFs on personal sites (`dreischuh/`, `saltiel/`) |
| Video | 24 files = 8 clips × (mp4, ogv, webm) | 374 MB; mp4 only: 131 MB; referenced clips, mp4 only: 104 MB |
| Images | 53 (gif, png, jpg) | 3 MB — mostly decoration; content images only in `fslab/` and `InMemoriam/` |
| Other | 7 `.thmx`, 1 `.ppt`, Word-export `*_files/*.xml` | — |

Actions over the 224 pages: **convert 100**, **decide 98** (paper abstracts, D3), **archive 9**, **pending 9** (video, D1), **drop 8** (frameset/navigation).

All 282 PDFs are referenced from some page; 38 internal links point to files missing from the mirror (§6).

## 2. Legacy structure → new structure

Legacy site: frameset (`index.html` = `bul/menu.html` + `bul/home.html`; English: `index-en.html` = `menu-en.html` + `homedept.html`). Menu: History · Staff · Curricula · Photonics and Laser Physics · Publications · Labs · Projects · Collaborations · Links · Archive.

| Legacy | BG | EN | New target | Action |
|---|---|---|---|---|
| Frameset, menus, home frames | ✓ | ✓ | `layouts/` (header, nav); address → `contact.md` | **done** |
| `bul/intro.html` / `intro.html` | ✓ | ✓ | `about/history.md` (staff sentence updated to the confirmed composition) | **done** |
| `bul/staff.html` / `staff.html` | ✓ | ✓ | `people/<slug>.md` (9 current) + `people/_index.md` (former staff, defended PhDs) | convert |
| `Programs/UPS-2.HTML` | ✓ | | `education/_index.md` (incl. electives note and the practicum exercise + `CW-laser.pdf` → `/materials/practicum/cw-laser.pdf`, added in the completeness check) | **done** |
| `fotonika.html` | ✓ | | `education/photonics-laser-physics.md` (curriculum per year → tables linking course pages) | **done** |
| `Programs/BS/*/UP-2.HTML` | ✓ | | `education/bachelor-laser-block.md` (the two plans are identical → one page) | **done** |
| `Programs/MS/KELT-2.HTML`, `UPMKELT-2.HTML` | ✓ | | `education/master-quantum-electronics-laser-technology.md` | **done** |
| `photonics/programs/*.html` (26), `Programs/MS/UPRG-2/*.HTML` (15) | ✓ | | `courses/<slug>.md` — 40 courses (§3) | convert |
| `courses-en.html` | | ✓ | `en/courses/_index.md` + minimal EN course pages | convert |
| `bul/publications.html` / `publicationsdept.html` | ✓ | ✓ | `research/publications.md` | **done** |
| `bul/projects.html` / `projectsdept.html` | ✓ | ✓ | `research/projects.md` | **done** |
| `bul/collaborators.html` / `collaborators.html` | ✓ | ✓ | `research/collaborations.md` | **done** |
| `bul/researchlabs.html` / `researchlabs.html` | ✓ | ✓ | `research/_index.md` | **done** |
| `fslab/` (index, team, projects; BG + EN) | ✓ | ✓ | `research/femtosecond-photonics.md` (one page per language) | **done** |
| Lab „Нелинейна оптика и твърдотелни лазери“ | | | link to the external `buchvarov.phys.uni-sofia.bg` from `research/_index.md` (no own page) | **done** |
| `ELI-BG/` (2007–08, 6 PDFs, 7.7 MB) | | ✓ | archive entry + 5 PDFs; `Site_Choice_Kickoff_Paris_Feb08.pdf` excluded (`/Launch` actions) | **done** |
| `bul/links.html` / `links.html` | ✓ | ✓ | `about/links.md` (external links not checked; note on the page) | **done** |
| `bul/archive.html` / `archive.html` | ✓ | ✓ | `about/archive.md` + 8 PDFs in `static/materials/archive/` | **done** |
| `InMemoriam/` (Stamenov memorial, 18 condolence pages, memorial fund) | | ✓ | `about/in-memoriam-stamenov.md` (BG + EN; letters without e-mail headers and contact data; 6 PDF letters); fund pages not migrated (bank accounts, donor list) | **done** |
| `UFNO2009/` (conference 2009) | | ✓ | one-line archive entry (D5) | **done** |
| `Programs/MS/LFO/*` (programme 2003–2006) | ✓ | | archive entry + 2 PDFs (D5) | **done** |
| `photonics/AV/` (8 clips) | ✓ | | multimedia section of the programme page (D1) | pending |
| `photonics/Lasers/` („Интересно“, 6 PDFs, 21.5 MB) | ✓ | | `education/lasers-reading.md` (check PDF rights, D3) | convert |
| `dreischuh/` (personal site, 99 pages, 123 PDFs, 144 MB) | | ✓ | `people/dreischuh.md`, `active: false` (D3) — **done** | convert |
| `saltiel/` (personal site, 7 pages, 135 PDFs, 50 MB) | | ✓ | `people/s-saltiel.md`, `active: false` (D3) — **done** | convert |
| `lstoyanov/` (publication list) | | ✓ | `people/stoyanov.md` body — **done** | convert |

## 3. Courses (40)

Extracted from the syllabi (Хорариум, ECTS, Лектор). `*` = lecturer not in the current staff list (D4). ECTS is missing on MSc syllabi.

| Slug | Title (BG) | Level | Lecturer | Hours (L + S + P) | ECTS | Source |
|---|---|---|---|---|---|---|
| `high-resolution-atomic-molecular-spectroscopy` | Атомна и молекулна спектроскопия с висока разделителна способност | BSc | pashov* | 30 + 0 + 15 = 45 | 3,5 | `photonics/programs/amsvrs-H149.html` |
| `experimental-photonics` | Експериментална фотоника | BSc | stoyanov | 45 + 0 + 45 = 90 | 7,0 | `photonics/programs/ef-H014.html` |
| `photovoltaic-devices-systems` | Фотоволтаични устройства и системи | BSc | buchvarov | 45 + 15 + 0 = 60 | 4,0 | `photonics/programs/fvus.html` |
| `computer-modelling` | Компютърно моделиране | BSc | yordanova* | 15 + 0 + 30 = 45 | 4,0 | `photonics/programs/km-H152.html` |
| `computational-methods-optics` | Компютърни методи в оптиката | BSc | gaydardzhiev | 15 + 0 + 30 = 45 | 4,0 | `photonics/programs/kmo-H145.html` |
| `labview-experiment-control` | Увод в системата за управление на експеримента LabView | BSc | dimitrov | 45 + 0 + 0 = 45 | 3,0 | `photonics/programs/labview-H144.html` |
| `laser-physics-fundamentals` | Лазерна физика: основи | BSc | dreischuh | 45 + 0 + 0 = 45 | 3,0 | `photonics/programs/lf_o-H040.html` |
| `laser-physics-laser-sources` | Лазерна физика: Видове лазери | BSc | dreischuh | 30 + 0 + 45 = 75 | 7,0 | `photonics/programs/lf_vl-H039.html` |
| `laser-technique-1` | Лазерна техника 1 | BSc | stoyanov | 45 + 0 + 45 = 90 | 7,0 | `photonics/programs/lt1-H038.html` |
| `laser-technique-1` | Лазерна техника 1 | BSc | stoyanov | 45 + 0 + 0 = 45 | 3,0 | `photonics/programs/lt1_l-H038.html` |
| `laser-technique-1-lab` | Лазерна техника 1 - практикум | BSc | stoyanov | 0 + 0 + 45 = 45 | 4,5 | `photonics/programs/lt1_p-H038.html` |
| `matrix-optics` | Матрична оптика | BSc | gaydardzhiev | 30 + 0 + 0 = 30 | 2,0 | `photonics/programs/mo-H050.html` |
| `matrix-optics-lab` | Матрична оптика – лабораторен практикум | BSc | gorunski | 0 + 0 + 30 = 30 | 3,0 | `photonics/programs/mo_p-E344.html` |
| `acoustics-fundamentals` | Основи на акустиката | BSc | aleksieva* | 30 + 0 + 0 = 30 | 2,0 | `photonics/programs/oa-H147.html` |
| `optoelectronics-integrated-optics` | Оптоелектроника и интегрална оптика | BSc | zhekova | 60 + 0 + 30 = 90 | 6,5 | `photonics/programs/oeio-H076.html` |
| `nonlinear-optics-fundamentals` | Основи на нелинейната оптика | BSc | stoyanov | 60 + 0 + 0 = 60 | 4,5 | `photonics/programs/ono-H086.html` |
| `organic-optoelectronics` | Органична оптоелектроника | BSc | baluschev* | 45 + 0 + 0 = 45 | 3,0 | `photonics/programs/ooe-H148.html` |
| `optical-information-processing` | Оптична обработка на информация | BSc | buchvarov | 45 + 15 + 0 = 60 | 4,5 | `photonics/programs/ooi.html` |
| `optical-waves-linear-nonlinear-media` | Оптични вълни в линейни и нелинейни среди | BSc | dreischuh | 60 + 0 + 0 = 60 | 4,0 | `photonics/programs/ovlns-H073.html` |
| `lasers-in-medicine` | Приложение на лазерите в медицината | BSc | dimitrov | 45 + 0 + 0 = 45 | 3,0 | `photonics/programs/plm-H089.html` |
| `low-temperature-plasma-spectroscopy` | Спектроскопия на нискотемпературна плазма | BSc | yordanova* | 45 + 0 + 0 = 45 | 3,0 | `photonics/programs/sntp-H146.html` |
| `spectral-optical-instruments` | Спектрални оптични уреди | BSc | pashov* | 30 + 0 + 15 = 45 | 3,5 | `photonics/programs/sou-H096.html` |
| `technological-applications-lasers` | Технологични приложения на лазерите | BSc | gaydardzhiev | 30 + 0 + 30 = 60 | 4,0 | `photonics/programs/tpl-H109.html` |
| `introduction-optics-instruments-1` | Увод в оптиката и оптичните уреди – част 1 | BSc | gorunski | 30 + 0 + 0 = 30 | 2,0 | `photonics/programs/uoou1-H116.html` |
| `introduction-optics-instruments-2` | Увод в оптиката и оптичните уреди – част 2 | BSc | gorunski | 15 + 15 + 30 = 60 | 4,5 | `photonics/programs/uoou2-H117.html` |
| `laser-power-supplies` | Захранващи устройства за лазери | BSc | gorunski | 45 + 0 + 0 = 45 | 3,0 | `photonics/programs/zul-H150.html` |
| `diode-pumped-fiber-lasers` | Диодно напомвани и влакнести лазери | MSc | buchvarov | 45 + 0 + 0 = 45 | — | `Programs/MS/UPRG-2/DNVL.HTML` |
| `high-intensity-optical-fields` | Физика на мощните оптични полета | MSc | dimitrov | 45 + 0 + 0 = 45 | — | `Programs/MS/UPRG-2/FMOP.HTML` |
| `physical-fundamentals-laser-technologies` | Физични основи на лазерните технологии | MSc | gaydardzhiev | 45 + 15 + 0 = 60 | — | `Programs/MS/UPRG-2/FOLT.HTML` |
| `photonic-structures` | Фотонни структури | MSc | zhekova | 45 + 0 + 0 = 45 | — | `Programs/MS/UPRG-2/FS.HTML` |
| `laser-beam-parameter-measurement` | Измерване на параметрите на лазерното лъчение | MSc | gaydardzhiev | 30 + 0 + 15 = 45 | — | `Programs/MS/UPRG-2/IPLL.HTML` |
| `laser-diagnostics-control` | Лазерни методи за диагностика и контрол | MSc | stoyanov | 45 + 0 + 0 = 45 | — | `Programs/MS/UPRG-2/LMDK.HTML` |
| `laser-spectroscopy` | Лазерна спектроскопия | MSc | zhekova | 60 + 0 + 0 = 60 | — | `Programs/MS/UPRG-2/LS.HTML` |
| `laser-technique-2` | Лазерна техника ii част | MSc | stoyanov | 45 + 0 + 45 = 90 | — | `Programs/MS/UPRG-2/LT2.HTML` |
| `high-power-solid-state-lasers` | Мощни твърдотелни лазери | MSc | gorunski | 45 + 0 + 0 = 45 | — | `Programs/MS/UPRG-2/MTTL.HTML` |
| `nonlinear-optical-waves-solitons` | Нелинейни оптични вълни и солитони | MSc | dreischuh | 60 + 15 + 0 = 75 | — | `Programs/MS/UPRG-2/NLOVS.HTML` |
| `optical-communication-networks` | Оптични комуникационни мрежи | MSc | gorunski | 45 + 0 + 0 = 45 | — | `Programs/MS/UPRG-2/OKM.HTML` |
| `optical-parametric-devices` | Оптични параметрични устройства | MSc | gaydardzhiev | 45 + 0 + 0 = 45 | — | `Programs/MS/UPRG-2/OPU.HTML` |
| `applied-nonlinear-optics` | Приложна нелинейна оптика | MSc | buchvarov | 60 + 15 + 0 = 75 | — | `Programs/MS/UPRG-2/PNO.HTML` |
| `polarization-optics` | Поляризационна оптика | MSc | gorunski | 45 + 0 + 0 = 45 | — | `Programs/MS/UPRG-2/PO.HTML` |
| `wave-quantum-optics` | Вълнова и квантова оптика | MSc | christov | 90 + 0 + 0 = 90 | — | `Programs/MS/UPRG-2/VKO.HTML` |

Notes:
- `lt1-H038` and `lt1_l-H038` are the same course (full vs lecture-only version) → one page `laser-technique-1`; the practicum is separate (`laser-technique-1-lab`).
- `ooi.html` and `fvus.html` are cp1251 and not linked from the programme page — check whether they are still taught.
- Syllabus sections present: Анотация, Предварителни изисквания, Програма, Литература (some: оценяване). Map to the course body as `##` headings; hours → new field `hours`, ECTS → `ects`.

## 4. People

**Confirmed by the maintainer on 2026-11-28** (supersedes the legacy staff page dated 2025-12-24):

| Slug | Name | Position |
|---|---|---|
| `stoyanov` | доц. д-р Любомир Стоянов | ръководител на катедрата |
| `gaydardzhiev` | гл. ас. д-р Александър Гайдарджиев | |
| `dimitrov` | гл. ас. д-р Николай Димитров | |
| `gorunski` | гл. ас. д-р Наско Горунски | |
| `zhekova` | гл. ас. д-р Мая Жекова | |
| `v-saltiel` | физ. Веселина Салтиел | |

Everyone else is a former member, incl. акад. проф. Александър Драйшу and доц. Иван Бъчваров (added to the former-staff list) and Стефанов, Куртев, Колев (already there). Courses taught by former members or by lecturers from other units list them in `external_lecturers` (D4): Драйшу, Бъчваров, Пашов, Йорданова, Алексиева, Балушев, Христов.

Former staff (31) and defended PhDs (47): lists in `people/_index.md` (D2) — **done**. Prof. Solomon Saltiel's memorial/publication page will be `people/s-saltiel.md` (`active: false`).

## 5. Encoding

Measured per file (126 scanned pages; the 98 abstract pages are uniform Word exports):

| Bytes are | Pages | Note |
|---|---|---|
| UTF-8 | 99 | 3 of them declare `windows-1251` in `<meta>` — wrong declaration |
| cp1251 | 19 | Cyrillic pages (InMemoriam, UFNO, old programmes, `ooi`, `fvus`, ELI-BG) |
| UTF-16 (BOM) | 1 | `Programs/MS/LFO/fotonicStructures/KONSPEKT 2003.html` (Word export) |
| cp1252 | 7 | `saltiel/*`, `lstoyanov/` — French/German accents (Chériaux, Université, Frühjahrstagung) |

**A blanket `iconv -f cp1251` (ARCHITECTURE §17 phase 2) would corrupt the cp1252 pages** (é → й, ü → ь). Conversion rule for the migration script:
0. If the file starts with a UTF-16 or UTF-8 byte-order mark → that encoding.
1. If the bytes decode as strict UTF-8 → UTF-8 (ignore `<meta charset>`).
2. Else if `<meta>` declares `windows-1252` → cp1252.
3. Else → cp1251.
4. Check: BG pages must be mostly Cyrillic; EN pages must contain no Cyrillic letters inside Latin words.

Source HTML: hand-written HTML 4, FrontPage and Word exports (`mso-*` styles, `*_files/` folders) — strip all styling, keep headings, lists, tables, links.

## 6. Data issues to verify (with the people concerned)

1. ~~**Staff list**~~ — resolved 2026-11-28 (§4).
2. **Lecturers differ between EN and BG**:
   - Matrix optics: EN `courses-en.html` says Горунски, BG syllabus says Гайдарджиев (the practicum is Горунски's).
   - Polarization optics: EN says Димитров, BG MSc syllabus says Горунски.
   - Optical communications: EN says Бъчваров, BG MSc syllabus (Оптични комуникационни мрежи) says Горунски. These may be different courses.
   - Fourier optics and applications (EN, Бъчваров): no BG syllabus; possibly = Оптична обработка на информация.
3. **Missing from the mirror** (38 links, probably dead on the live site too): 16 pages of the 2003–2006 LFO programme (`Programs/MS/LFO/UPRG/*`), 8 UFNO 2009 sub-pages, 9 `.avi` animations in `dreischuh/`, 3 PDFs in `saltiel/`, 2 handouts in `Programs/Handouts/`, 1 ELI-BG PDF.
4. **Lab heads** (legacy `researchlabs.html`: Христов, Бъчваров — both former members) and the fslab team (legacy titles outdated): the new pages list no heads and only current staff in the team — confirm.
5. **Contact**: address and fax taken from the old home page; the old webmaster e-mail belonged to a former member and was dropped — confirm the fax number and whether the department wants a general e-mail address.

## 7. Decisions

D2–D6 accepted as recommended on 2026-11-27 (ARCHITECTURE.md rev 4). D1 open.

| # | Question | Options | Decision |
|---|---|---|---|
| D1 (open) | Legacy video (8 clips, 374 MB in 3 formats) | YouTube channel (separate task) · archive on the faculty server (§16 #4) · mp4 in the repo (2 clips exceed 25 MB, need re-encoding) | Wait for the YouTube decision; keep only mp4 (all current browsers play it); 2 clips (`stoyan2`, `stoyan3`) are not linked anywhere |
| D2 | Former staff (29) and defended PhDs (47) | Lists in `people/_index.md` · one person file each (`active: false`) | Lists; person files only where there is content (Saltiel, Stamenov) |
| D3 | Personal sites and 258 paper PDFs (194 MB) | Re-host PDFs · link by DOI · keep the publication lists only | **Revised 2026-11-28**: rights and consent confirmed → publication lists on person pages, legacy PDFs re-published. Migrated before the CMS configuration — **done** (Rev 10) |
| D4 | Course lecturers outside the department | Person file for each · free-text field | Optional free-text field `external_lecturers` on courses (content model change, §7.2) |
| D5 | Archive material (UFNO 2009, LFO 2003–06, advertising PDFs, ELI-BG 2007–08) | Archive page with short entries + PDFs · drop | Archive page with one-line entries; keep PDFs < 3 MB |
| D6 | English coverage | Full translation · minimal EN pages | EN: history, people, labs, research, course list; EN course pages with front matter only (title, lecturers, hours, ECTS) until translated |

## 8. Migration order

1. Scripts in `_tools/migrate/` of the maintainer's project folder — **not** in the repository (the file policy forbids `.py`): decode per §5, strip Word/FrontPage markup, HTML → Markdown, write front matter. Done for courses: `migrate_courses.py <mirror> <repo>` (`--check` = dry run).
2. ~~Courses (40 BG + 40 EN, §3)~~ **done** → ~~people~~ **done** → ~~education pages~~ **done** (`migrate_education.py`; multimedia → D1, „Интересно“ PDFs → rights check) → ~~research~~ **done** (`migrate_research.py`) → ~~about~~ **done** (`migrate_about.py`). → ~~D3 personal publication pages~~ **done** (`migrate_personal.py`; PDFs copied by `copy-personal-pdfs.bat`, sanitized PDFs and the converted `.ppt` committed directly). Remaining: D1 video.
3. Materials: the legacy site has almost no course materials (one PDF in `Programs/BS/MISC/`, handouts missing); lecturers upload them via Pages CMS (phase 3).
4. Images: `fslab/` and `InMemoriam/ks.jpg` → `assets/images/`; gif decorations dropped.
5. After each step: `hugo` build, `check-files.sh`, review on the staging preview.

## 9. Not migrated (completeness check 2026-11-28)

Every file of the mirror was classified against the repository. Everything not listed here is migrated.

| What | Size | Status |
|---|---|---|
| Personal sites `dreischuh/` (publication list, 98 abstract pages, 123 PDFs), `saltiel/` (CV, publications, teaching, collaborations, 135 PDFs, 1 `.ppt`), `lstoyanov/` (publication list) | 107 pages, 259 files, 195 MB | **Done — D3**: `people/dreischuh.md`, `people/s-saltiel.md` (BG + EN, content in English), publications on `people/stoyanov.md`; all 259 files in `static/materials/{dreischuh,s-saltiel}/` (lowercase names), `SaltielNATO_02.ppt` → PDF. 10 PDFs sanitized (`/Launch` buttons in A42, embedded Springer `.joboptions` in 8 APB/Acton papers, rule-8 false positive in A44). Not migrated: 98 abstract pages (abstracts are in the PDFs), 9 `.avi` (D1), Салтиел's personal data (date of birth, nationality, marital status), contact block and footer; 7 links to files missing from the old site (`Ben+Saltiel+JOSAB+591.pdf`, `Robert+ApplPhysLett_89_2006.pdf`, `OE+BFJohnston_Erratum.pdf`, `FailacheJKoP.pdf`, `DutierJPhys2004.pdf`, `Horacio-COLOQ6_2000.pdf`, `kivshar99OL.pdf`) |
| `photonics/Lasers/` „Интересно“ (reading list, 6 PDFs) | 21.5 MB | **Done** — `education/lasers-reading.md`, PDFs in `static/materials/reading/` (rights confirmed) |
| `photonics/AV/` (8 clips × 3 formats) and its 9 pages | 374 MB | **Open — D1** (video) |
| `UFNO2009/` (programme, call for papers, registration, transport) | 5 pages | **Done** — `about/ufno-2009.md` (BG + EN): overview and full programme; registration, fees, venue, visa pages not migrated (2009 logistics) |
| MSc „Лазерна физика и оптика“ 2003–2006 (`UPMLFO.HTML`, `KONSPEKT 2003.html`, `REFS/LMDK.HTML`, `MS2004.HTML`) | 4 pages | **Done** — `about/msc-laser-physics-optics.md`: description, 2005 curriculum, „Фотонни структури“ syllabus; 2004 fees/admission rules and the entrance-exam syllabus not migrated |
| Memorial fund pages and PDFs (2005) | 4 files | Excluded: bank accounts, donor list |
| `ELI-BG/…/Site_Choice_Kickoff_Paris_Feb08.pdf` | 0.8 MB | Excluded: `/Launch` actions (§11.1 rule 8). Can now be sanitized like the D3 PDFs (Rev 10) and added to the archive page |
| `lt1_l-H038.html` | 1 page | Excluded: duplicate of `lt1-H038` |
| Frames, menus, `LINKS/index.html`, decorative images (flags, banners, `milleniu.gif`, QR code), e-mail images, CSS, Word-export `*_files/` | — | Excluded: replaced by the new theme |
| Course notes linked from `REFS/LMDK.HTML` (`Programs/Handouts/Zapiski kym LMDK.pdf`, `… OFO_G1_G5.pdf`) | — | Missing from the mirror — ask the author (Х. Стоянов, former member) or drop |

Courses in the legacy English list (`courses-en.html`) **without a syllabus** on the old site, hence without a course page: *Fourier optics and applications* (Бъчваров) and *Optical communications* (BSc, Бъчваров; also in the photonics curriculum as plain text). Lecturer differences between `courses-en.html` and the BG syllabi — **resolved 2026-11-28 in favour of the BG syllabi**: Polarization optics — Горунски, Laser spectroscopy — Жекова, Matrix optics — Гайдарджиев.
