# Installation

## 1. Prerequisites

- Elixir ~> 1.15 with Erlang/OTP. Verify with `elixir --version`.

## 2. Obtain the Code

Clone the repository to your local machine:

```sh
git clone <repository-url> opal
cd opal
```

## 3. Install Dependencies

Fetch and compile all Elixir dependencies:

```sh
mix deps.get
```

## 4. Environment Configuration

Copy the example environment file and edit it with your values:

```sh
cp .env.example .env
```

See `.env.example` for the required variables and their descriptions.

## 5. Database Setup

Opal uses SQLite for data storage. Run the setup task to create and migrate the database:

```sh
mix ecto.setup
```

This will create the development database (`opal_dev.db`) and run any pending migrations found in `priv/repo/migrations/`.

If you only need to run migrations later, use:

```sh
mix ecto.migrate
```

## 6. Start the Development Server

Launch the Phoenix server with hot reloading:

```sh
mix phx.server
```

Visit [http://localhost:4000](http://localhost:4000) in your browser.

## 7. Run Tests

Execute the test suite:

```sh
mix test
```

## 8. Production Build

To create a standalone release:

```sh
MIX_ENV=prod mix release
```

## 9. Troubleshooting

- **Elixir version mismatch:** Ensure you are using Elixir ~> 1.15. Check with `elixir --version`. If you have the wrong version, use a version manager like `asdf` or `kiex`.
- **Dependency compilation errors:** Try running `mix deps.clean --all` followed by `mix deps.get` again.
- **Database issues:** If the database file becomes corrupt, delete `opal_dev.db` (and `opal_dev.db-*` wal/shm files) and run `mix ecto.setup` again.
- **Environment variables not loaded:** The app may use a library like `dotenvy` to load `.env`. Ensure you have sourced the environment or use `source .env` if needed.