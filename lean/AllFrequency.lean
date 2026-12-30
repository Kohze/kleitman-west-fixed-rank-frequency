import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace AllFrequency

theorem adjacencyFlag (w r i : ℝ) :
    r*(w-r)-i*(w-i+1)+i*(r-i+1)=(r-i)*(w-r) := by ring

theorem spectralLoss (w b j : ℝ) :
    (b+j)*(w-b-j)-b*(w-b+1)=j*w-j^2-2*b*j-b := by ring

theorem spectralEstimate (N rank m maxEig nextEig p : ℝ)
    (hgap : nextEig ≤ maxEig) (hdiag : p ≤ rank*m^2)
    (h : N ≤ maxEig*p + nextEig*(m-p)) :
    N ≤ nextEig*m+(maxEig-nextEig)*rank*m^2 := by
  linarith only [h, mul_le_mul_of_nonneg_left hdiag (sub_nonneg.mpr hgap)]

theorem missingCost (D h v a u x : ℝ) (hh : D*h ≤ 2*a+x)
    (hu : 2*(u+a+x) ≤ D*(v+h)+1) (hx : 0 ≤ x) :
    2*u ≤ D*v+1 := by linarith only [hh,hu,hx]

theorem rowContribution (k j i : ℝ) :
    j*(k-j-1-i)+2*(j+1)*i = j*(k-j-1)+(j+2)*i := by ring

theorem centerCost (c j k : ℝ) (hc : c=k-j-1) :
    (j-1)*k+4*(c+1)-2*c-j*k=k-2*j+2 := by
  rw [hc]
  ring

theorem rowComparison (k S U y p z j E : ℝ)
    (hp : 2*U ≤ j*k*y+((j+2)*p+2*z)*S+j*z*S+E) :
    2*U ≤ j*k*y+(j+2)*(p+z)*S+E := by
  linarith only [hp]

theorem missingPairs (a S p z b c E : ℝ)
    (hl : b+a*c*S-E ≤ 0) (hu : 0 ≤ b+a*(p+z)*S+E) :
    a*(c-(p+z))*S ≤ 2*E := by linarith only [hl,hu]

theorem peelPenalty (e t c : ℝ) :
    e-c*t=e-(c+1)*t+t := by ring

theorem insertionGain (l p t loss : ℝ) (h : loss ≤ (l-1)*p*t) :
    p*t ≤ l*p*t-loss := by linarith only [h]

theorem insertionGap (A B W q t C : ℝ) (hl : B+q*t ≤ A)
    (hs : W ≤ B+C*t) (hc : C < q) (ht : 0 < t) : W < A := by
  linarith only [hl,hs,mul_lt_mul_of_pos_right hc ht]

theorem baseCorrection (k l y : ℝ) :
    2*(k-l)*y+2*l*(k-l)*y=2*(l+1)*k*y-2*l*(l+1)*y := by ring

theorem oddTerms (a b c d t : ℝ) :
    (1+a*t+b*t^2+c*t^3+d*t^4)-(1-a*t+b*t^2-c*t^3+d*t^4)-2*a*t =
    2*c*t^3 := by ring

theorem cubicTerm (l : ℝ) : (l+1)*1*(1-l) = -(l+1)*(l-1) := by ring

theorem cubicScale (j k S u : ℝ) :
    -(j+2)*j*k*S*u^3/3=j*k*S*(-(j+2)/3*u^3) := by ring

theorem frequencyExponent (r : ℝ) :
    (r-2)+2/3+1=r-1/3 := by ring

theorem graphPhase (v : ℝ) :
    v-v^2=v*(1-v) := by ring

theorem derivativeCancellation (a t : ℝ) :
    a*(-1-t)+a*(1-t) = -2*a*t := by ring

theorem complement (U D V y : ℝ) :
    2*(U+D*(V-2*y)/2)+D*(2*y-V)=2*U := by ring

end AllFrequency

#print axioms AllFrequency.adjacencyFlag
#print axioms AllFrequency.spectralLoss
#print axioms AllFrequency.spectralEstimate
#print axioms AllFrequency.missingCost
#print axioms AllFrequency.rowContribution
#print axioms AllFrequency.centerCost
#print axioms AllFrequency.rowComparison
#print axioms AllFrequency.missingPairs
#print axioms AllFrequency.peelPenalty
#print axioms AllFrequency.insertionGain
#print axioms AllFrequency.insertionGap
#print axioms AllFrequency.baseCorrection
#print axioms AllFrequency.oddTerms
#print axioms AllFrequency.cubicTerm
#print axioms AllFrequency.cubicScale
#print axioms AllFrequency.frequencyExponent
#print axioms AllFrequency.graphPhase
#print axioms AllFrequency.derivativeCancellation
#print axioms AllFrequency.complement
