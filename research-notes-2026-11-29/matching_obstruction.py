"""Verify an obstruction to an inclusion matching on five points."""

FAMILY = (0, 3, 5, 7, 10, 11, 15, 20, 21, 23, 24, 26, 27, 28, 29, 30, 31)
UPPER_SET_GENERATORS = (24, 20, 10, 5, 3)


def verify():
    family = set(FAMILY)
    assert len(family) == len(FAMILY) == 17
    assert all((left | right) in family for left in family for right in family)

    for point, generator in enumerate(UPPER_SET_GENERATORS):
        bit = 1 << point
        assert sum(bool(row & bit) for row in family) == 10
        assert generator in family
        upper_set = {row for row in family if (row & generator) == generator}
        sources = {row for row in upper_set if not (row & bit)}
        targets = {row for row in upper_set if row & bit}
        possible_targets = {row for row in family if row & bit and
                            any((row & source) == source for source in sources)}
        assert possible_targets == targets
        assert (len(sources), len(targets)) == (4, 3)
        print(f"Point {point + 1}: 10 of 17 members, 4 sources and 3 targets")


if __name__ == "__main__":
    verify()
