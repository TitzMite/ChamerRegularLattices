
The file 01_Polygons.g contains the polygons Q, K44 and K66 as GRAPE graphs.

The file 02_Presentations.g contains the presentations that encode chamber-regular actions.

The file 04_ClassifyActions.g contains the functions
EdgeRegularActions(...) and CompareWithOurActions(...)
EdgeRegularActions(...) is a function that takes a GRAPE graph and computes all edge-regular actions
CompareWithOurActions(...) calls EdgeRegularActions for the polygons from 01_Polygons.g
and compares with the actions induced by the presentations,
so CompareWithOurActions(...) verifies that our list is correct.
This computations takes about 5 minutes.

The file 05_LocalActionProperties contains InfoLocalActionData(...).
It takes one of our presentations and computes the local automorphisms groups
and moreover checks if the there is an automorphism that swap the edge groups.
Calling it for each presentation verifies the claims made in the article.
The computation for each presentation takes at most a few seconds.

The file 06_LunelliSce.g contains the quadrangle arising from the Lunelli--Sce hyperoval.
Using EdgeRegularActionsLunelliSce(...) one verifies that it does not admit a chamber-regular action.
The computation takes about 90 minutes, since computing the full automorphism group is expensive

The file 07_VectorSpaceViewPoints.g contains the subspaces of F2^6 encoding the lines of Q.
Moreover it contains the matrices A,B,C,D from the article. One verifies every claim made
in the article by calling InfoAutomorphismGroupQ(...).
This computation takes less than a minute.