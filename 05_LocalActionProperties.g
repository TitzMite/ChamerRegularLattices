


EdgeNumberGirthDiameter := function(g)
    local positions, gamma, gens;
    positions := FilterGeneratorPositions(g);
    gens := GeneratorsOfGroup(g);
    gamma := CosetGraph(g, Group(gens{positions[1]}), Group(gens{positions[2]}));
    return [Size(UndirectedEdges(gamma)),Girth(gamma), Diameter(gamma)];
end;

#plug in one of the vertex groups
InfoLocalActionData := function(g)
    local positions, gens, gensA, gensB, phi,
    permiso, perm, permisoinv, aut, stab1, stab2, sigma, s, t, i, rws, egd;
    #
    Print("The group has id ", IdSmallGroup(g), ".\n\n");
    #
    gens := GeneratorsOfGroup(g);
    positions := FilterGeneratorPositions(g);
    gensA := gens{positions[1]};
    gensB := gens{positions[2]};
    #
    permiso := IsomorphismPermGroup(g);
    perm := Image(permiso);
    permisoinv := InverseGeneralMapping(permiso);
    stab1 := Group(List(gensA, s -> s^permiso));
    stab2 := Group(List(gensB, s -> s^permiso));
    aut := AutomorphismGroup(perm);
    Print("The subgroup A is ", StructureDescription(stab1), ".\n");
    Print("The subgroup B is ", StructureDescription(stab2), ".\n\n");
    ###
    egd := EdgeNumberGirthDiameter(g);
    Print("The coset graph has ", egd[1], " edges.\n");
    Print("The coset graph has girth ", egd[2], ".\n");
    Print("The coset graph has diameter ", egd[3], ".\n\n");
    ###
    sigma := Group(Filtered(List(aut), phi-> Image(phi, stab1) = stab1 and Image(phi, stab2) = stab2 ));
    if Size(sigma) > 1 then
        rws := KBMAGRewritingSystem(g);
        KnuthBendix(rws);
        sigma := Group(SmallGeneratingSet(sigma));
        Print("Sigma is ", StructureDescription(sigma), ".\n\n");
        for i in [1..Size(GeneratorsOfGroup(sigma))] do
            s := GeneratorsOfGroup(sigma)[i];
            Print("Generator number ", i, ":\n");
            for t in gens do
                Print("The generator ", String(t), " is mapped to ", ReducedForm(rws, UnderlyingElement(((t^permiso)^s)^permisoinv)), ".\n");
            od;
            Print("\n");
        od;
    else
        Print("Sigma is trivial.\n\n");
    fi;
    if not IsomorphismGroups(stab1, stab2) = fail and ForAny(aut, a->Image(a, stab1) = stab2 and Image(a, stab2) = stab1) then
        Print("There is an automorphism swapping the subgroups A and B.\n\n");
        phi := GroupHomomorphismByImages(stab1, stab2);
        if phi = fail then
            Print("But no such automorphisms extends ai<->bi.\n\n");
        else
            Print("One may choose the automorphism extending ai<->bi.\n\n");
        fi;
    else
        Print("There no automorphism swapping the subgroups A and B.\n\n");
    fi;
    ###
end;