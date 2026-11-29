defmodule RumblWeb.VideoControllerTest do
  use RumblWeb.ConnCase, async: true

  test "GET /videos lists all videos", %{conn: conn} do
    conn = get(conn, ~p"/videos")
    response = html_response(conn, 200)

    assert response =~ "Todos os Vídeos"
    assert response =~ "Elixir Conf Keynote"
    assert response =~ "Phoenix 1.8 Features"
    assert response =~ ~p"/videos/1"
  end

  test "GET /videos/:id shows a specific video", %{conn: conn} do
    conn = get(conn, ~p"/videos/1")
    response = html_response(conn, 200)

    assert response =~ "Vídeo 1"
    assert response =~ "Elixir Conf Keynote"
    assert response =~ "https://www.youtube.com/watch?v=9Q6sLbz37gk"
  end

  test "GET /videos/:id returns 404 when video does not exist", %{conn: conn} do
    conn = get(conn, ~p"/videos/999")
    assert html_response(conn, 404) =~ "Page not found"
  end
end
