# frozen_string_literal: true

Gem::Specification.new do |s|
  s.name = "ganakix"
  s.version = "0.1.0"
  s.summary = "A thin client for the Ganakix astrology API: one method per route."
  s.license = "MIT"
  s.authors = ["Ganakix"]
  # MIT, Copyright (c) 2026 Ganakix: see LICENSE.
  s.files = Dir["lib/**/*.rb"] + ["README.md", "LICENSE"]
  s.required_ruby_version = ">= 3.1"
  # Draft: nothing is pushed to RubyGems until the owner approves.
  s.metadata = { "allowed_push_host" => "https://example.invalid" }
end
