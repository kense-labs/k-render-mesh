---- MODULE Contract ----
\* sync: d33412a9cdb77aa3e347161e8140ab505b45d097
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d33412a
\* anchor accepted: verification/model.k:5@d33412a
\* anchor post: verification/model.k:5@d33412a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,7}
Observed == {3,7}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d33412a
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
