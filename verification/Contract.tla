---- MODULE Contract ----
\* sync: 601522b0fbe4ec3ad13d8a8450c08a3f181c5b0f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@601522b
\* anchor accepted: verification/model.k:5@601522b
\* anchor post: verification/model.k:5@601522b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,7}
Observed == {3,7}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@601522b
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
