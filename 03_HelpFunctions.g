
# Function to filter positions of 'a_i' and 'b_i' generators
FilterGeneratorPositions := function(G)
    local gens, a_positions, b_positions, i, g;
    gens := GeneratorsOfGroup(G);   # Get the generators of the group
    a_positions := [];  # Positions of 'a_i' generators
    b_positions := [];  # Positions of 'b_i' generators
    # Loop through the generators and check their names
    for i in [1..Length(gens)] do
        g := gens[i];
        if StartsWith(String(g), "a") then
            Add(a_positions, i);   # Add position to 'a_i' list
        elif StartsWith(String(g), "b") then
            Add(b_positions, i);   # Add position to 'b_i' list
        fi;
    od;
    # Return both lists of positions
    return [a_positions, b_positions];
end;

CosetGraph := function(group, sub1, sub2)
    local rel;
    rel := function(x,y)
        return Size(Intersection(x,y)) = Size(Intersection(sub1, sub2));
    end;
    return Graph(group, Concatenation(RightCosets(group, sub1), RightCosets(group, sub2)), OnRight, rel, true);
end;

CosetGraphPresentation := function(g)
    local positions, gamma, gens;
    positions := FilterGeneratorPositions(g);
    gens := GeneratorsOfGroup(g);
    gamma := CosetGraph(g, Group(gens{positions[1]}), Group(gens{positions[2]}));
    return gamma;
end;