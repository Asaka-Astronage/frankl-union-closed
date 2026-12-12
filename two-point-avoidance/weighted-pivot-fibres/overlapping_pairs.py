def fiber_stats(k: int, sets: list[int]):
    s = set(sets)
    while True:
        new_s = set(s)
        for a in s:
            for b in s:
                new_s.add(a | b)
        if len(new_s) == len(s):
            break
        s = new_s
    r = len(s)
    I = sum(x.bit_count() for x in s)
    return r, I, I - 2 * r, I / (k * r)

def main():
    print("=== k = 6 Subcube + Top Fibers 2^A U {[6]} ===")
    top6 = (1 << 6) - 1
    for a in range(7):
        gens = [0, top6] + [1 << i for i in range(a)]
        r, I, slack, avg = fiber_stats(6, gens)
        print(f"  |A|={a}: r={r:2d}, I={I:3d}, I-2r={slack:+3d}, avg=I/(6r)={avg:.6f}")

    print("\n=== Cross-join comparison across k = 4, 5, 6 ===")
    r4_t, I4_t, _, _ = fiber_stats(4, [0, 1, 2, 15])
    r4_ov, I4_ov, _, _ = fiber_stats(4, [0, 1, 2, 4, 15])
    r4_dj, I4_dj, _, _ = fiber_stats(4, [0, 1, 2, 4, 8, 15])
    print(f"  k=4 (slack 5I-8r): pair={5*I4_t-8*r4_t:+d}, overlap-join={5*I4_ov-8*r4_ov:+d}, disjoint-join={5*I4_dj-8*r4_dj:+d}")

    r5_t, I5_t, _, _ = fiber_stats(5, [0, 1, 2, 31])
    r5_ov, I5_ov, _, _ = fiber_stats(5, [0, 1, 2, 4, 31])
    r5_dj, I5_dj, _, _ = fiber_stats(5, [0, 1, 2, 4, 8, 31])
    print(f"  k=5 (slack 5I-9r): pair={5*I5_t-9*r5_t:+d}, overlap-join={5*I5_ov-9*r5_ov:+d}, disjoint-join={5*I5_dj-9*r5_dj:+d}")

    r6_t, I6_t, _, _ = fiber_stats(6, [0, 1, 2, 63])
    r6_ov, I6_ov, _, _ = fiber_stats(6, [0, 1, 2, 4, 63])
    r6_dj, I6_dj, _, _ = fiber_stats(6, [0, 1, 2, 4, 8, 63])
    print(f"  k=6 (slack I-2r):  pair={I6_t-2*r6_t:+d}, overlap-join={I6_ov-2*r6_ov:+d}, disjoint-join={I6_dj-2*r6_dj:+d}")

    assert 5 * I4_ov - 8 * r4_ov == 8
    assert 5 * I5_ov - 9 * r5_ov == 4
    assert I6_ov - 2 * r6_ov == 0
    assert I6_dj - 2 * r6_dj == 4
    print("\nOverlapping-pair examples checked.")

if __name__ == "__main__":
    main()
