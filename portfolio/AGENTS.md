# Portfolio Project — Agentic Coding Configuration

## Project Overview
This is Beverly Faith's premium single-page web portfolio built with Vanilla HTML, CSS, and JavaScript.
It features glassmorphism design, three color themes (Cosmic Dark, Cyber Emerald, Clean Light),
interactive animations, project filtering, skill tabs, a timeline, and a contact form.

## Project Structure
```
portfolio/
├── index.html                  # Main HTML — all sections live here
├── style.css                   # All CSS: design tokens, themes, layout, animations
├── main.js                     # All JS: mouse glow, theme switching, tabs, filters, form
└── assets/
    └── images/
        ├── avatar.png          # Profile/hero avatar image
        ├── project_dash.png    # Analytics dashboard project thumbnail
        ├── project_canvas.png  # Creative canvas tool project thumbnail
        └── project_ai.png      # AI assistant project thumbnail
```

## Design System

### Themes
The body element receives one of three theme classes:
- `theme-cosmic` — Default: deep violet/purple on near-black background
- `theme-cyber` — Emerald green neon on dark background
- `theme-light` — Royal indigo on clean white/light gray background

Theme selection is persisted to `localStorage` under key `alex-portfolio-theme` (key preserved for backward compatibility).

### CSS Variables (per theme)
All design tokens are declared as CSS custom properties on `body.theme-*`:
- `--bg-primary`, `--bg-secondary` — Page background shades
- `--text-primary`, `--text-secondary` — Text colors
- `--accent-primary`, `--accent-secondary` — Brand accent colors
- `--accent-glow` — Glow shadow color (RGBA of accent)
- `--card-bg`, `--card-border`, `--card-shadow` — Glassmorphic card appearance
- `--nav-bg` — Blurred navbar background
- `--input-bg` — Form input background
- `--mouse-glow-color` — Mouse tracking radial gradient color

### Typography
- **Headings**: `Cabinet Grotesk` (Google Fonts), weights 400–900
- **Body**: `Inter` (Google Fonts), weights 300–600

## Key Interactive Features
1. **Mouse glow** — Radial gradient in `#mouse-glow` follows cursor via `--mouse-x`/`--mouse-y` CSS vars
2. **Navbar shrink** — Adds `.navbar-shrink` class when scrollY > 50px
3. **Theme selector** — Dropdown toggled on `.theme-btn` click, applies `theme-{name}` body class
4. **Mobile menu** — Toggle button slides nav in/out via `.active` class on `.nav-menu`
5. **Skills tabs** — `.skills-tab-btn[data-tab]` shows `.skills-pane#pane-{tab}`
6. **Project filters** — `.filter-btn[data-filter]` shows/hides `.project-card[data-category]`
7. **Scroll reveal** — `IntersectionObserver` adds `.revealed` to `.reveal-on-scroll` elements
8. **Contact form** — Simulates async send: spinner → success alert → reset (1.5s delay)

## HTML Sections (IDs)
| ID | Description |
|---|---|
| `#hero` | Full-viewport hero with floating code card |
| `#about` | Bio, skills tabs, and avatar |
| `#projects` | Filterable project cards grid |
| `#experience` | Alternating timeline cards |
| `#contact` | Contact details + form |

## Conventions for AI Agents
- All interactive elements have unique, descriptive IDs (e.g. `#filter-dev`, `#tab-btn-design`)
- Project cards use `data-category` attribute for filtering logic
- Skill tabs use `data-tab` attribute, panes use `id="pane-{tab}"`
- Theme options use `data-theme` attribute
- Do NOT inline CSS in HTML — all styling goes in `style.css`
- Do NOT inline JS in HTML — all logic goes in `main.js`
- When adding a new project card, follow the `.project-card.glassmorphic[data-category]` pattern in `index.html`
- When adding a new theme, declare all required CSS variables under a new `body.theme-{name}` block in `style.css` and add a `.theme-option` button in `index.html`

## Customization Guide
### Updating Personal Information
Edit `index.html`:
- **Name & tagline**: Hero section `#hero-main-title` and `#hero-sub` (currently set to Beverly Faith)
- **Bio text**: About section paragraphs inside `.about-info`
- **Email**: `#contact-email` anchor `href` and visible text (currently `beverly@faithdev.io`)
- **Location**: `.detail-value` span in the location detail card
- **Social links**: `#social-link-github`, `#social-link-linkedin`, `#social-link-twitter`

### Adding a New Project
In `index.html`, copy a `.project-card` block inside `#projects-grid` and:
1. Set `data-category` to one of: `dev`, `design`, `ai`
2. Replace `src` on `.project-img` with your image path
3. Update `.project-cat`, `.project-title`, `.project-description`, and `.tag` spans

### Changing the Avatar
Replace `assets/images/avatar.png` with a new image (keep the same filename or update the `src` in `#avatar-profile-image`).
