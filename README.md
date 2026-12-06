# Resto-Catalogs

Print-ready Moroccan restaurant menus for a portfolio. A4, bilingual French / Arabic, prices in dirhams (DH).

| Menu | Type | Pages | Source | PDF |
|---|---|---|---|---|
| Dar Zitoun · دار الزيتون | Traditional restaurant (tajines, couscous, pastilla) | 2 | `menus/dar-zitoun/` | `pdf/dar-zitoun.pdf` |
| Snack Al Baraka · سناك البركة | Snack / fast-food (tacos, sandwichs, pizza) | 1 | `menus/snack-al-baraka/` | `pdf/snack-al-baraka.pdf` |
| Café Nour · مقهى النور | Breakfast café (msemen, beghrir, formules) | 1 | `menus/cafe-nour/` | `pdf/cafe-nour.pdf` |
| Al Bahr · مشاوي البحر | Seafood grill (fish by the kilo) | 1 | `menus/al-bahr/` | `pdf/al-bahr.pdf` |
| Ftour Dar Yasmine · فطور رمضان | Ramadan ftour menu, **with photos** | 1 | `menus/ftour-dar-yasmine/` | `pdf/ftour-dar-yasmine.pdf` |
| Auberge Aït Atlas · نزل آيت الأطلس | Berber wood-fire cuisine, **with photos** | 1 | `menus/auberge-ait-atlas/` | `pdf/auberge-ait-atlas.pdf` |
| Pâtisserie Lalla Zahra · حلويات للا زهرة | Pastry shop & tea salon, **with photos** | 1 | `menus/patisserie-lalla-zahra/` | `pdf/patisserie-lalla-zahra.pdf` |

Open `index.html` for the gallery.

## Editing and printing

- Each menu is one HTML file. Every `.sheet` element is exactly one A4 page; shared page setup is in `assets/print.css`.
- To print from a browser: open the menu, click **Imprimer / PDF**, keep margins at "None" and turn on "Background graphics".
- To rebuild all PDFs (needs Chrome, Brave or Edge):

```sh
./scripts/build-pdf.sh
```

- To refresh the gallery thumbnails on macOS:

```sh
for f in pdf/*.pdf; do sips -s format png -Z 900 "$f" --out "assets/thumbs/$(basename "$f" .pdf).png"; done
```

If you add dishes, rebuild the PDF and check nothing is cut off at the bottom of the page.

## Photos

Food photos live in `assets/img/` and come from Wikimedia Commons under free licences (CC0, CC BY, CC BY-SA). Each menu prints its photo credits at the bottom; the full list with links is in `CREDITS.md`. Keep the credits if you reuse the photos. The photos are about 1400 px wide: fine for a portfolio and home printing, but swap in higher-resolution shots before professional printing.

Avoid blurred `box-shadow`/`text-shadow` in menus: some PDF viewers (macOS Preview) and print software render them as grey boxes.

All restaurants, dishes and prices are fictional.
