defmodule TruquitoElixirWeb.PageController do
  use TruquitoElixirWeb, :controller

  def index(conn, _params) do
    IO.puts(
      "batata"
      |> String.downcase()
      |> String.upcase()
    )

    send_resp(conn, 200, "<html><body><h1>funciona</h1></body></html>")
  end
end
