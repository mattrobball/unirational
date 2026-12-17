# Attack directions — 2026-08-12

**Headline: Problem E remains OPEN.** This note excludes no degree and
constructs no map. It is a planning document, not a computation packet.

The question: does there exist a \(G\)-equivariant dominant rational map
\(\mathbf{P}(W)\dashrightarrow X\), where \(G=\mathrm{PSL}(2,11)\), \(W\) is
the 5-dimensional Weil representation, and \(X=\{F=0\}\) is the Klein cubic
threefold
\[
F=\sum_{i\in\mathbf{Z}/5}x_i^2 x_{i+1}\,?
\]
Equivalently: a landing tuple \(T\in(\mathrm{Sym}^d W^*\otimes W)^G\) with
\(F(T)\equiv 0\) and \(T\) dominant, for some degree \(d\).

Five directions assume the answer is NO. Five assume YES. Every direction is
written so a worker can start tomorrow with this repository's machinery, or
with one new tool named in the first step. Every direction is new relative
to the published literature *and* to this campaign's unpublished record.

## Sealed facts this note does not contradict

- Every degree \(d\le 34\) is excluded. The first open window is \(d=35\).
- Existence at one degree implies existence at all sufficiently large
  degrees. Only a minimal degree is meaningful. A single residue class
  modulo 6, excluded at tuple level at all large degrees, closes the
  problem (`EXCLUSION_TRANSPORT_20260811`, Corollary 3.4).
- The 60 order-11 points, the 66 \(D_{10}\)-points and the 55 \(D_{12}\)-points
  lie in the base locus of every landing map at every degree.
- Every landing tuple vanishes to order at least 6 on the 55 \(V_4\)-triple
  lines.
- The landing-cubic ranks \(P3=1380,1850,2642,3285\) at \(d=35,36,37,38\)
  sit far below their Molien ceilings. The curve is structurally unexplained.
- There is a dominant map \(V_{14}\dashrightarrow X\) of degree at least 6,
  and no map \(X\dashrightarrow V_{14}\) for any twist. No landing tuple
  factors through \(V_{14}\). \(V_{14}\) itself is not \(G\)-unirational.
- At \(d=35\) the census is \(1264=1242\) dead \(+22\) live, the 22 in one
  37-dimensional cell. The landing cone in that cell has dimension at most
  17. Generic Jacobian rank on the cell is 5. Fibre Euler characteristic
  satisfies \(\chi_0\equiv 35\pmod{55}\): connected fibres of genus at least
  21, or a Stein factor of degree at least 35.

## What this note refuses to re-propose

These are already named, queued, in flight, or spent. They are not
directions here.

- The unwritten director synthesis of the \(d=35\) fibre constraints.
- Debugging `blocked_rank` / finishing `LANDING_KERNEL_STRUCTURE`.
- The \(c\)-degree-5 Macaulay matrix on the 37-cell, and the section/msolve
  cone ladder \(m=21\to 37\).
- Ledger L4 (tuple-level \(\Phi_J\) closure), L9 (chain-jet transitivity),
  L11 (full functorial coherence), as written in their workorders.
- Re-running L12 at orders 5, 2, 3, 6 as a bare copy of the order-11
  packet.
- Another keep-pass, QR recut, or residue-5 pattern census.
- The \(d=34\) Hessian-gateway LAND (already empty) and the already-named
  \(d=43\) \((1,7)\) copy of that GATE.
- "Open C5 / C7 / C8 / C9 / C10 / C11" as lanes without a new mechanism.
- Polar pullback \(T\mapsto T\circ S_0\) as a construction: if \(S_0\) is
  dominant then \(T\circ S_0\) lands if and only if \(T\) does.

Campaign assets the literature does not have, and which the directions
below spend: the complex-of-groups morphism with its 16-layer ledger;
exclusion transport and the single-class criterion; the all-degree
order-11 base-point theorem (integrality of a localization trace); the
mod-55 fibre dichotomy and Proposition PIN; the general depth-value table;
the tuple-versus-map level split; the explicit self-map \(\varphi_8\); the
one-way map \(V_{14}\dashrightarrow X\).

---

# Part I — The exclusion program (assume NO)

## N1. Name the landing image inside the invariant ring

**(1) Idea.**
Every landing cubic \(c\mapsto F(T_c)\) is a \(G\)-invariant of degree
\(3d\). The number \(P3(d)\) is the dimension of a subspace
\(L(d)\subset(\mathrm{Sym}^{3d}W^*)^G\), and the four measured values
\(1380,1850,2642,3285\) sit \(7175,7695,7972,8491\) below the Molien
ceilings \(I(3d)\). If \(L(d)\) is the degree-\(3d\) piece of an explicit
ideal in the classical invariant ring (principal, complete-intersection, or
Jacobian), then \(P3(d)\) has a closed form. A closed form that forces the
cubics to fill the parameter ring in one residue class modulo 6, at all
large \(d\), is a tuple-level emptiness and transport closes the problem.

**(2) Why this is not already done.**
The literature knows the Molien series of Klein's invariant ring
(Klein; Adler, *J. Algebra* 1981; Adler–Ramanan, LNM 1644) and does not
know the landing image. In this repository, `LANDING_INVARIANT_SIDE`
*measured* \(P3(d)\) against \(I(3d)\) and stopped; `LANDING_KERNEL_STRUCTURE`
tried to explain the same curve by structured elimination and died with a
broken `blocked_rank`. This direction never builds that kernel. It works
only with the numerical sequence \(I(n)\) and with inclusion tests of
named ideals.

**(3) What must be proved or computed.**
Generator degrees of \(\mathbf{C}[W]^G\) (classical, to be re-read from
Molien). A shortlist of candidate formulae for the deficit
\(I(3d)-P3(d)\) — e.g. \(I(3d-5)\), \(I(3d-8)\), \(I(3d-11)\),
\(I(3d-5)+I(3d-8)-I(3d-13)\). A match on \(d=35..38\), then one inclusion
\(L(d)\subseteq(\text{named ideal})_{3d}\) at \(d=35\) by evaluating
generators on the existing invariant-side matrix. Then the asymptotic:
does the formula force the landing system to be overdetermined to emptiness
on one residue class?

**(4) First executable step.**
Run `director_probes_20260812/molien_ext126.py` and print \(I(n)\) for
\(n=80..126\). Against the four sealed deficits, test every integer
combination \(\sum\varepsilon_k I(3d-k)\) with \(\varepsilon_k\in\{0,1,-1\}\),
\(k\in\{3,5,8,11,14,16,18,20\}\). A script of sixty lines of python3;
two primes are unnecessary (this is exact rational Molien). Write the
surviving formulae down. No gap, no magma.

**(5) Cost.**
Half a day. Tooling: the existing Molien engine, python3, one thread.

**(6) Kill criterion.**
If no combination with \(|k|\le 20\) reproduces all four \(P3\) numbers,
the landing image is not a complete-intersection cut of the invariant
ring. Stop the closed-form hunt. (A later, more exotic identification is
a different direction.)

---

## N2. Tower-carrier census over the sixty order-11 points

**(1) Idea.**
Any dominant map \(\mathbf{P}(W)\dashrightarrow X\) must carry a copy of
the Weil fivefold in the first cohomology of some blowup centre (the
W-carrier theorem). The sixty order-11 points now lie in the base locus
at *every* degree, and at \(d=35\) the resolution depth over each of them
is at least 3. So the exceptional \(\mathbf{P}^3= \mathbf{P}(T_p)\) at
each such point is a forced home for a tower carrier: a \(C_{11}\)-curve
of genus at least 5 whose \(H^1\) contains the QR weight quintet. That
list of curves in a weighted \(\mathbf{P}^3\) is finite and has never
been written down. An empty list, plus the mod-11 orbit-congruence that
forces an 11-heavy base component whenever \(11\nmid d\), pushes the
carrier onto a more expensive orbit and prices that orbit until a residue
class dies.

**(2) Why this is not already done.**
FIX VII named tower carriers as a "finite list, unexplored" and then
spent its machine time on the *canonical* Hessian curve at the \(d=34\)
gateway (empty). The all-degree order-11 theorem, the forced depths, the
reciprocity table in `SCHEME_MAP_CONSEQUENCES` §3.3, and the E2
congruence did not exist when that note was written. The literature
(Adler–Ramanan; Roulleau, arXiv:1001.4853) identifies \(J(X)\simeq E_{-11}^5\)
and the Hessian with \(X(11)\), and has no all-degree base-point theorem
to pin a carrier in a specific exceptional \(\mathbf{P}^3\).

**(3) What must be proved or computed.**
The \(C_{11}\)-weights on \(T_{e_0}\mathbf{P}^4/\langle e_0\rangle\). The
\(C_{11}\)-invariant surfaces of low degree in that \(\mathbf{P}^3\).
Which complete-intersection curves among them have genus \(\ge 5\) and
QR characters in \(H^1\) (Chevalley–Weil, already implemented in
`director_probes_20260806/triples_probe.py`). Compatibility with forced
depth \(\ge 3\) and with \(\chi\equiv 4\pmod{11}\). If the menu is empty:
the cheapest remaining 11-heavy carriers (the twelve \(F_{55}\)-curves of
genus 12) and the rank of vanishing on them, residue by residue.

**(4) First executable step.**
In the eigenbasis \(a=(1,9,4,3,5)\), the tangent weights at \(e_0\) are
\(a_i-a_0\) for \(i\neq 0\). List monomials of \(C_{11}\)-weight 0 in
that \(\mathbf{P}^3\) through degree 8 (a grading, not a Gröbner basis).
Emit the invariant rings in degrees \(1..8\) and the candidate complete
intersections of type \((d_1,d_2)\) with \(d_1+d_2\le 8\). Compute genera
by the complete-intersection formula. python3 only; the eigenframe is
the one already used by `L12_ORDER11`.

**(5) Cost.**
Two to three days. Tooling: python3, the L12 eigenframe, Chevalley–Weil
arithmetic as in `triples_probe.py` / `hess_window.py`. No new solver.

**(6) Kill criterion.**
If a genus-5 QR-curve appears already as a complete intersection of two
invariant quadrics (or any pair of degree \(\le 4\)) in this
\(\mathbf{P}^3\), the tower-carrier branch is cheap and this direction
does not exclude. Record the curve as a construction seed.

---

## N3. Brauer residues at the all-degree forced places

**(1) Idea.**
A landing map pulls the function field of \(X\) back to the function
field of \(\mathbf{P}^4\). The spin class \(\beta_X\in\mathrm{Br}(K_X)[2]\)
must pull back with residues that sum to zero unramified, because
\(\mathrm{Br}_{\mathrm{nr}}(K_{\mathbf{P}})=B_0(G)=0\) (Bogomolov; \(G\)
is simple). The campaign now knows a *fixed* finite set of divisorial
places that are ramified for every landing map at every degree: the sixty
order-11 points, the sixty-six \(D_{10}\)-points, the fifty-five
\(D_{12}\)-points, and the fifty-five \(V_4\)-lines of order \(\ge 6\).
If those residues cannot cancel, there is no landing map at any degree.

**(2) Why this is not already done.**
Constraint C11 and scheme-map H3 recorded the residue ledger and the
\(B_0=0\) sharpener; nobody computed a single residue. The literature
uses Burnside invariants (Tschinkel–Zhang, arXiv:2409.08392;
Cheltsov–Tschinkel–Zhang, arXiv:2502.19598) and does not have the
all-degree forced places. The new input is exactly that those places are
no longer hypothetical.

**(3) What must be proved or computed.**
A local definition of \(\beta_X\) at one order-11 point (the Clifford
algebra of the spin cover, or the central extension class already used
by `SPIN_SOURCE_NETWORK` / `RT_SPLIT_AND_DICHOTOMY`). Its residue in
\(H^1(\kappa(v),\mathbf{Z}/2)\) at the first exceptional divisor over
that point. The same at one \(D_{12}\)-point and at the generic point of
one \(V_4\)-line. The \(\mathbf{F}_2\)-sum over the four forced orbits.
A nonzero uncancelled sum is an all-degree obstruction.

**(4) First executable step.**
One local computation: at \(e_0\), in the sealed eigenbasis, write the
spin cover (or the Clifford algebra of the quadratic form that represents
\(\beta_X\)) on the completed local ring, and evaluate the residue at the
exceptional \(\mathbf{P}^3\). Reuse the spin-filter packets for the
global class; do not rebuild it. Output a single bit: ramified or not at
\(e_0\). python3 for the matrix arithmetic over \(\mathbf{F}_2(\zeta_{11})\);
the derivation is hand work against those packets.

**(5) Cost.**
Two days for the first residue; a week for the four-orbit ledger if the
first bit is 1. Tooling: existing spin packets, python3, no Gröbner.

**(6) Kill criterion.**
If the residue at \(e_0\) is 0, and a same-day check gives residue 0 at
a \(D_{12}\)-point and along a \(V_4\)-line, the forced-place ledger is
vacuous. Stop. (Residues at unknown extra centres would then be free,
and this direction has no all-degree bite.)

---

## N4. The \(\chi_y\) identity on the sealed order-11 towers

**(1) Idea.**
The order-11 localization identity is sealed and has already killed the
QR \(\mu=0\) branch at every degree, forced blowup depth at \(d=35\), and
killed every genus-0 fibre on 2674 towers. Replacing \(\mathcal{O}(k)\)
by the Hirzebruch character \(\chi_y\) gives a polynomial identity in
\(y\) whose coefficients are Hodge numbers of the fibre. A smooth curve
of genus \(g\) has \(\chi_y=1-gy+y^2\). The 226 integrality-surviving
towers are already enumerated. If none of them has a \(\chi_y\) matching
any Burnside-legal \(C_{11}\)-curve of genus \(\ge 21\) (or any Stein
menu entry), the first open window dies, and with it — by transport —
every degree.

**(2) Why this is not already done.**
Scheme-map F4 recorded \(\chi_y\) as "cheap once F1's machine layer
exists." That layer now exists (`L12_ORDER11`, 93/93). Nobody deformed
it. This is not a rerun of L12 at another group order: it is a
\(y\)-deformation of the sealed order-11 family, on the same towers, in
the same cyclotomic engine. The literature has Atiyah–Bott and
Hirzebruch–Riemann–Roch, and has no such tower list.

**(3) What must be proved or computed.**
The left-hand \(\chi_y\) of each of the 226 survivors (and, if cheap, of
the 2674 closed towers). The finite menu of \(\chi_y\) polynomials of a
\(C_{11}\)-curve with \(\chi_{\mathrm{top}}\equiv 4\pmod{11}\) and
\(g\ge 21\), or of a disconnected fibre with Stein degree \(\ge 35\).
The comparison. A uniform miss at \(d=35\) is a window-kill; a miss that
depends only on \(d\bmod 11\) is a class-kill.

**(4) First executable step.**
In `goal_runs_20260812/L12_ORDER11/scripts/`, add a \(\chi_y\) weight to
the existing Atiyah–Bott evaluator (`cyclo.py` + `towers.py`): replace
the \(\mathcal{O}(k)\) numerator \(\zeta^{-k a_{v(z)}}\) by the
Hirzebruch generating function in the tangent weights already stored
per tower point. Evaluate on the 226 integrality survivors. Print 226
polynomials in \(y\) with coefficients in \(\mathbf{Q}(\zeta_{11})\).
python3, same anchors as the sealed packet, primes unnecessary
(cyclotomic is exact). Two threads at most.

**(5) Cost.**
One day to emit the polynomials and compare to \(1-gy+y^2\); a second
day for the disconnected/Stein menu if the connected comparison is
inconclusive. Tooling: the L12 packet, python3.

**(6) Kill criterion.**
If every surviving tower produces exactly \(1-ny+y^2\) for some integer
\(n\ge 21\), the identity is compatible with a smooth high-genus fibre
and does not exclude. Deprioritize as an exclusion blade (keep the
polynomials as a construction constraint).

---

## N5. Kill the Stein branch, then run the genus menu at general degree

**(1) Idea.**
At \(d=35\) both halves of the Stein dichotomy are live: connected
genus \(\ge 21\), or a finite \(G\)-cover of \(X\) of degree \(\ge 35\).
A finite cover of the simply-connected \(X\) is ramified along a
\(G\)-invariant divisor, hence of degree at least 5 (J1). For every
cyclic cover \(w^n=s_k\) with \(k\ge 5\) the canonical class is
\(K_Y=q^*(-2H+(1-1/n)kH)\), and \((1-1/n)k\ge 5/2>2\), so \(K_Y\) is
big and \(Y\) is of general type. A rational fourfold cannot dominate a
threefold of general type. If the same holds for the small nonabelian
covers, the Stein branch is dead at every degree, every landing map has
connected fibres, and the genus formula plus a general-degree
\(\chi_0(d)\pmod{55}\) can empty one residue class.

**(2) Why this is not already done.**
`STEIN_LERAY` proved the dichotomy and left both branches live. It never
asked whether a Stein factor can be uniruled. Constraint C14 recorded
the fibre trichotomy and did not run this intersection-theory test. The
literature knows that \(X\) is simply connected and that cyclic covers
of Fano threefolds are often of general type; it does not have the
branch-degree bound \(\ge 5\) coming from the Molien table of
\(\mathbf{C}[X]^G\), which is a campaign theorem.

**(3) What must be proved or computed.**
\(K_Y\) for all cyclic covers (a page, see the formula above). The same
for Galois covers with group \(C_{11}\), \(D_{10}\), \(A_4\), \(A_5\) —
classified by the invariant ring of \(X\), whose Hilbert function is
already known. A general-degree \(\chi_0(d)\pmod{11}\) from the L12
\(k=0\) sum rule plus the all-degree order-11 theorem. The C1 genus
identity at general \(d\). A residue class in which no Burnside-legal
\(G\)-curve matches both numbers.

**(4) First executable step.**
Write the five-line intersection computation for cyclic covers
(hand, with \(k\ge 5\) from the sealed Molien table \(a_k>0\Leftrightarrow
k\ge 5\)). Then, using `STEIN_LERAY`'s `referee_molien_fp.py` table, list
every pair \((n,k)\) with \(n\mid k\), \(5\le k\le 55\), \(n\ge 2\), and
confirm \(K_Y\cdot q^*H^2>0\) in each case. python3 for the arithmetic;
no geometry software.

**(5) Cost.**
Half a day for the cyclic kill (or the cyclic counterexample). Two to
four days for small nonabelian groups. A further day to emit
\(\chi_0(d)\bmod 11\) for \(d=35..46\) from the L12 engine.

**(6) Kill criterion.**
If any pair \((n,k)\) in that box has \(K_Y\cdot q^*H^2\le 0\), a uniruled
cyclic Stein factor exists as a numerical type and the Stein branch
stays live. Stop the exclusion reading of this direction (the list of
surviving covers becomes a construction menu for the YES side).

---

# Part II — The construction program (assume YES)

## Y1. The first nonlinear search above degree 35

**(1) Idea.**
Every computation above \(d=35\) in this campaign has been linear
(cell ranks, QR cuts, the \(P3\) curve). The alive cells at \(d=41\) and
\(d=42\) have dimensions 343 and 396 after the sealed cuts — large
enough that a special subspace can hide a solution the \(d=35\)
37-cell does not. Residual \(C_{11}\)-symmetry of the eigenframe splits
each cell into weight spaces of expected size a few units to a few
dozen. Landing on a weight space of dimension \(\le 8\) is a cubic
system a worker can actually solve. One hit is a map.

**(2) Why this is not already done.**
`LANDING_SWEEP` and `QR_POINT_CUTS` built the cells and stopped at
linear algebra. Origin-only section probes at \(d=36..42\) were empty
and, by the degree-of-regularity lesson in
`director_probes_20260812/README.md`, do not see special loci. FIX V
searched constructions at \(d=25\) and at the \(d=34\) gateway, never
above 35. The literature has no landing system at these degrees. The
QR lesson (orbit conditions have rank 1, not 60) is a campaign fact:
it is why these cells are still large, and why a structured slice is
the right next cut rather than another point-orbit.

**(3) What must be proved or computed.**
The \(C_{11}\)-weight decomposition of the \(d=42\) cell (and \(d=41\) if
42 is empty). Landing, i.e. \(F(T)\equiv 0\), on every weight space of
dimension 2 through 8, at \(p=331\) and then \(p=661\). Dominance of any
nonzero solution (Jacobian rank 3 on a Zariski-open, the sealed
determinantal test). Characteristic-zero lift of a modular solution
(Hensel, the \(d=25\) failure mode is the warning).

**(4) First executable step.**
Rebuild the \(d=42\) cell with the existing
`LANDING_SWEEP` + `QR_POINT_CUTS` recipes at \(p=331\). In the sealed
order-11 eigenframe, compute the five weight-space dimensions of that
396-dimensional space (one \(396\times 396\) matrix of the action of a
generator; rank by weight). Print the five numbers. If any lies in
\([2,8]\), emit the restricted cubic system on that slice from the
invariant-side evaluator of `LANDING_INVARIANT_SIDE`. python3, two
threads, stay under 8 GB: do not build \(\mathrm{Sym}^3\) of the full
cell.

**(5) Cost.**
One day for the weight table. Two to four days to solve the small
slices (python3 Newton over \(\mathbf{F}_{331}\), or the repository's
existing msolve path on \(\le 8\) variables). A further day per
witness for dominance and lift.

**(6) Kill criterion.**
If every \(C_{11}\)-weight space has dimension \(0\) or \(\ge 20\), residual
order-11 symmetry does not cut. Repeat once with an \(A_5\)-invariants
slice. If that too has no block of dimension \(\le 8\), deprioritize
structured slices at 41–42 and move the search to Y2 / Y3.

---

## Y2. Polar-word census

**(1) Idea.**
The four classical polars \(\nabla F\), \(\nabla H\) (Hessian polar),
and their duals \(\nabla\check F\), \(\nabla\check H\), are explicit
low-degree covariants. Words in these four letters are explicit
elements of \(M_d=(\mathrm{Sym}^d W^*\otimes W)^G\) at many degrees,
including degrees above 35. The covariant algebra they generate is a
thin, completely concrete subset of the spaces the campaign has been
treating as abstract vector spaces. Evaluate \(F(\text{word})\) on each
word up to degree 42. A vanishing is a landing tuple, obtained without
searching a 37-dimensional cell.

**(2) Why this is not already done.**
Exclusion transport constructed \(S_0=\nabla\check F\circ\nabla F\) and
used it only as a degree-multiplying self-map of \(\mathbf{P}(W)\).
FIX VII noted that compositions through the dual "enlarge the
constructive calculus" and never evaluated \(F\) on a word. The
\(d\le 24\) ladder excluded *all* of \(M_d\), hence all words of those
degrees; it says nothing about a word of degree 36 or 40. Classical
invariant theory lists generators of the *scalar* invariant ring, not
this word monoid of \(W\)-valued covariants.

**(3) What must be proved or computed.**
A Gröbner-free enumeration of reduced words of weighted degree
\(\le 42\) (\(\nabla F\) has degree 2, \(\nabla H\) degree 4). Linear
independence in \(M_d\) (evaluate on random points, \(p=331\)). The
value of \(F(\text{word})\) as an invariant of degree \(3d\). Any
vanishing word of degree \(\ge 35\), then dominance.

**(4) First executable step.**
Write \(\nabla F\) and \(\nabla H\) in the sealed coordinates
(\(\nabla H\) is the unique \(W\)-copy in \(\mathrm{Sym}^4 W^*\),
FIX VII Correction VII-a; \(\nabla F\) is the unique \(W\)-copy in
\(\mathrm{Sym}^2 W^*\)). Compose to produce \(S_0\) and the three other
length-2 words. Evaluate \(F\) on each length-2 and length-3 word at
twenty random points over \(\mathbf{F}_{331}\). This is a one-file
python3 script; it also calibrates the composition code for the longer
census.

**(5) Cost.**
Half a day for length \(\le 3\); two days to degree 42. Tooling:
python3, the existing Reynolds / evaluation helpers. No Gröbner.

**(6) Kill criterion.**
If every word of degree \(\le 42\) is a scalar-invariant times a
shorter word (the monoid is generated by \(F\cdot\mathrm{id}\) and a
single polar, up to units), the list contains no new primitive
direction. Stop. Words cannot beat the \(d\le 34\) exclusion in any
case; the only live words are those of degree \(\ge 35\).

---

## Y3. Solve the \(A_5\)-landing problem first, then promote

**(1) Idea.**
Restricting from \(G\) to an \(A_5\) (index 11, two conjugacy classes)
enlarges the space of \(W\)-valued covariants by a factor on the order
of 11. Cheltsov–Tschinkel–Zhang still list the irreducible \(A_5\)
action on the Klein–Segre pencil as open, so an \(A_5\)-equivariant
dominant map \(\mathbf{P}(W)\dashrightarrow X\) is allowed to exist at
degrees the full group forbids. Find one at low degree. Promotion to
\(G\) is then a linear condition: the same tuple must also be
equivariant for one element of order 11, or the eleven \(A_5\)-conjugates
must assemble by a resolvent. Failure to promote still gives a new
open \(A_5\)-map, which is a theorem.

**(2) Why this is not already done.**
The campaign used \(A_5\) only as a restriction test to *kill* \(G\)-maps
(the \(A_5\)-quadric pencil theorem in the KLS branch; `v14_a5fix.py`
for the twin). It never ran an \(A_5\)-only landing ladder as a
construction. CTZ (arXiv:2502.19598, p. 20) leaves the \(A_5\) Klein–Segre
action open and does not search covariants of the Weil restriction.

**(3) What must be proved or computed.**
Molien numbers \(\dim(\mathrm{Sym}^d W^*\otimes W)^{A_5}\) for
\(d=1..20\). The \(A_5\)-forced linear cuts (icosahedral arrangement).
Landing rank of the residual \(A_5\)-cell at the first \(d\) where that
cell is positive-dimensional. If a landing \(A_5\)-tuple exists:
the rank of the order-11 intertwining conditions on its \(G\)-orbit.

**(4) First executable step.**
Extend `director_probes_20260812/molien_ext126.py` (or
`hess_window.py`, which already carries the \(A_5\) character values
on \(W\)) to the two conjugacy classes of \(A_5\subset G\) and print
\(\dim(\mathrm{Sym}^d W^*\otimes W)^{A_5}\) for \(d=1..20\). Compare to
the sealed \(G\)-numbers \(A(d)\). Report the first \(d\) at which the
\(A_5\)-dimension strictly exceeds the \(G\)-dimension and the
\(A_5\)-arrangement cuts leave a positive residual. python3, one
thread.

**(5) Cost.**
Half a day for the Molien table. Two to four days for a low-degree
\(A_5\)-landing search if the first live \(d\) is \(\le 12\); a week if
it is in the teens. Promotion is a further linear-algebra day.

**(6) Kill criterion.**
If the first \(A_5\)-live degree after arrangement cuts is \(\ge 35\),
there is no low-degree gain over the \(G\)-ladder. Stop the promotion
plan. (The Molien table remains useful and should still be filed.)

---

## Y4. Write \(\Phi\colon V_{14}\dashrightarrow X\) at degree 6, then step off \(V_{14}\)

**(1) Idea.**
A nonconstant \(G\)-map \(\Phi\colon V_{14}\dashrightarrow X\) exists and
cannot be given by forms of degree \(\le 5\). Degree 6 is the first
legal degree, and at degree 5 the space of candidate covariants
\(\mathrm{Sym}^5 M^*\to W\) already has dimension 18, so degree 6 is a
searchable space, not a fantasy. An explicit \(\Phi\) is not yet a map
from \(\mathbf{P}(W)\). The sealed theorem that no landing tuple factors
through \(V_{14}\) blocks \(\mathbf{P}(W)\dashrightarrow V_{14}\dashrightarrow X\).
It does *not* block the following: extend \(\Phi\) from \(V_{14}\) to a
Zariski-open of the ambient \(\mathbf{P}(M)\), then precompose with any
covariant \(\mathbf{P}(W)\dashrightarrow\mathbf{P}(M)\). The composite
is a \(W\)-valued covariant that does not factor through \(V_{14}\).

**(2) Why this is not already done.**
`V14MAP_DEGREE345_REPLAY` closed degrees \(1..5\) on both 5-dimensional
slots and left degree 6 untouched. The dichotomy packet proved
existence of \(\Phi\) by Brauer index, Nishimura, and a cubic secant,
and claimed no explicit formula. Tschinkel–Zhang's twisted-stable
equivalence \(X\times\mathbf{P}^2\times\mathbf{P}(V)\sim_G
V_{14}\times\mathbf{P}^2\times\mathbf{P}(V)\) cannot be used as a
transfer of unirationality (the \(\mathbf{P}(V)\) factor carries a
nonsplit Brauer class). The loophole — extend \(\Phi\) *off* \(V_{14}\),
so the composite never factors through \(V_{14}\) — is not in those
packets.

**(3) What must be proved or computed.**
\(\dim(\mathrm{Sym}^6 M^*\otimes W)^G\). The landing condition
\(F(T)|_{V_{14}}\equiv 0\) on that space (quadratic Plücker plus the
cubic). An explicit basis vector that vanishes on \(V_{14}\) is
\(\Phi\). Whether the same formula vanishes on a Zariski-open of
\(\mathbf{P}(M)\). The first degree \(e\) with
\((\mathrm{Sym}^e W^*\otimes M)^G\neq 0\). The composite at degree
\(6e\).

**(4) First executable step.**
Reuse the character-multiplicity engine of
`goal_runs_20260811/V14MAP_DEGREE345_REPLAY` (it already prints
\(\dim C_d=0,1,2,7,18\) for \(d=1..5\)) and emit \(\dim C_6\) for both
slots, at \(p=397\) and \(p=199\). In the same file, emit the first
\(e\le 12\) with \(\dim(\mathrm{Sym}^e W^*\otimes M)^G>0\). Two numbers.
python3, the existing character table; no Gröbner.

**(5) Cost.**
Half a day for the two dimensions. Two to five days to search \(C_6\)
if its dimension is \(\le 40\); longer if not. Precomposition is a day
once both pieces exist.

**(6) Kill criterion.**
If \(\dim C_6=0\) on both slots, \(\Phi\) is not degree 6; step the same
test to 7 and 8, and deprioritize if the dimension exceeds 80 before a
hit. Independently: if the first \(e\) with an \(M\)-valued covariant
on \(W\) is \(\ge 10\), the composite has degree \(\ge 60\) and this
stops being the "easier than you think" route — keep the explicit
\(\Phi\) as geometry, drop the precomposition.

---

## Y5. Reduce the 55-cycle with the degree-11 pencil

**(1) Idea.**
For each involution \(\sigma\), the linear projector
\(\pi_\sigma=(I-\sigma)/2\) is a \(D_{12}\)-equivariant rational map
\(\mathbf{P}(W)\dashrightarrow X\). The 55 images \(\{\pi_\sigma(v)\}\)
are a \(G\)-equivariant 0-cycle \(Z(v)\) of degree 55 on \(X\). The
headline is a \(G\)-equivariant rational reduction of \(Z(v)\) to a
single point of \(X\). The unique invariant quintic misses this job or
finishes it in one evaluation; the sealed Molien number \(a_{11}=2\)
gives a *pencil* of invariant degree-11 divisors on \(X\), hence a
\(G\)-invariant curve of degree 33. Residual intersection of \(Z(v)\)
against that pencil is a linear series on a single curve, which is the
classical place where a cycle of degree \(55\equiv 1\pmod 3\) can drop
degree.

**(2) Why this is not already done.**
FIX VIII set up the 55-cycle, proved index 1 over \(K_{\mathrm{proj}}\),
and stalled on in-plane Menelaus / the mod-3 wall. Its move catalog is
chords and cross-\(V_4\) incidences. It does not know Proposition PIN,
the explicit Hessian quintic, or \(a_{11}=2\), all of which are
2026-08-12 theorems (`STEIN_LERAY`). Roulleau's Fano surface of the
Klein cubic is the wrong abelianization for this reduction (it
classifies lines, not 55-point cycles).

**(3) What must be proved or computed.**
Whether \(Z(v)\) lies on the Hessian quintic for generic \(v\). The two
degree-11 invariants of \(\mathbf{C}[X]\) as explicit forms (a
2-dimensional space; Reynolds on \(\mathrm{Sym}^{11}W^*\)). The residual
of \(Z(v)\) on a general curve of the pencil. Whether that residual has
a \(G\)-canonical point, or a \(G\)-canonical linear series of degree
\(1\bmod 3\) smaller than 55.

**(4) First executable step.**
In the existing `director_probes_20260806/cycle55.py` frame, at
\(p=331\), pick ten random \(v\), form the 55 points \(\pi_\sigma(v)\),
and evaluate \(\det\mathrm{Hess}\,F\) at each. Report the vanishing
counts. If they are not identically 55, compute a basis of
\((\mathrm{Sym}^{11}W^*)^G\) by Reynolds (Molien predicts dimension
\(I(11)=12\) ambient, \(a_{11}=I(11)-I(8)=2\) on \(X\)) and evaluate
that pencil on the same 55-cycles. python3, two threads.

**(5) Cost.**
Half a day for the quintic incidence and the pencil basis. Two to four
days to describe the residual series on the degree-33 curve and to test
for a degree drop. Tooling: `cycle55.py`, the Molien/Reynolds stack.

**(6) Kill criterion.**
If generically none of the 55 points lie on the Hessian *and* the
degree-11 pencil is constant on \(Z(v)\) (all 55 points share a common
value-pair, so the pencil does not cut \(Z(v)\)), the new invariants
do not see the cycle. Stop this move. Do not fall back to the old
chord catalog: that catalog already hit the mod-3 wall.

---

# Ranking by expected value

Expected value here means: chance of a decisive theorem or a genuine
map, times the value of that outcome, divided by cost, with extra
weight on directions that spend unpublished campaign assets the
literature cannot touch.

| Rank | ID | One-line reason |
|---:|---|---|
| 1 | **N4** | The 226 towers are already in hand; a closed \(\chi_y\) miss kills \(d=35\) and, by transport, the problem. |
| 2 | **Y4** | Degree 6 is the first legal degree for an explicit \(\Phi\); the off-\(V_{14}\) loophole is the one construction route the sealed dichotomy does not forbid. |
| 3 | **Y1** | First nonlinear look above 35, in cells the linear campaign left large on purpose. |
| 4 | **N1** | Four numbers may be an ideal-theoretic formula; if they are, transport has a target. |
| 5 | **N5** | The cyclic Stein kill is a page and would collapse the dichotomy the 22 cells still enjoy. |
| 6 | **N2** | Finite census in a forced \(\mathbf{P}^3\); empty menu is a structural price list, not another rank table. |
| 7 | **Y2** | Explicit words, no search space; cheap enough that a miss costs almost nothing. |
| 8 | **Y3** | A genuine CTZ-open \(A_5\) problem; promotion to \(G\) is the uncertain half. |
| 9 | **Y5** | Right geometric object, new pencil; the Italian mod-3 wall is still in the room. |
| 10 | **N3** | Cleanest all-degree arithmetic obstruction; the first residue can easily be zero and end the direction. |

Explaining the \(P3\) curve is rank 4, not rank 1: it is an open problem
of the campaign and a legitimate direction, but four terms of a sequence
do not yet kill a residue class, and the kernel unit that tried to make
them do so is not to be revived here.

## The two to run first

**N4, tomorrow morning.** The order-11 machine is sealed, the
\(\chi_y\) deformation is a one-day change to `cyclo.py`, and a negative
comparison against \(1-gy+y^2\) is the cheapest shot this campaign has
ever had at closing \(d=35\).

**Y4, tomorrow afternoon.** Emit \(\dim C_6\) and the first \(M\)-valued
degree on \(W\) with the V14MAP character engine; if both numbers are
small, the "construction is easier than the campaign assumes" bet has a
concrete map to write down by the end of the week.

---

## Not claimed

Problem E remains OPEN. No direction above is a theorem. No degree is
excluded by this note. No landing tuple is produced. Rankings are
judgment, not certificates.
