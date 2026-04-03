defmodule BrierWeb.Router do
  use BrierWeb, :router

  import TimelessPhoenix.Router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {BrierWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", BrierWeb do
    pipe_through :browser

    get "/", PageController, :home
  end

  # Other scopes may use custom stacks.
  # scope "/api", BrierWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:brier, :dev_routes) do
    scope "/dev" do
      pipe_through :browser

      timeless_phoenix_dashboard("/dashboard", metrics: BrierWeb.Telemetry)
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
