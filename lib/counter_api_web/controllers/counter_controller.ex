defmodule CounterApiWeb.CounterController do
  use CounterApiWeb, :controller

  def create(conn, %{"name" => name}) do
    case CounterApi.CounterSupervisor.start_counter(name) do
      {:ok, _pid} -> json(conn, %{message: "Counter #{name} created"})
      {:error, reason} -> json(conn, %{error: reason})
    end
  end

  def get(conn, %{"name" => name}) do
    value = CounterApi.CounterServer.get(name)
    json(conn, %{value: value})
  end

  def increment(conn, %{"name" => name, "amount" => amount}) do
    amount = String.to_integer(amount)
    CounterApi.CounterServer.increment(name, amount)
    json(conn, %{message: "Incremented by #{amount}"})
  end

  def decrement(conn, %{"name" => name, "amount" => amount}) do
    amount = String.to_integer(amount)
    CounterApi.CounterServer.decrement(name, amount)
    json(conn, %{message: "Decremented by #{amount}"})
  end
end
