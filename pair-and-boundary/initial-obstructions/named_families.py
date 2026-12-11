"""Finite union-closed families used in the example census."""
import itertools
import math
import random

def closure(gens, empty=False):
    F = set(gens) | ({0} if empty else set())
    ch = True
    while ch:
        ch = False
        for a, b in itertools.combinations(list(F), 2):
            if a | b not in F:
                F.add(a | b)
                ch = True
    return frozenset(F)

def bits(s, letters):
    return sum((1 << letters.index(c) for c in s))

def pentagon():
    edges = [1 << i | 1 << (i + 1) % 5 for i in range(5)]
    return (closure(edges), 5)

def eight27():
    L = 'abcdefgh'
    S = 'b,fh,ach,bfh,efh,bdeg,abch,acdh,acfh,befh,abdeg,bdefg,abcdh,abcfh,acdfh,acefh,abcdeg,abdefg,abcdfh,abcefh,acdefh,bdefgh,abcdefg,abcdefh,abcdegh,abdefgh,abcdefgh'.split(',')
    return (frozenset((bits(s, L) for s in S)), 8)

def z11_343():
    base = [1, 3, 4, 5, 7, 9]
    QR = {x * x % 11 for x in range(1, 11)}
    gens = {sum((1 << (a * x + b) % 11 for x in base)) for a in QR for b in range(11)}
    return (closure(gens, empty=True), 11)
