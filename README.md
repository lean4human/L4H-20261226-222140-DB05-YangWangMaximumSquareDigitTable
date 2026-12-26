# The first twenty-one maximum roots with all square digits above five

## Original statement

For each positive integer $d$, let $a(d)$ be the largest $d$-digit positive integer whose square uses only the decimal digits $6,7,8,9$, when such an integer exists.

For each length from one through twenty-one a maximum exists. The values are

$a(1)=3$  
$a(2)=83$  
$a(3)=937$  
$a(4)=9833$  
$a(5)=98336$  
$a(6)=998333$  
$a(7)=9994833$  
$a(8)=99983333$  
$a(9)=999939437$  
$a(10)=9999833333$  
$a(11)=99998333336$  
$a(12)=999998333333$  
$a(13)=9999983333336$  
$a(14)=99999983333333$  
$a(15)=999999833333336$  
$a(16)=9999999833333333$  
$a(17)=99999998333333336$  
$a(18)=999999998333333333$  
$a(19)=9999999983333333336$  
$a(20)=99999999983333333333$  
$a(21)=999999999833333333336$

## Source or original work

Zhining Yang supplied the first nineteen values in December 2024. Jinyuan Wang added the values at lengths twenty and twenty-one on the same day.

## Definitions and assumptions

For each positive integer $d$, consider integers $x$ with $10^{d-1}\le x<10^d$. Use the usual decimal expansion of $x^2$ without leading zeros.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Zhining Yang on the largest decimal numbers whose squares use only six through nine

https://raw.githubusercontent.com/oeis/oeisdata/539e9c691cf8155b3c1aee211f57bd15f6acab75/seq/A379/A379603.seq

Paper 6b2fd7ad1b6c6097ddeda73b / 3 / root

SHA-256: e6e395d61b0405c8537fba27516de8e7033360d6e0cb6335a46e6a6610358e94

Zhining Yang, OEIS A379603, revision twenty-nine, lines two through five, the first twenty-one maxima. Lines fourteen through sixteen specify the offset and the extension.

%S A379603 3,83,937,9833,98336,998333,9994833,99983333,999939437,9999833333,
%T A379603 99998333336,999998333333,9999983333336,99999983333333,
%U A379603 999999833333336,9999999833333333,99999998333333336,999999998333333333,9999999983333333336,99999999983333333333,999999999833333333336
%N A379603 a(n) is the largest n-digit number whose square contains only digits greater than 5.
