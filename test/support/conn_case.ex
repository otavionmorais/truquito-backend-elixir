defmodule TruquitoElixirWeb.ConnCase do
  use ExUnit.CaseTemplate

  using do
    quote do
      @endpoint TruquitoElixirWeb.Endpoint

      use TruquitoElixirWeb, :verified_routes

      import Plug.Conn
      import Phoenix.ConnTest
      import TruquitoElixirWeb.ConnCase
    end
  end

  setup do
    {:ok, conn: Phoenix.ConnTest.build_conn()}
  end
end
