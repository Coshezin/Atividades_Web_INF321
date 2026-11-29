defmodule RumblWeb.ErrorHTMLTest do
  use RumblWeb.ConnCase, async: true

  # Bring render_to_string/4 for testing custom views
  import Phoenix.Template, only: [render_to_string: 4]

  test "renders 404.html" do
    assert render_to_string(RumblWeb.ErrorHTML, "404", "html", []) == "Page not found"
  end

  test "renders 500.html" do
    assert render_to_string(RumblWeb.ErrorHTML, "500", "html", []) == "Internal server error"
  end
end
