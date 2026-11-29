defmodule RumblWeb.UserControllerTest do
  use RumblWeb.ConnCase, async: true

  test "GET /users lists all users", %{conn: conn} do
    conn = get(conn, ~p"/users")
    response = html_response(conn, 200)

    assert response =~ "Listing Users"
    assert response =~ "José"
    assert response =~ "Bruce"
    assert response =~ "Chris"
  end

  test "GET /users/:id shows a specific user", %{conn: conn} do
    conn = get(conn, ~p"/users/1")
    response = html_response(conn, 200)

    assert response =~ "Showing User"
    assert response =~ "José"
    assert response =~ "josevalim"
  end

  test "GET /users/:id returns 404 when user does not exist", %{conn: conn} do
    conn = get(conn, ~p"/users/999")
    assert html_response(conn, 404) =~ "Page not found"
  end
end
