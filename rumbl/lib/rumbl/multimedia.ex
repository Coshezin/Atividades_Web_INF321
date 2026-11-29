defmodule Rumbl.Multimedia do
  @moduledoc """
  The Multimedia context.
  """

  alias Rumbl.Multimedia.Video

  def list_videos do
    [
      %Video{
        id: "1",
        title: "Elixir Conf Keynote",
        url: "https://www.youtube.com/watch?v=9Q6sLbz37gk"
      },
      %Video{
        id: "2",
        title: "Phoenix 1.8 Features",
        url: "https://www.youtube.com/watch?v=Z8l_222h6E8"
      },
      %Video{
        id: "3",
        title: "Programação Funcional com Elixir",
        url: "https://www.youtube.com/watch?v=lxYFOM3UJzo"
      }
    ]
  end

  def get_video(id) do
    Enum.find(list_videos(), fn video -> video.id == id end)
  end

  def get_video_by(params) do
    Enum.find(list_videos(), fn video ->
      Enum.all?(params, fn {key, val} -> Map.get(video, key) == val end)
    end)
  end
end
