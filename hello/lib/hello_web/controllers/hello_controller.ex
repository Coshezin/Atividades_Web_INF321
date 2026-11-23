# hello/lib/hello_web/controllers/hello_controller.ex
defmodule HelloWeb.HelloController do
  use HelloWeb, :controller

  def index(conn, _params) do
    redirect(conn, to: "/saudacao/pt/lucas")
  end

  def saudacao(conn, %{"lang" => "pt", "name" => name}) do
    render(conn, :saudacao, greeting: "Olá", name: name)
  end

  def saudacao(conn, %{"lang" => "en", "name" => name}) do
    render(conn, :saudacao, greeting: "Hello", name: name)
  end

  def saudacao(conn, %{"name" => name}) do
    render(conn, :saudacao, greeting: "Idioma não suportado", name: name)
  end
end