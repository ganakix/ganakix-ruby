# frozen_string_literal: true

Gem::Specification.new do |s|
  s.name = "ganakix"
  s.version = "0.1.0"
  s.summary = "A thin client for the Ganakix astrology API: one method per route."
  s.license = "MIT"
  s.authors = ["Ganakix"]
  # MIT, Copyright (c) 2026 Ganakix: see LICENSE.
  s.homepage = "https://ganakix.com"
  s.files = Dir["lib/**/*.rb"] + ["README.md", "LICENSE", "CHANGELOG.md"]
  s.required_ruby_version = ">= 3.1"
  s.metadata = {
    "allowed_push_host" => "https://rubygems.org",
    "homepage_uri" => "https://ganakix.com",
    "source_code_uri" => "https://github.com/ganakix/ganakix-ruby",
    "changelog_uri" => "https://github.com/ganakix/ganakix-ruby/blob/main/CHANGELOG.md"
  }
end
