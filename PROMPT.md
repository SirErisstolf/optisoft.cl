# Colchagua Emprende — master prompt to rebuild the business from scratch

**Colchagua Emprende** (formerly Optisoft; domain colchaguaemprende.cl, closer to the target market of
the Colchagua valley) is a B2B offer for small and medium businesses in Chile: **we help them get organized,
get seen and grow** — "Ordena · Muestra · Crece". Its product is **Mi Negocio**
(repo `SirErisstolf/mi-negocio`, full app spec in that repo's `PROMPT.md`). This repo is the
public website, still served at https://optisoft.cl until the new domain is set up.

## 1. The business
- **Core idea:** many businesses sell every day and still don't know if they make money. Being
  "ordenado" starts with knowing, every month, how much you sold, how much you spent and how much you
  really earned. Our advice is grounded in the business's real numbers (from Mi Negocio), not
  generic recipes.
- **Who:** start with small food businesses (pizzerias, cafés, fast food), open to any simple
  business: crafts, shops, workshops/services, small manufacturing, home businesses.
- **Who does the work:** the founder, alone at first. Clients send photos/info; Claude helps produce
  content (descriptions, posts, captions, catalog text).
- **Confidentiality:** a business's data is theirs. Promise (worded honestly — it's a policy, not a
  technical barrier): **"No miramos tus datos a menos que tú nos pidas ayuda."** Every business is
  isolated; data is never shared or sold. The Mi Negocio admin panel never shows sales or expenses.
- **How we work:** 1) Conversamos (in-person meeting) → 2) Te dejamos todo listo (load products,
  configure tools, teach) → 3) Te acompañamos mes a mes. Mi Negocio registration is invite-only: the
  invite link is created after the meeting.

## 2. Services
- **Ordena:** Mi Negocio (Caja, gastos, balance del mes); monthly review of the numbers together;
  pricing help; guidance to formalize (SII start of activities, boleta electrónica, patente, sanitary
  permit — partner with an accountant, don't do accounting); payment methods (card readers, payment
  links).
- **Muestra:** Google Business Profile (Maps, hours, reviews); web page with their catalog/menu kept
  up to date (from Mi Negocio); WhatsApp Business (catalog, quick replies); Instagram/Facebook set up
  properly; basic brand kit (logo cleanup, colors, Canva templates); product photos.
- **Crece:** social content ("tú mandas fotos, nosotros lo armamos") — done-for-you or coaching;
  delivery apps (PedidosYa, Uber Eats, Rappi); reviews and loyalty; small local ads; workshops for
  business owners (one-to-many, builds community).
- Package later as monthly plans (Base / Presencia / Crecimiento) + one-time setup. Productize
  everything (checklists, templates). Partner instead of hiring. Start with paid pilots for
  testimonials. Watch out: community management eats hours.

## 3. Prices
- **Mi Negocio:** launch price 50% off → **0,5 UF al mes** (regular 1 UF), **IVA incluido**, **sin
  contrato** (cancel any month). Includes Caja, gastos, balance mensual, public catalog with QR and
  WhatsApp, and setup in one meeting.
- **Other services:** quoted on request ("Cotiza tu plan por WhatsApp"); no public prices yet.

## 4. Contact
WhatsApp **+56 9 7518 9609** (`https://wa.me/56975189609?text=…`, a different prefilled message per
button) · **info@colchaguaemprende.cl** (cPanel mailbox).
Social: Instagram https://www.instagram.com/colchaguaemprende.cl/ · Facebook
https://www.facebook.com/people/Colchagua-Emprende/61597038753082/ (no X/Twitter). Linked as "Síguenos" in
the green contact band and as icons in the footer.

## 5. Website (this repo)
- Plain HTML + CSS, **no JavaScript**, no framework; Spanish (es-CL); mobile-first; light and dark
  mode with the **same tokens as Mi Negocio** (primary `#0b6e63` light / `#3fb8a8` dark, income green,
  expense red, warm off-white background). System font.
- **Logo:** round badge: a golden sun (`#f2b73f`) rising behind teal hills, with vineyard rows in
  perspective running toward it (Colchagua + growth). Wordmark in one word, two colors: "colchagua**emprende**" ("emprende" bold in primary),
  next to the badge. `assets/logo.svg` and `favicon.svg` are the same badge.
- **Sections:** sticky top bar (logo, Servicios, Mi Negocio, Cómo trabajamos, Preguntas,
  "Conversemos") → hero "¿Tu negocio está **ganando** o **perdiendo** plata?" with a balance card
  (vendí $511.690 / gasté $85.000 / gané $426.690) → ¿Es para mi negocio? (chips) → "Ordenarse es
  saber cuánto ganas" (3 questions + Mi balance screenshot) → Ordena · Muestra · Crece cards + quote
  CTA → Mi Negocio (6 features, Caja and phone catalog screenshots, price card) → "Tus datos son
  tuyos" → Cómo trabajamos (3 steps + 3 reasons) → FAQ (`<details>`) → green contact band → footer with
  "Ingresar a Mi Negocio". WhatsApp prefilled messages start with "Hola Colchagua Emprende, …".
- **Screenshots:** real Mi Negocio screens with demo data, light theme, 2x, WebP
  (`assets/img/caja.webp`, `balance.webp`, `catalogo.webp`), taken with headless Chrome.
- **Share image:** `assets/img/share.png` 1200×630 (logo, hook, balance card; still has the old Optisoft logo — redo with the new brand), rendered from
  `tools/share.html`; Open Graph + `twitter:card summary_large_image` tags.
- `robots.txt`, `sitemap.xml`, canonical URL.

## 6. Hosting and deploy
- Same cPanel account as Mi Negocio. The site lives in `public_html`, which ALSO holds
  `mi-negocio.optisoft.cl/` (the subdomain's document root), `.htaccess`, `.well-known/`, `cgi-bin/`.
- `deploy.sh` (FTPS): uploads only `index.html, favicon.svg, robots.txt, sitemap.xml` and mirrors
  `assets/` (with `--delete` only inside `assets/`). **Never mirror `public_html` with `--delete`** —
  it would wipe the Mi Negocio subdomain folder. `--dry-run` shows the changes.
- After deploying, check https://optisoft.cl and that https://mi-negocio.optisoft.cl/api/health is
  still 200.
- `.ftpconfig` is gitignored; never print FTP_PASS.

## 7. Roadmap
- Domain switch to colchaguaemprende.cl: hosting decision, canonical/og URLs, sitemap, share image,
  and whether Mi Negocio moves to a colchaguaemprende.cl subdomain.
- Mi Negocio Phase 4: public web page per business from its catalog (photos, own domain), WhatsApp
  orders, Google-review QR, monthly report PDF, opt-in consultant view.
- Website: success stories from pilots (Pizzeria Roma first), example catalog link, contact form
  (needs mail sending + spam protection), plan pages once prices are defined.
