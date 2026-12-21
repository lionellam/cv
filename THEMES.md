# Theme Configuration

The CV site supports four visual themes, each with a light and dark variant. The active theme is set in `config.js` and applies site-wide without any changes to the HTML or layout.

## How to Switch Themes

Open `config.js` and change the `theme` value:

```js
const SITE_CONFIG = {
  theme: "gold" // change this value
};
```

Save the file and reload the page in your browser.

To try a theme without editing `config.js`, open the site from a local server and add `?theme=` to the address, for example `http://localhost:8080/?theme=glass`. This works on the reading list and article pages too, and is ignored on the live site.

---

## Available Themes

### `gold` — Warm, Classic, Professional
The default theme. Warm off-white background, navy type, and gold accents. A refined, timeless look suited to a professional CV.

### `slate` — Cool, Modern, Sharp
A cool-toned theme with a light grey background, dark slate type, and electric blue accents. Clean and contemporary.

### `paper` — Editorial, Minimal, Refined
A stark white background with black type and deep red accents. Headings use a serif font for an editorial, print-inspired feel.

### `glass` — Frosted, Light, Colourful
From the Glass Theme in Hercules: see-through frosted glass over a plain backdrop with one soft glow at the top left (blue in light, gold in dark), with blue accents in light and gold accents in dark. The side menu and top bars blur what passes behind them, and the buttons are drawn as in Hercules: **Download CV** is a blue gradient capsule with white text (gold with dark text in dark), the links and the light/dark switch are frosted glass capsules, back to top is a round glass button, and the reading list's filters are a glass segmented control. In the sidebar layout on wide screens, the backdrop carries on past the top and bottom of the page when you pull past the ends. With Reduce Transparency switched on in the device's settings, or in a browser without blur, the surfaces are solid.

---

## Dark Mode

Each theme has a built-in dark variant. Visitors can toggle dark mode using the moon/sun button in the navigation bar, or, in the sidebar layout on wider screens, the **Light** / **Dark** tabs at the bottom of the side menu. Their preference is saved automatically in the browser.

The dark mode toggle works on top of whichever base theme is configured — so there are effectively eight combinations:

| Base Theme | Light | Dark |
|---|---|---|
| Gold | `gold` | `gold-dark` |
| Slate | `slate` | `slate-dark` |
| Paper | `paper` | `paper-dark` |
| Glass | `glass` | `glass-dark` |

---

## Where the Themes Live

| File | Purpose |
|---|---|
| `config.js` | Sets the active base theme |
| `css/theme.css` | Defines CSS variables for all eight theme variants, and the Glass theme's see-through surfaces |
| `css/base.css` | Layout and structure — shared across all themes, not edited for theming |
