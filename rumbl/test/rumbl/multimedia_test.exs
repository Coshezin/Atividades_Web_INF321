defmodule Rumbl.MultimediaTest do
  use ExUnit.Case, async: true

  alias Rumbl.Multimedia
  alias Rumbl.Multimedia.Video

  test "list_videos/0 returns static videos" do
    videos = Multimedia.list_videos()
    assert length(videos) >= 2
    assert Enum.all?(videos, &match?(%Video{}, &1))
  end

  test "get_video/1 finds a video by id" do
    assert %Video{id: "1", title: "Celeste OST"} = Multimedia.get_video("1")
    assert %Video{id: "2", title: "Minecraft OST"} = Multimedia.get_video("2")
    assert %Video{id: "3", title: "Hollow Knight OST"} = Multimedia.get_video("3")
    assert Multimedia.get_video("999") == nil
  end

  test "get_video_by/1 finds a video matching criteria" do
    assert %Video{id: "1"} = Multimedia.get_video_by(%{title: "Celeste OST"})
    assert Multimedia.get_video_by(%{title: "Inexistente"}) == nil
  end
end
