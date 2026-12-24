# Independent verification from explicit block lists; does not use slot events or orbit counts.
import sys
rows=[list(map(int,line.split())) for line in open(sys.argv[1])]
assert len(rows)==69
assert all(len(r)==5 and len(set(r))==5 and all(0<=x<24 for x in r) for r in rows)
for i,r in enumerate(rows):
    assert sum(x in rows[(i+1)%69] for x in r)==4
for x in range(24):
    for y in range(x+1,24):
        in_both=[x in row and y in row for row in rows]
        # Each pair has exactly one contiguous run on the circle, hence one introduction.
        assert sum(in_both[i] and not in_both[i-1] for i in range(69))==1,(x,y)
print('INDEPENDENT PASS: 69 single changes, all 276 pair runs unique.')
