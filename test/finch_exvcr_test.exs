defmodule FinchExvcrTest do
  use ExUnit.Case
  use ExVCR.Mock, adapter: ExVCR.Adapter.Finch

  setup_all do
    Finch.start_link(name: FinchExvcr)
    :ok
  end

  setup do
    ExVCR.Config.cassette_library_dir("fixture/vcr_cassettes")
    :ok
  end

  test "echo" do
    use_cassette "example" do
      assert {:ok, res} = Req.get("https://echo.free.beeceptor.com")
      assert res.status == 200
    end
  end
end
