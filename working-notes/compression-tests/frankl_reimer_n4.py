from itertools import permutations

def is_union_closed(masks):
    s = set(masks)
    lst = list(s)
    for i in range(len(lst)):
        a = lst[i]
        for j in range(i, len(lst)):
            if (a | lst[j]) not in s:
                return False
    return True

def up_compress_non_interference(masks, perm):
    cur = {a: a for a in masks}
    for i in perm:
        bit = 1 << i
        cur_set = set(cur.values())
        nxt = {}
        for orig, s in cur.items():
            if (s & bit) == 0 and ((s | bit) not in cur_set):
                nxt[orig] = s | bit
            else:
                nxt[orig] = s
        cur = nxt
    items = list(cur.items())
    for idx1 in range(len(items)):
        A, FA = items[idx1]
        if (A & FA) != A:
            return False
        for idx2 in range(idx1 + 1, len(items)):
            B, FB = items[idx2]
            if ((A | B) & (FA & FB)) == (A | B):
                return False
    return True

def main():
    # n = 3 exhaustive
    uc3 = ap3 = ap3_low = 0
    for bits in range(1, 256):
        masks = [s for s in range(8) if bits & (1 << s)]
        if is_union_closed(masks):
            uc3 += 1
        ap = all(up_compress_non_interference(masks, perm) for perm in permutations(range(3)))
        if ap:
            ap3 += 1
            m = len(masks)
            if m >= 2 and max((bits & 0xAA).bit_count(), (bits & 0xCC).bit_count(), (bits & 0xF0).bit_count()) * 2 < m:
                ap3_low += 1
    print(f"n=3 exhaustive: UC={uc3}, All-Perm Reimer={ap3} (non-UC={ap3-uc3}), All-Perm with pmax<1/2={ap3_low}")

    # n = 4 exhaustive for pmax < 1/2
    cnt_low4 = pass_one4 = pass_all4 = 0
    for bits in range(1, 1 << 16):
        m = bits.bit_count()
        if m < 2:
            continue
        if max((bits & 0xAAAA).bit_count(), (bits & 0xCCCC).bit_count(),
               (bits & 0xF0F0).bit_count(), (bits & 0xFF00).bit_count()) * 2 >= m:
            continue
        cnt_low4 += 1
        masks = [s for s in range(16) if bits & (1 << s)]
        if not up_compress_non_interference(masks, (0, 1, 2, 3)):
            continue
        pass_one4 += 1
        if all(up_compress_non_interference(masks, perm) for perm in permutations(range(4))):
            pass_all4 += 1
    print(f"n=4 exhaustive (all 65535 families): pmax<1/2 count={cnt_low4}, pass (0,1,2,3)={pass_one4}, pass all 24 perms={pass_all4}")

if __name__ == "__main__":
    main()
