# frozen_string_literal: true

require "minitest/autorun"
require_relative "../lib/colostrum_rct_countries"

class TestColostrumRctCountries < Minitest::Test
  def test_count
    assert_equal 89, ColostrumRctCountries.all.size
  end

  def test_countries_sum
    assert_equal 89, ColostrumRctCountries.countries.sum { |_, n| n }
    assert_equal "Australia", ColostrumRctCountries.countries.first.first
  end

  def test_case_insensitive
    assert_equal ColostrumRctCountries.by_country("USA").size, ColostrumRctCountries.by_country("usa").size
  end

  def test_url
    t = ColostrumRctCountries.find("2570959")
    assert_equal "https://pubmed.ncbi.nlm.nih.gov/2570959/", t.pubmed_url
  end
end
