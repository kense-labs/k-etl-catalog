---- MODULE Contract ----
\* sync: 0f0c41d899d5b8deae6fe0788890b0670c2d95af
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0f0c41d
\* anchor accepted: verification/model.k:5@0f0c41d
\* anchor post: verification/model.k:5@0f0c41d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,10,14,15}
Observed == {7,10,14,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0f0c41d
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
