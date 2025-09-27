defmodule PentoWeb.WrongLive do
  use PentoWeb, :live_view

  # The mount function is called when the live view is first rendered
  # It initializes the socket with default values for score and message
  # The assign function is used to set the values in the socket
  # Setting values in maps in Elxir can be tedious, so assign is a convenient way to do it
  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign(socket, score: 0, message: "Make a guess", time: time())}
  end

  # Liveview looks for a template with the same name as the liveview module if the render function is missing
  # In this case, it will look for wrong_live.html.heex in the wrong_lives folder
  @impl true
  def render(assigns) do
    ~H"""
    <h1 class="mb-4 text-4xl font-extrabold">Your score: {@score}</h1>
    <h2>{@message}
      <br /> It's {@time}</h2>

    <br />
    <h2>
      <%= for n <- 1..10 do %>
        <.link
          class="bg-blue-500 hover:bg-blue-700
                 text-white font-bold py-2 px-4 border border-blue-700 rounded m-1"
          phx-click="guess"
          phx-value-number={n}
        >
          {n}
        </.link>
      <% end %>
    </h2>
    """
  end

  # This update to socket.assigns triggers the live view to re-render by sending some changes down to the client over the persistent WebSocket connection.
  @impl true
  def handle_event("guess", %{"number" => guess}, socket) do
    score = socket.assigns.score - 1
    message = "Your guess: #{guess}. Wrong. Guess again!"
    {:noreply, assign(socket, score: score, message: message, time: time())}
  end

  def time() do
    DateTime.utc_now() |> to_string
  end
end
