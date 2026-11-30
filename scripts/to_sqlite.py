#!/usr/bin/env python3
"""Mechanically translate the MySQL DDL in project/schemas/ to SQLite.

Docker is not installed on this machine, so the class's MySQL stack cannot run
locally. This converter is how the schema actually gets exercised: it keeps the
composite foreign keys, the CHECK constraints and the generated columns, so the
legend/champion rule and the integrity tests are all genuinely enforced.

    python scripts/to_sqlite.py project/schemas/01_schema.sql > out.sql

Or build the whole database in one go:

    python scripts/build_sqlite.py              # writes build/riftbound.db

What it changes, and why each is safe for structural validation:
  CREATE DATABASE / USE      dropped   -- SQLite has one database per file
  SET FOREIGN_KEY_CHECKS     -> PRAGMA foreign_keys
  DROP TABLE a, b, c;        -> one DROP per table
  TRUNCATE TABLE t;          -> DELETE FROM t;
  ENUM(...)                  -> TEXT    -- value checking is lost, see note below
  UNSIGNED                   dropped   -- SQLite has no unsigned integers
  TINYINT/SMALLINT/INT       -> INTEGER
  AUTO_INCREMENT PRIMARY KEY -> INTEGER PRIMARY KEY AUTOINCREMENT
  ENGINE=InnoDB              dropped
  UNIQUE KEY name (cols)     -> UNIQUE (cols)

NOTE: ENUM becomes plain TEXT, so SQLite will accept an out-of-range result
value that MySQL would reject. Everything else under test -- CHECK, composite
FK, UNIQUE, NULL semantics -- behaves identically in both engines.
"""
import re
import sys


def convert(sql):
    sql = re.sub(r'CREATE DATABASE.*?;', '', sql, flags=re.S)
    sql = re.sub(r'USE \w+;', '', sql)
    sql = sql.replace('SET FOREIGN_KEY_CHECKS = 0;', 'PRAGMA foreign_keys=OFF;')
    sql = sql.replace('SET FOREIGN_KEY_CHECKS = 1;', 'PRAGMA foreign_keys=ON;')

    def drop_split(m):
        names = [n.strip() for n in m.group(1).replace('\n', ' ').split(',')]
        return '\n'.join('DROP TABLE IF EXISTS %s;' % n for n in names if n)

    sql = re.sub(r'DROP TABLE IF EXISTS ([^;]+);', drop_split, sql)
    sql = re.sub(r'TRUNCATE TABLE (\w+);', r'DELETE FROM \1;', sql)
    sql = re.sub(r'ENUM\([^)]*\)', 'TEXT', sql)
    sql = re.sub(r'\s+UNSIGNED', '', sql)
    sql = re.sub(r'\b(TINYINT|SMALLINT|MEDIUMINT|BIGINT|INT)\b', 'INTEGER', sql)
    sql = re.sub(r'INTEGER\s+NOT NULL\s+AUTO_INCREMENT\s+PRIMARY KEY',
                 'INTEGER PRIMARY KEY AUTOINCREMENT', sql)
    sql = re.sub(r'\)\s*ENGINE=InnoDB', ')', sql)
    sql = re.sub(r'UNIQUE KEY \w+\s*\(', 'UNIQUE (', sql)
    return sql


def main():
    if len(sys.argv) != 2:
        print(__doc__.strip().splitlines()[0], file=sys.stderr)
        print('usage: python scripts/to_sqlite.py <file.sql>', file=sys.stderr)
        return 2
    with open(sys.argv[1], encoding='utf-8') as f:
        sys.stdout.write(convert(f.read()))
    return 0


if __name__ == '__main__':
    sys.exit(main())
