// ─────────────────────────────────────────────────────────────
//  EDIT HERE: your brand details, used by every social post.
//  Then run ./social/render.sh to regenerate the PNGs.
// ─────────────────────────────────────────────────────────────
window.BRAND = {
  name: "Atelier Menu",            // your studio / page name
  nameAr: "أتولي منيو",            // Arabic version of the name
  whatsapp: "06 00 00 00 00",      // WhatsApp number shown on posts
  instagram: "@atelier.menu",      // Instagram / Facebook handle
  city: "Partout au Maroc",        // where you work
  delay: "48h",                    // delivery time

  // Example prices in DH: change them to your real prices.
  prices: { essentiel: 390, pro: 690, premium: 990, promo: 150 }
};

// Fills every element that has data-b="key" (e.g. data-b="prices.pro").
document.addEventListener("DOMContentLoaded", () => {
  document.querySelectorAll("[data-b]").forEach(el => {
    const v = el.dataset.b.split(".").reduce((o, k) => o && o[k], window.BRAND);
    if (v !== undefined) el.textContent = v;
  });
});
