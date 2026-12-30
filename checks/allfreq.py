"""Integer enclosures for the constants and tests on unions of complete rows."""
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial
from pathlib import Path
import json

if not __debug__:
    raise SystemExit("Use assertions")
T = 10**12


def root(a,j):
    """Floor of the nonnegative j-th root. Check the returned bracket."""
    assert a>=0 and j>=1
    if not a:
        return 0
    x=1<<((a.bit_length()+j-1)//j)
    while True:
        y=((j-1)*x+a//x**(j-1))//j
        if y>=x:
            break
        x=y
    assert x**j<=a<(x+1)**j
    return x


def heights(i,n,j):
    """Lower bound for T h_j(i/(2n)), with absolute error at most two."""
    def value(a):
        u=a*T//(2*n)
        return u-root(a**(j+1)*T**j//(2*n)**(j+1),j)-1
    return max(0,min(value(i),value(2*n-i)))


def interval(a,b):
    scale=10**14
    u=a*scale
    v=b*scale
    return [u.numerator//u.denominator,-((-v.numerator)//v.denominator)]


def constants(n=400):
    low=high=F(0)
    out={}
    for r in range(3,10):
        j=r-2
        h=[heights(i,n,j) for i in range(n+1)]
        def scaled(x):
            return root(3*max(0,x)*T*T//r,3)
        # h is symmetric and increasing on [0,1/2].
        # Integrate the positive part over the folded square.
        lo=hi=0
        for a in range(n):
            for b in range(a+1):
                lo+=scaled(h[a]-h[b+1]-2)
                hi+=scaled(h[a+1]+2-h[b])+1
        den=factorial(j)*T*n*n
        dl,dh=F(lo,den),F(hi,den)
        w=root(2*T**(3*r),3*r)
        # 2*(1-a_r**nu_r) = 2-2**(1/(3*r)).
        low=(2-F(w+1,T))*(low+dl)*3/(3*r-1)
        high=(2-F(w,T))*(high+dh)*3/(3*r-1)
        assert 0<low<=high
        out[str(r)]=dict(d=interval(dl,dh),coefficient=interval(low,high))
    return out


def edges(Y):
    lines={}
    for word in Y:
        for i in word:
            key=word-{i}
            lines[key]=lines.get(key,0)+1
    return sum(comb(c,2) for c in lines.values())


def models():
    tests=0
    for j in (2,3,4):
        for k in range(j+3,j+11):
            inner=range(k)
            for q in range(1,min(6,k-1)+1):
                # Full rows with a single common inner letter and q colors.
                P={frozenset((0,i,*s)) for i in range(k,k+q)
                   for s in combinations(range(1,k),j)}
                W={frozenset((0,i,h,*s)) for i,h in combinations(range(k,k+q),2)
                   for s in combinations(range(1,k),j-1)}
                r=j+2
                c=k-r+1
                assert len(W)==comb(q,2)*comb(k-1,j-1)
                assert 2*edges(P)==len(P)*(j*c+q-1)
                assert 2*edges(W)==len(W)*((j-1)*(c+1)+2*(q-2))
                assert edges(P|W)==edges(P)+edges(W)+2*(c+1)*len(W)
                # Full rows with one exterior letter and q inner core choices.
                H={frozenset((*s,k)) for s in combinations(inner,j+1)
                   if min(s)<q}
                total=sum(comb(k-i-1,j)*(j*(k-j-1)+(j+2)*i)
                          for i in range(q))
                assert 2*edges(H)==total
                tests+=1
    return tests


if __name__=="__main__":
    report=dict(models=models(),scale=10**14,grid=400,constants=constants())
    out=Path(__file__).resolve().parents[1]/"evidence"/"allfreq.json"
    if out.exists():
        assert json.loads(out.read_bytes())==report
    else:
        out.write_text(json.dumps(report,indent=2)+"\n",encoding="ascii")
    print(report)
