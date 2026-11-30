defmodule Rumbl.Multimedia do
  @moduledoc """
  The Multimedia context.
  """

  alias Rumbl.Multimedia.Video

  def list_videos do
    [
      %Video{
        id: "1",
        title: "Celeste OST",
        url: "https://youtu.be/iKnwVvXkWq0?list=RDiKnwVvXkWq0"
      },
      %Video{
        id: "2",
        title: "Minecraft OST",
        url: "https://youtu.be/EZsjkfWQ2Vs?list=PLQ_cFX9ZVxtNVlC2dqq0YtLyM_Kdc4zCQ"
      },
      %Video{
        id: "3",
        title: "Hollow Knight OST",
        url: "https://youtu.be/MJDn70jh1V0?list=RDMJDn70jh1V0"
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
