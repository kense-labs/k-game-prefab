---- MODULE Contract ----
\* sync: 7997c58a9293655c5e501d548d1d30223d20e54f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@7997c58
\* anchor accepted: verification/model.k:5@7997c58
\* anchor post: verification/model.k:5@7997c58
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4}
Observed == {4}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@7997c58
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
