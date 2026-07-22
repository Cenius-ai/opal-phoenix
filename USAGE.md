# Usage

After installation, start the development server with `mix phx.server` and open [http://localhost:4000](http://localhost:4000).

## Pages and Navigation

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

## Workflow Example

1. Start at the home page and click **Dashboard** in the navigation.
2. The dashboard lists existing bills (seeded demo data may be present initially).
3. Click **Add Bill** to go to the new bill form. Fill in the details and submit.
4. The bill appears in your dashboard and can be viewed or edited by clicking its title.
5. Adjust settings as needed via the **Settings** page.