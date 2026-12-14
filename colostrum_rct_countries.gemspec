# frozen_string_literal: true

require_relative "lib/colostrum_rct_countries/version"

Gem::Specification.new do |spec|
  spec.name = "colostrum_rct_countries"
  spec.version = ColostrumRctCountries::VERSION
  spec.authors = ["BIOMIXA"]
  spec.email = ["biomixastore@gmail.com"]

  spec.summary = "89 human randomized trials of bovine colostrum from PubMed, tagged with the first author's country."
  spec.description = "Offline bibliography of the randomized controlled trials of bovine colostrum in people listed " \
                     "in PubMed (search run 2026-12-09): PMID, year, journal, title and first-author country, with " \
                     "helpers to count trials by country and decade and a colostrum-rct-countries command. Pure Ruby, " \
                     "no dependencies. Bibliographic facts only, no health claims."
  spec.homepage = "https://biomixa.com/blogs/news/what-is-bovine-colostrum"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 2.6"

  spec.metadata = {
    "homepage_uri" => spec.homepage,
    "documentation_uri" => "https://github.com/biomixa/colostrum_rct_countries#readme",
    "source_code_uri" => "https://github.com/biomixa/colostrum_rct_countries",
    "changelog_uri" => "https://github.com/biomixa/colostrum_rct_countries/blob/main/CHANGELOG.md",
    "rubygems_mfa_required" => "true"
  }

  spec.files = Dir["lib/**/*.rb", "lib/**/*.json", "exe/*", "README.md", "CHANGELOG.md", "LICENSE.txt"]
  spec.bindir = "exe"
  spec.executables = ["colostrum-rct-countries"]
  spec.require_paths = ["lib"]
end
