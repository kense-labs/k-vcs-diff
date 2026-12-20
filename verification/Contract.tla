---- MODULE Contract ----
\* sync: 6ce969f1b73aa1278d5a833b214e3e99446b16fd
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@6ce969f
\* anchor accepted: verification/model.k:5@6ce969f
\* anchor post: verification/model.k:5@6ce969f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,5,6,7,8,9}
Observed == {1,2,3,4,5,6,7,8,9}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@6ce969f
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
