from itertools import combinations
from collections import Counter
import sys
p=sys.argv[1]
rows=[tuple(map(int,l.split())) for l in open(p)]
score,steps=rows.pop(0)
assert len(rows)==23
assert all(0<=s<5 and 0<=x<24 for s,x in rows)
last={s:x for s,x in rows}
assert len(last)==5
state=[(last[s]-8)%24 for s in range(5)]
initial=state[:]
blocks=[]
for j in range(3):
    for s,x in rows:
        state[s]=(x+8*j)%24
        assert len(set(state))==5
        blocks.append(set(state))
assert state==initial
covered=Counter()
for i,b in enumerate(blocks):
    a=blocks[i-1]
    assert len(a&b)==4,(i,a,b)
    x,=b-a
    for y in a&b:covered[tuple(sorted((x,y)))]+=1
missing=set(combinations(range(24),2))-covered.keys()
print('blocks:',len(blocks),'pairs covered:',len(covered),'missing:',sorted(missing),'duplicates:',{p:c for p,c in covered.items() if c>1})
assert len(missing)==score*3
if not missing:
    assert len(covered)==276 and set(covered.values())=={1}
    print('VERIFIED SOLUTION')
    with open('blocks69.txt','w') as f:
        for b in blocks:f.write(' '.join(map(str,sorted(b)))+'\n')
