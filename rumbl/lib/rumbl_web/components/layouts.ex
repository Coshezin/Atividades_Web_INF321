defmodule RumblWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use RumblWeb, :html

  embed_templates "layouts/*"

  @doc """
  Renders your app layout.
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://phoenix.hexdocs.pm/scopes.html)"

  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <div class="app-shell">
      <aside class="sidebar">
        <div class="sidebar-brand">
          <.link navigate={~p"/"}>Rumbl</.link>
        </div>

        <nav class="sidebar-nav" aria-label="Navegação principal">
          <.link navigate={~p"/"} class="sidebar-link">Início</.link>
          <.link navigate={~p"/videos"} class="sidebar-link">Vídeos</.link>
          <.link navigate={~p"/users"} class="sidebar-link">Usuários</.link>
        </nav>
      </aside>

      <div class="content-column">
        <main class="main-content">
          {render_slot(@inner_block)}
        </main>
      </div>
    </div>

    <.flash_group flash={@flash} />
    """
  end

  @doc """
  Shows the flash group with standard titles and content.
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} class="flash-group" aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />
    </div>
    """
  end
end
