# Deliberately flaky — passes roughly 70% of the time.
#
# Excluded from the default run so CI stays green and the loop is deterministic.
# Opt in with RUN_FLAKY_LAB=true to watch Test Engine's flaky-test detection
# light up after several builds. See the "Stretch lab" in README.md.
return unless ENV["RUN_FLAKY_LAB"] == "true"

require_relative "test_helper"

class FlakyTest < Minitest::Test
  def test_sometimes_passes_sometimes_fails
    assert rand(10) < 7, "unlucky roll — this test is intentionally flaky"
  end
end
