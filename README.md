# Colchagua Emprende (optisoft.cl)

Landing page for Colchagua Emprende (formerly Optisoft; new domain colchaguaemprende.cl): we help small and medium businesses get organized (know whether they
make money), get seen and grow. Our product, Mi Negocio, lives at https://mi-negocio.optisoft.cl
(repo: SirErisstolf/mi-negocio).

Plain HTML + CSS, no build step and no JavaScript. Same palette as Mi Negocio, light and dark mode.

```
index.html          the page (Spanish)
favicon.svg
robots.txt  sitemap.xml
assets/style.css
assets/logo.svg     round badge: sun rising over Colchagua hills and vineyard rows
assets/img/         Mi Negocio screenshots (demo data, light theme, 2x)
```

## Preview
```bash
python3 -m http.server 8090 --bind 127.0.0.1    # http://127.0.0.1:8090
```

## Deploy
`cp .ftpconfig.example .ftpconfig`, fill it in, then `./deploy.sh` (or `./deploy.sh --dry-run`).

**Never** mirror the whole folder with `--delete`: `public_html` also holds
`mi-negocio.optisoft.cl/` (that subdomain's document root), `.htaccess`, `.well-known/` and
`cgi-bin/`. `deploy.sh` only uploads the root files and syncs `assets/`.

## Content facts (keep in sync with the business)
- WhatsApp +56 9 7518 9609 · info@colchaguaemprende.cl
- Mi Negocio: launch price 0,5 UF/month (50% off 1 UF), VAT included, no contract.
- Other services: quoted on request.
- Privacy promise: we don't look at a business's data unless they ask us for help.

## Share image
`assets/img/share.png` (1200×630) is the link preview for WhatsApp, Facebook, LinkedIn… It is rendered
from `tools/share.html` (open it in Chrome at 1200×630 and take a screenshot). `tools/` is not deployed.
