# colostrum_rct_countries

Where were the human trials of bovine colostrum done? This gem answers that from PubMed, offline.

It ships 89 randomized controlled trials of bovine colostrum in people, found with the PubMed search
`"bovine colostrum"[tiab] AND randomized controlled trial[pt] AND humans[mh]` (run on December 9, 2026).
Each record holds the PMID, year, journal, title and the country of the first author's affiliation.
No network calls, no dependencies.

## Install

```
gem install colostrum_rct_countries
```

## Use

```ruby
require "colostrum_rct_countries"

ColostrumRctCountries.countries.first(5)
# => [["Australia", 15], ["Denmark", 11], ["Poland", 9], ["USA", 8], ["United Kingdom", 7]]

ColostrumRctCountries.by_country("Denmark").map(&:year)
ColostrumRctCountries.between(2020, 2026).size   # => trials published since 2020
ColostrumRctCountries.by_decade                  # => {1980=>1, 1990=>9, 2000=>24, 2010=>26, 2020=>29}
ColostrumRctCountries.find("2570959").pubmed_url # => "https://pubmed.ncbi.nlm.nih.gov/2570959/"
```

From the shell:

```
colostrum-rct-countries            # table of countries
colostrum-rct-countries Poland     # every Polish trial with its PubMed link
```

## What the numbers show

- Australia (15) and Denmark (11) lead. Most Australian trials are the cycling and running studies of
  2002–2007; most Danish trials since 2018 are preterm-infant feeding studies.
- Poland (9) comes next, mostly with athletes, plus two 2023 trials that counted upper
  respiratory symptoms.
- The pace is steady: 24 trials in the 2000s, 26 in the 2010s and 29 so far in the 2020s.

## Limits

- "Country" is the first author's affiliation, not where every participant was enrolled.
- The search finds trials that say "bovine colostrum" in the title or abstract. Trials that only name a
  product or a fraction (for example lactoferrin alone) are not included.
- This is a bibliography, not a review: it does not say whether any trial found an effect.

## About

Made by [BIOMIXA](https://biomixa.com/), a small bovine colostrum brand in Irvine, California. For a plain
explanation of what is in colostrum and how it differs from milk, see
[what is bovine colostrum](https://biomixa.com/blogs/news/what-is-bovine-colostrum).

Nothing here is medical advice. Statements about colostrum have not been evaluated by the Food and Drug
Administration; it is not intended to diagnose, treat, cure, or prevent any disease. Talk to your doctor,
especially if you are pregnant, nursing, or allergic to dairy.

MIT License.
