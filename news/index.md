# Changelog

## npis 0.0.2.9016 (2027-01-01)

- new method for generating random valid NPIs in
  [`generate()`](https://andrewallenbruce.github.io/npis/reference/generate.md)

## npis 0.0.2.9015 (2026-12-29)

- check digit pattern

## npis 0.0.2.9014 (2026-12-26)

- speed-up to
  [`npi()`](https://andrewallenbruce.github.io/npis/reference/npi.md)’s
  Luhn check ([\#2](https://github.com/andrewallenbruce/npis/issues/2))

## npis 0.0.2.9013 (2026-12-24)

- added `rray` dependency

## npis 0.0.2.9012 (2026-12-11)

- bumped `vctrs` version

## npis 0.0.2.9011 (2026-11-25)

- removed scientific formatting
- remove rdz as dependency

## npis 0.0.2.9010 (2026-11-04)

- Same as previous version.

## npis 0.0.2.9009 (2026-10-30)

- switched to `rdz` package, much smaller storage footprint

## npis 0.0.2.9008 (2026-10-30)

- parquet experiment
- summary method

## npis 0.0.2.9007 (2026-10-29)

- replaced digit count methods with `ivs` range method
- removed `as_npi` helpers

## npis 0.0.2.9006 (2026-10-29)

- added `vec.arith.npi.npi`,
  [`stats::quantile`](https://rdrr.io/r/stats/quantile.html) methods

## npis 0.0.2.9005 (2026-10-28)

- added methods for `vec_arith`, `vec_math` and `median`

## npis 0.0.2.9004 (2026-10-28)

- added `default` and `npi` methods for `as_npi()`

## npis 0.0.2.9003 (2026-10-28)

- added `sort` and `na.rm` to
  [`npi()`](https://andrewallenbruce.github.io/npis/reference/npi.md)
  and `as_npi()` methods

## npis 0.0.2.9002 (2026-10-28)

- temporary fix for incorrect calculation of number of digits in an
  integer
- tests for `as_npi()`

## npis 0.0.2.9001 (2026-10-27)

- `as_npi` method for character vector

## npis 0.0.2.9000 (2026-10-26)

- Same as previous version.

## npis 0.0.2 (2026-10-26)

- removed pins + dependencies
- added example npis as internal dataset
- ndigit/luhn checks working correctly
- basic coercion & casting implemented

## npis 0.0.1 (2026-10-25)

- Reorganize package

## npis 0.0.0.9020 (2026-10-24)

- `check_luhn()` initial implementation
- refactored
  [`generate()`](https://andrewallenbruce.github.io/npis/reference/generate.md)
  to allow for insertion of invalid lengths
- faster
  [`generate()`](https://andrewallenbruce.github.io/npis/reference/generate.md)

## npis 0.0.0.9001 (2026-03-28)

- initial commit
