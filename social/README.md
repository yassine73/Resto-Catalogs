# Social posts: selling the menu-design service

Seven ready-to-post designs for Instagram and Facebook. The finished PNGs are in `out/`.

| File | Format | Purpose |
|---|---|---|
| `01-hero` | Post 1080×1350 | Main ad / first post: what you do |
| `02-styles` | Post 1080×1350 | Portfolio: the 7 menu styles |
| `03-comment-ca-marche` | Post 1080×1350 | The 3 steps and what's included |
| `04-tarifs` | Post 1080×1350 | Price packs and the printing option |
| `05-promos` | Post 1080×1350 | Upsell: promo visuals (Ramadan, Aïd…) |
| `06-avant-apres` | Post 1080×1350 | Before / after: the most convincing one |
| `07-story` | Story 1080×1920 | Stories and Reels cover |

**Carousel tip:** post 01 → 06 → 02 → 03 → 04 together as one carousel. Then post 05 and 06 on their own later in the week.

## Change your details

Edit `brand.js` for your name, WhatsApp number, handle, delivery time and prices, then run:

```sh
./social/render.sh
```

If you change a menu, rebuild its PDF first (`./scripts/build-pdf.sh`), then refresh the mockup images:

```sh
for f in pdf/*.pdf; do sips -s format png -Z 1500 "$f" --out "social/img/menus/$(basename "$f" .pdf).png"; done
```

## Captions (copy and paste)

**01 Hero**
> Votre menu est la première chose que vos clients lisent. 🍽️
> On crée des menus de restaurant en français + arabe, prêts à imprimer, en 48h.
> منيو زوين كيجيب كليان كثر 👌 صيفط لينا المنيو ديالك فالواتساب.
> 📲 WhatsApp : 06 00 00 00 00

**02 Styles**
> Restaurant traditionnel, snack, café, poisson, pâtisserie… chaque restaurant mérite son propre style. Lequel vous ressemble ? 👇
> شنو هو الستيل لي كيشبه المطعم ديالك؟

**03 Comment ça marche**
> 1️⃣ Vous envoyez une photo de votre carte
> 2️⃣ On crée le design
> 3️⃣ Vous recevez le PDF prêt à imprimer
> ساهلة: صيفط تصويرة، وكتوصلك المنيو واجدة.

**04 Tarifs**
> Des prix clairs. Devis gratuit en 10 minutes sur WhatsApp, et vous payez après validation du design. ✅
> Option : impression et plastification livrées au restaurant.

**05 Promos**
> Ramadan approche 🌙 Vos offres (ftour, menu du jour, Aïd) méritent un visuel qui donne envie.
> العروض ديالك خاصها تبان مزيان فإنستغرام.

**06 Avant / Après**
> Même carte. Autre impression. 👀 Envoyez-nous votre menu actuel, on vous montre ce qu'il peut devenir.
> صيفط لينا المنيو ديالك دابا.

**Hashtags**
`#menu #restaurantmaroc #designmenu #maroc #casablanca #rabat #marrakech #tanger #fes #agadir #snack #cafe #restaurant #ramadan #ftour #منيو #مطعم #المغرب`
