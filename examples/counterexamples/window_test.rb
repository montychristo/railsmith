# frozen_string_literal: true

require "minitest/autorun"

# Serial, single-reader examples with an explicit clock. No shared cache.
class WindowTest < Minitest::Test
  class FixedMinute
    def initialize
      @counts = Hash.new(0)
    end

    def admit?(second)
      minute = second.div(60)
      return false if @counts[minute] >= 3

      @counts[minute] += 1
      true
    end
  end

  class RollingMinute
    def initialize
      @accepted = []
    end

    def admit?(second)
      @accepted.reject! { |at| at <= second - 60 }
      return false if @accepted.size >= 3

      @accepted << second
      true
    end
  end

  def decisions(policy, *seconds)
    seconds.map { |second| policy.admit?(second) }
  end

  def test_a_burst_and_a_long_pause_cannot_distinguish_the_policies
    [FixedMinute.new, RollingMinute.new].each do |policy|
      assert_equal [true, true, true, false, true], decisions(policy, 0, 0, 0, 0, 120)
    end
  end

  def test_only_one_slot_reopens_when_only_one_request_expires
    times = [0, 30, 30, 59, 60, 60]
    assert_equal [true, true, true, false, true, true], decisions(FixedMinute.new, *times)
    assert_equal [true, true, true, false, true, false], decisions(RollingMinute.new, *times)
  end

  def test_rejections_do_not_extend_the_rolling_window
    assert_equal [true, true, true, false, false, true, true, false],
      decisions(RollingMinute.new, 0, 0, 1, 58, 59, 60, 60, 60)
  end
end
