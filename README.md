# Opal — Elixir/Phoenix personal finance tracker reference implementation

**Opal** is a free, open-source personal finance tracker built with Elixir/Phoenix. Opal is a personal bill reminder app built with Phoenix (Elixir) for a single user. Run it locally, deploy it as a self-hosted personal finance tracker, or [remix it on cenius.ai](https://cenius.ai/marketplace/p/opal-2?ref=gh&utm_campaign=opal-phoenix) to make it your own — the whole application (code, design, seeded demo data) ships in this repository under the Apache-2.0 license.

[![License: Apache 2.0](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](LICENSE) ![Stack](https://img.shields.io/badge/Stack-Elixir%2FPhoenix-3b82f6) [![Built with cenius.ai](https://img.shields.io/badge/Built%20with-cenius.ai-8b5cf6)](https://cenius.ai)

[![Open in cenius.ai](https://img.shields.io/badge/▶%20Open%20%26%20edit%20in-cenius.ai-8b5cf6?style=for-the-badge)](https://cenius.ai/marketplace/p/opal-2?ref=gh&utm_campaign=opal-phoenix)

> **▶ [Open & edit in cenius.ai](https://cenius.ai/marketplace/p/opal-2?ref=gh&utm_campaign=opal-phoenix)** — one click to an editable workspace: describe changes in plain English, get an instant preview, one-click deploy and host. Modifications made on the platform come with full rebrand & relicense rights.

_Local clone? See [Quick start](#quick-start) below. cenius.ai is the zero-setup path._

## Demo

![Opal — personal finance tracker](.github/media/poster.png)

![Opal demo — personal finance tracker built with Elixir/Phoenix](.github/media/hero_flagship.gif)

▶ **[Watch the full demo video](https://cenius.ai/marketplace/p/opal-2?ref=gh&utm_campaign=opal-phoenix)** — the complete walkthrough, playing on the project's cenius.ai page · [MP4 file](.github/media/demo.mp4)

## Screenshots

<img src=".github/media/shot-1.png" width="32%" alt="Opal personal finance tracker screenshot 1"/> <img src=".github/media/shot-2.png" width="32%" alt="Opal personal finance tracker screenshot 2"/> <img src=".github/media/shot-3.png" width="32%" alt="Opal personal finance tracker screenshot 3"/>

## Features

- Add a bill
- View upcoming bills
- Mark a bill as paid
- Edit and delete bills
- Recurring bill logic
- Dark mode toggle
- Responsive design
- Seeded demo data

## Quick start

```bash
./install.sh   # installs dependencies + seeds demo data
```

See [`INSTALL.md`](INSTALL.md) for full setup and usage instructions.

## Usage guide

After installation, start the development server with `mix phx.server` and open [http://localhost:4000](http://localhost:4000).

### Pages and Navigation

- **Home page**  
  The landing page (`lib/opal_web/live/page_live.ex`) gives an introduction to Opal.

- **Dashboard** (`/dashboard`)  
  Provides an overview of your bills and upcoming reminders. See `lib/opal_web/live/dashboard_live.ex`.

- **Bills**  
  Manage individual bills:
  - **Create**: Visit `/bills/new` to add a new bill (`lib/opal_web/live/bill_live/new.ex`).
  - **View**: See details at `/bills/:id` (`lib/opal_web/live/bill_live/show.ex`).
  - **Edit**: Modify a bill at `/bills/:id/edit` (`lib/opal_web/live/bill_live/edit.ex`).

  All bill interactions use the form component in `lib/opal_web/live/bill_live/form_component.ex`.

- **Settings** (`/settings`)  
  Configure user preferences and application settings. See `lib/opal_web/live/settings_live.ex`.

### Workflow Example

1. Start at the home page and click **Dashboard** in the navigation.
2. The dashboard lists existing bills (seeded demo data may be present initially).
3. Click **Add Bill** to go to the new bill form. Fill in the details and submit.
4. The bill appears in your dashboard and can be viewed or edited by clicking its title.
5. Adjust settings as needed via the **Settings** page.

_Full guide: [`USAGE.md`](USAGE.md)_

## Architecture

Elixir/Phoenix application, delivered as a complete, runnable project (56 files). Top-level layout: `config/`, `lib/`, `priv/`. `install.sh` provisions dependencies and seeds demo data, so the app boots with something to show. Setup details live in [`INSTALL.md`](INSTALL.md).

## FAQ

### How do I self-host Opal?

`git clone` + `./install.sh` gets you a running instance — the install script provisions dependencies and demo data. Full steps live in [`INSTALL.md`](INSTALL.md); nothing external is needed to try it.

### Can I rebrand or white-label Opal?

Yes — and the easiest way is [remixing it on cenius.ai](https://cenius.ai/marketplace/p/opal-2?ref=gh&utm_campaign=opal-phoenix): modifications made on the platform come with full rebrand and relicense rights over your derivative.

### Can I change Opal without writing code?

Open it on [cenius.ai](https://cenius.ai/marketplace/p/opal-2?ref=gh&utm_campaign=opal-phoenix) and describe the changes you want in plain English — the platform modifies the app and gives you a new, downloadable build.

### Which technology stack does Opal use?

Elixir/Phoenix. The full source in this repository is exactly what the app runs. Highlights include view upcoming bills.

### Is Opal free for commercial use?

Yes — it ships under the Apache-2.0 license, which permits commercial use, modification and redistribution. The full text is in [LICENSE](LICENSE).

## License & rebranding

Released under the [Apache License 2.0](LICENSE) (© 2026 Cenius AI) — free for personal and commercial use. The Cenius name/logo are trademarks (see NOTICE).

**Need a customized version?** [Remix this app on cenius.ai](https://cenius.ai/marketplace/p/opal-2?ref=gh&utm_campaign=opal-phoenix) — modifications made on the platform come with **full rebrand & relicense rights** over your derivative.

## Built with cenius.ai

This entire application — code, design, seeded demo data — was generated on **[cenius.ai](https://cenius.ai)** from a plain-English description.

- 🚀 [Build your own app on cenius.ai](https://cenius.ai)
- 🎛️ [Remix Opal on the marketplace](https://cenius.ai/marketplace/p/opal-2?ref=gh&utm_campaign=opal-phoenix) — open it in a workspace, prompt for changes, and ship your own version.

More open-source apps: [the Cenius-ai catalog](https://github.com/Cenius-ai) · [showcase index](https://github.com/Cenius-ai/showcase)
