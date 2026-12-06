# splittable 0.0.11 (Dec 06, 2026)

* **Ruby & Dependencies Update**
  * Updated Ruby version to `4.0.10` across `.ruby-version`, CI workflow, and RuboCop config, with `required_ruby_version >= 4.0` in `splittable.gemspec` and `README.md`
  * Relaxed `bigdecimal` dependency in `splittable.gemspec` (`>= 3.0, < 5.0`) to support BigDecimal 4.x
  * Updated project gems in `Gemfile.lock` (including `bigdecimal` 4.1.3, `rubocop` 1.93.0, `rspec` 3.13.2, `rake` 13.4.2, and `simplecov` 1.3.2) and organized dev/test gems in `Gemfile`

* **Input Validation & Bug Fixes**
  * Extracted shared `Splittable::InputValidator` to coerce numeric inputs (`String`, `Integer`, `Float`, `BigDecimal`) and reject `nil`, non-numeric, or non-finite values with `ArgumentError`
  * Fixed `Splittable::Normalize` to coerce installments via `BigDecimal` before rounding (supporting `String` installments and avoiding binary float rounding issues)
  * Added validation for `quantity` (must be a positive `Integer`) and `precision` (must be a non-negative `Integer`)

* **CI/CD & Tooling Improvements**
  * Updated GitHub Actions (`actions/checkout@v7`), enabled `bundler-cache: true`, and simplified `ruby.yml` to run on Ruby `4.0.10` (`.ruby-version`)
  * Migrated `publish_release.yml` to RubyGems Trusted Publishing (`rubygems/release-gem@v1` with OIDC) and automated release tagging
  * Added `.github/dependabot.yml` for weekly `bundler` and `github-actions` updates
  * Started `SimpleCov` before requiring `splittable` in `spec/spec_helper.rb` with `minimum_coverage 100` (54 examples, 0 failures, 100% line coverage)

  *Marcelo Toledo*

## splittable 0.0.10 (Sep 25, 2026)

* **Bump Versions**
  * Fixed a vulnerability in libs

* **Bug Fixes**
  * Fixed incorrect examples in README.md with mathematically accurate values
  * Corrected division examples to show proper cent adjustment behavior
  * Fixed normalize examples to demonstrate actual gem behavior

* **Error Handling Improvements**
  * Added proper validation for empty installments array in normalize method
  * Added validation for nil installments parameter
  * Improved error messages with clear ArgumentError exceptions
  * Enhanced error handling documentation with accurate examples

* **Test Coverage**
  * Added comprehensive tests for error handling scenarios
  * Added tests for empty and nil installments arrays
  * Maintained 100% test coverage (38 examples, 0 failures)
  * Improved test readability with better formatting

* **Code Quality**
  * Enhanced input validation in Splittable::Normalize class
  * Improved error messages for better developer experience
  * All existing functionality preserved and thoroughly tested

  *Marcelo Toledo*

## splittable 0.0.8 (Oct 14, 2025)

* **Documentation Improvements**
  * Complete README.md rewrite with better examples and real-world use cases
  * Added comprehensive problem explanation with before/after examples
  * Included e-commerce, invoice distribution, and subscription billing examples
  * Added error handling documentation and development setup instructions
  * Improved project structure documentation

* **Gemspec Enhancements**
  * Updated summary and description for better clarity and professionalism
  * Added explicit BigDecimal dependency declaration
  * Enhanced metadata with bug tracker URI
  * Fixed RubyGems metadata warnings

* **CI/CD Improvements**
  * Fixed publish workflow to use correct Ruby version (3.4.6)
  * Added proper dependency installation steps in release workflow
  * Resolved Ruby version compatibility issues

* **Code Quality**
  * Maintained 100% test coverage
  * All existing functionality preserved and tested

  *Marcelo Toledo*

## splittable 0.0.7 (Oct 14, 2025)

* Update repository
* Update Ruby and Gems versions

  *Marcelo Toledo*

## splittable 0.0.5 (Feb 02, 2021)

* Add precision parameter to division and normilize methods

  *Ítalo Matos*

## splittable 0.0.4 (Jan 29, 2021)

* Fix publish_release job

  *Marcelo Toledo*

## splittable 0.0.3 (Jan 29, 2021)

* Separate Division code
* Separate Normalize code
* Update actions to use ruby versions 2.5, 2.6 and 3.0
* Add a badge to README.md
* Updated some gems versions

  *Eduardo Fiorezi, Marcelo Toledo*

## splittable 0.0.2 (Jan 25, 2021)

* Update description for rubygems.org
* Add rubgems badge to README.md

  *Marcelo Toledo*

## splittable 0.0.1 (Jan 14, 2021)

* The first version of the gem was created, where it is possible to divide values
  ​​with many decimal places into equal plots or different plots and the difference
  is attributed to the first plot.

  *Arthur Brandão, Marcelo Toledo*
