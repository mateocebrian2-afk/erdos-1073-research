"""Verificación entera y autónoma del certificado de cobertura del problema 1073."""
from math import isqrt, factorial
from pathlib import Path
from fractions import Fraction
from csv import DictReader
def primo(t):
    if t<2:return False
    if t%2==0:return t==2
    return all(t%d for d in range(3,isqrt(t)+1,2))
base=4096
meta=2**35
assert __debug__
x=base
with open(Path(__file__).with_name('cadena.tsv'),encoding='ascii') as f:
    data=[tuple(int(t[k]) for k in ('p','q','d')) for t in DictReader(f,delimiter='\t')]
for p,q,d in data:
    assert x < p < q <= 2*x and d==q-p and d%2==0 and 0<d<=65536
    assert primo(p) and primo(q)
    r=1
    for j in range(2,d+1): r=(r*j)%q
    assert r==1 and factorial(d)%q==1
    assert q*q < p**3
    assert p**9 > q**8
    if p<10**6:
        r=1
        for j in range(2,p): r=(r*j)%(p*q)
        assert r==p*q-1
    x=p
assert x>meta
assert len(set(q for _,q,_ in data))==len(data)
print('Número de parejas comprobadas',len(data))
print('Intervalo de P cubierto, extremo superior abierto',base,x)
print('Meta incluida',meta,'hasta x =',4*meta**2)
print('Máximo de d',max(d for _,_,d in data))
print('Mayor producto',max(p*q for p,q,_ in data))
print('Menor solapamiento medido en 2P',min(2*p-q2 for (p,_,_),(_,q2,_) in zip(data,data[1:])))
print('Máximo de q/p', max(Fraction(q,p) for p,q,d in data))
print('Verificados los cortes q < p^(9/8) y q < p^(3/2)')
# Recalcula para cada tramo la contribución mínima de todo el conjunto de primos activos.
pts = sorted({2*base,2*meta}|{t for p,q,d in data for t in (q,2*p) if 2*base < t <2*meta})
vals=[]
for t in pts:
    s=sum((Fraction(t,2*q)**4 for p,q,d in data if t<2*p and q<=t),Fraction())
    assert s>=Fraction(1,16)
    vals.append(s)
print('Mínimo de U4 usando solo los testigos q <= 2P y p > P',min(vals))
