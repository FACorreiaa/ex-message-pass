defmodule CounterApiWeb.Router do
  use CounterApiWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", CounterApiWeb do
    pipe_through :api

    post "/counters", CounterController, :create
    get "/counters/:name", CounterController, :get
    post "/counters/:name/increment", CounterController, :increment
    post "/counters/:name/decrement", CounterController, :decrement
  end
end
