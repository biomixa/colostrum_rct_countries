# frozen_string_literal: true

require "json"
require_relative "colostrum_rct_countries/version"

# 89 randomized controlled trials of bovine colostrum in humans, taken from
# PubMed, each tagged with the country of the first author's affiliation.
# Bibliographic facts only (PMID, year, journal, title, country).
module ColostrumRctCountries
  SEARCH = '"bovine colostrum"[tiab] AND randomized controlled trial[pt] AND humans[mh]'
  RETRIEVED = "2026-12-09"
  DATA_FILE = File.join(__dir__, "colostrum_rct_countries", "trials.json")

  Trial = Struct.new(:pmid, :year, :journal, :country, :title, keyword_init: true) do
    def pubmed_url
      "https://pubmed.ncbi.nlm.nih.gov/#{pmid}/"
    end
  end

  module_function

  # Every trial as a Trial struct, oldest first.
  def all
    @all ||= JSON.parse(File.read(DATA_FILE)).map do |h|
      Trial.new(pmid: h["pmid"], year: h["year"], journal: h["journal"],
                country: h["country"], title: h["title"]).freeze
    end.freeze
  end

  # Trials whose first-author country matches the name (case-insensitive).
  def by_country(name)
    n = name.to_s.downcase
    all.select { |t| t.country.downcase == n }
  end

  # [[country, count], ...] sorted by count, then name.
  def countries
    all.group_by(&:country).map { |c, ts| [c, ts.size] }
       .sort_by { |c, n| [-n, c] }
  end

  # Trials published between two years, inclusive.
  def between(from, to)
    all.select { |t| t.year && t.year >= from && t.year <= to }
  end

  # { 1980 => n, 1990 => n, ... } for one country, or for all trials.
  def by_decade(country = nil)
    list = country ? by_country(country) : all
    list.select(&:year).group_by { |t| t.year / 10 * 10 }
        .transform_values(&:size).sort.to_h
  end

  # Look up a single trial by PMID.
  def find(pmid)
    all.find { |t| t.pmid == pmid.to_s }
  end
end
