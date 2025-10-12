import Config

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :ex_counter_api, ExCounterApiWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "gfsU89pVgh5X56qpZqwLdazd3Bv0oSb5gyQScUCN3NnfJ4xxfwH3iQy3hWgYi9Zy",
  server: false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime
