---- MODULE Contract ----
\* sync: 4f372f3d918a69dbe51ecd5730d340ddd870ef87
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4f372f3
\* anchor accepted: verification/model.k:5@4f372f3
\* anchor post: verification/model.k:5@4f372f3
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5,6,7,8,9}
Observed == {2,3,4,5,6,7,8,9}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4f372f3
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
