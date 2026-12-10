# CHANGELOG

## 0.8.0

* Use a subquery for each keyword in association searches, allowing keywords to match different associated records.
* Avoid duplicate rows by keeping association joins inside the subqueries.

## 0.7.0

* Support json column search.

## 0.6.0

* Support multiple associations and alias table names for `search` method.
* Change join method from `joins` to `left_joins` for `search` method.

## 0.5.0

* Drop support for ruby <= 2.7, rails <= 6.1.

## 0.4.0

* Add `frozen_string_literal: true`.
* Fix internal hash key for building sql.

## 0.3.4

* Just rebuild gem file to fix file permission.

## 0.3.3

* Fix parsing literals which contains a logical operator. (#7 by scambra)

## 0.3.2

* Force text search for activerecord's serialized column.

## 0.3.1

* Fix to support array of columns.

## 0.3.0

* Support searching with associations.
* Change module name.

## 0.2.0

* Support operators: "NOT", "&", "|".

## 0.1.0

* First release.
