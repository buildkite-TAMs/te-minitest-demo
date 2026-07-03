require "minitest/autorun"
require "buildkite/test_collector"

# Stream every minitest run to Buildkite Test Engine.
# Requires BUILDKITE_ANALYTICS_TOKEN in the environment (see README.md).
Buildkite::TestCollector.configure(hook: :minitest)

require_relative "../lib/calculator"
