defmodule BrierWeb.PageController do
  use BrierWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
