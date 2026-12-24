"""Deterministically verify the compact certificate and emit its 23 rows."""
from itertools import combinations
from pathlib import Path
from collections import Counter
root = Path(__file__).resolve().parent
moves = [tuple(map(int, line.split()))
         for line in (root / "solution24.txt").read_text().splitlines()[1:]]
assert len(moves) == 23 and all(0 <= s < 5 and 0 <= x < 24 for s,x in moves)
start = (6,9,7,19,8)
def rep(x, y):
    return min(tuple(sorted(((x+8*j)%24,(y+8*j)%24))) for j in range(3))
state = list(start)
reps = []
blocks = []
rows = []
for j in range(3):
    for i, (s,x) in enumerate(moves, 1):
        x = (x+8*j)%24
        prior = state[:]
        assert x not in prior
        state[s] = x
        assert len(set(state)) == 5
        blocks.append(tuple(sorted(state)))
        if j == 0:
            orbit_row = sorted(rep(x,y) for q,y in enumerate(prior) if q != s)
            reps.extend(orbit_row)
            rows.append((i,s,x,tuple(state),orbit_row))
    assert state == [(x+8*(j+1))%24 for x in start]
expected = {rep(x,y) for x,y in combinations(range(24),2)}
assert len(expected) == 92 and Counter(reps) == Counter(expected)
assert blocks == [tuple(map(int,line.split())) for line in (root/"blocks69.txt").read_text().splitlines()]
events = Counter()
for i,b in enumerate(map(set,blocks)):
    a = set(blocks[i-1])
    assert len(a&b)==4
    x, = b-a
    events.update(tuple(sorted((x,y))) for y in a&b)
assert events == Counter(combinations(range(24),2))
if __name__ == "__main__":
    for i,s,x,state,pairs in rows:
        print(f"{i:2d} {s} {x:2d} {state} {pairs}")
    print("PASS: 92 orbit representatives, 69 blocks, 276 distinct pair introductions.")
