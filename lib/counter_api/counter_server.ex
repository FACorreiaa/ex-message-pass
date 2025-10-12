defmodule CounterApi.CounterServer do
  use GenServer

  def start_link(name) do
    GenServer.start_link(__MODULE__, 0, name: via_tuple(name))
  end

  defp via_tuple(name), do: {:via, :gproc, {:n, :l, {:counter, name}}}

  @impl true
  def init(value) do
    {:ok, value}
  end

  # Message passing
  @impl true
  def handle_call(:get, _from, value) do
    if :rand.uniform() < 0.5, do: raise "Simulated crash!"
    {:reply, value, value}
  end

  @impl true
  def handle_cast({:increment, amount}, value) do
    {:noreply, value+amount}
  end

  @impl true
  def handle_cast({:decrement, amount}, value) do
    {:noreply, value-amount}
  end

  # Public APIs
  def get(name) do
    GenServer.call(via_tuple(name), :get)
  end

  def increment(name, amount \\ 1) do
    GenServer.cast(via_tuple(name), {:increment, amount})
  end

  def decrement(name, amount \\ 1) do
    GenServer.cast(via_tuple(name), {:decrement, amount})
  end
end
