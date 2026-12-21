---- MODULE Contract ----
\* sync: f79e7a79eb3f9b6f81a33a43b34568cbd903e664
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f79e7a7
\* anchor accepted: verification/model.k:5@f79e7a7
\* anchor post: verification/model.k:5@f79e7a7
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4}
Observed == {4}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f79e7a7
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
