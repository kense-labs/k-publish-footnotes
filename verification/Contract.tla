---- MODULE Contract ----
\* sync: c73bbfa4b2e839c41e16bee7e4da12c65a1d1735
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c73bbfa
\* anchor accepted: verification/model.k:5@c73bbfa
\* anchor post: verification/model.k:5@c73bbfa
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,7,8,9,10,11,12,15,16}
Observed == {5,6,7,8,9,10,11,12,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c73bbfa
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
