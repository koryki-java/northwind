-- The keys that no other catalog has, one table for each; db.json next to this script states them.

-- a primary key, a different unique key that may be NULL, and an index beside them
CREATE TABLE check_key_primary (
    nr    SMALLINT NOT NULL PRIMARY KEY,
    code  VARCHAR(10) UNIQUE,
    grp   VARCHAR(10) NOT NULL
);
CREATE INDEX ix_check_key_primary_grp ON check_key_primary (grp);
INSERT INTO check_key_primary VALUES (1, 'A', 'x');
INSERT INTO check_key_primary VALUES (2, NULL, 'x');
INSERT INTO check_key_primary VALUES (3, NULL, 'y');

-- no primary key; only the unique key of two columns tells the rows apart, the smaller one may be NULL
CREATE TABLE check_key_unique (
    country  VARCHAR(2) NOT NULL,
    branch   SMALLINT NOT NULL,
    code     VARCHAR(10) UNIQUE,
    UNIQUE (country, branch)
);
INSERT INTO check_key_unique VALUES ('DE', 1, 'A');
INSERT INTO check_key_unique VALUES ('DE', 2, NULL);
INSERT INTO check_key_unique VALUES ('FR', 1, NULL);

-- no key: two rows are the same
CREATE TABLE check_key_none (
    name  VARCHAR(10) NOT NULL
);
INSERT INTO check_key_none VALUES ('a');
INSERT INTO check_key_none VALUES ('a');
INSERT INTO check_key_none VALUES ('b');
