
#this function is naive and not efficient; we recommend to improve it for big graphs
EdgeRegularActions := function(gamma)
    local aut, bicomponents, aut_type, number_edges, g,
    all_actions, edge_regular_actions_rep_system, edge_regular_actions;
    aut := AutomorphismGroup(gamma);
    bicomponents := Bicomponents(gamma);
    aut_type := Stabilizer(aut, bicomponents, OnTuplesSets);
    number_edges := Size(UndirectedEdges(gamma));
    all_actions := List(ConjugacyClassesSubgroups(aut_type), class->class[1]);
    edge_regular_actions_rep_system := Filtered(
            all_actions,
            g->Size(g) = number_edges and IsTransitive(g, UndirectedEdges(gamma), OnSets));
    #it might be that two groups are conjugated by a non-type-preserving automorphism
    edge_regular_actions := [];
    for g in edge_regular_actions_rep_system do
        if ForAll(edge_regular_actions, h-> not g in h^aut) then
            Add(edge_regular_actions, g);
        fi;
    od;
    return edge_regular_actions;;
end;

EquivariantActions := function(grp1, gamma1, grp2, gamma2)
    local phi, grp1_shifted;
    phi := GraphIsomorphism(gamma1, gamma2);
    if phi = fail then
        return false;
    else
        grp1_shifted := Group(List(GeneratorsOfGroup(grp1), x->x^phi));
        return grp1_shifted in grp2^AutomorphismGroup(gamma2);
    fi; 
end;

CompareWithOurActions := function()
    local actions, a, counter, our_graphs, our_groups, i, graph;
    counter := ListWithIdenticalEntries(35, 0);
    ###
    actions := EdgeRegularActions(Q);
    our_graphs := List([1..35], i->CosetGraphPresentation(VertexGroups[i]));
    our_groups := [];
    for graph in our_graphs do  
        Add(our_groups, graph.group);
    od;
    for a in actions do
        for i in [1..35] do
            if EquivariantActions(a,Q, our_groups[i], our_graphs[i]) then
                counter[i] := counter[i] +1;
            fi;
        od;
    od;
    ###
    actions := EdgeRegularActions(K44);
    our_graphs := List([1..35], i->CosetGraphPresentation(VertexGroups[i]));
    our_groups := [];
    for graph in our_graphs do  
        Add(our_groups, graph.group);
    od;
    for a in actions do
        for i in [1..35] do
            if EquivariantActions(a,K44, our_groups[i], our_graphs[i]) then
                counter[i] := counter[i] +1;
            fi;
        od;
    od;
    ###
    actions := EdgeRegularActions(K66);
    our_graphs := List([1..35], i->CosetGraphPresentation(VertexGroups[i]));
    our_groups := [];
    for graph in our_graphs do  
        Add(our_groups, graph.group);
    od;
    for a in actions do
        for i in [1..35] do
            if EquivariantActions(a,K66, our_groups[i], our_graphs[i]) then
                counter[i] := counter[i] +1;
            fi;
        od;
    od;
    return counter;
end;
