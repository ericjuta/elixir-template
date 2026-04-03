defmodule BrierTest do
  use ExUnit.Case
  doctest Brier

  test "greets the world" do
    assert Brier.hello() == :world
  end
end
