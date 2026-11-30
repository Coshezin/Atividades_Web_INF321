defmodule RumblWeb.VideoControllerTest do
  use RumblWeb.ConnCase, async: true

  test "GET /videos lists all videos", %{conn: conn} do
    conn = get(conn, ~p"/videos")
    response = html_response(conn, 200)

    assert response =~ "Todos os Vídeos"
    assert response =~ "Celeste OST"
    assert response =~ "Minecraft OST"
    assert response =~ "Hollow Knight OST"
    assert response =~ ~p"/videos/1"
  end

  test "GET /videos/:id shows a specific video", %{conn: conn} do
    conn = get(conn, ~p"/videos/1")
    response = html_response(conn, 200)

    assert response =~ "Vídeo 1"
    assert response =~ "Celeste OST"
    assert response =~ "https://youtu.be/iKnwVvXkWq0?list=RDiKnwVvXkWq0"
  end

  test "GET /videos/:id returns 404 when video does not exist", %{conn: conn} do
    conn = get(conn, ~p"/videos/999")
    assert html_response(conn, 404) =~ "Page not found"
  end
end
