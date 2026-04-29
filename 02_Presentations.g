
# Group L1
F := FreeGroup("a", "b");
a := F.1;
b := F.2;

L1 := F / [
    a^4,
    b^6,
    a * b^-1 * a^-1 * b^2 * a^-1 * b * a^-2 * b,
    a * b * a^-2 * b^-1 * a^-1 * b * a^-2 * b^-1,
    a * b * a * b^-1 * a * b^-2 * a^-1 * b^2
];

# Group L2
F2 := FreeGroup("a1", "a2", "b1", "b2");
a1 := F2.1; a2 := F2.2; b1 := F2.3; b2 := F2.4;

L2 := F2 / [
    a1^2,
    a2^2,
    (a1 * a2)^2,
    b1^2,
    b2^3,
    (b1 * b2)^2,
    a2 * b2 * a1 * b2^-1 * a2 * b2^-1 * a1 * b2,
    (a1 * b2^-1 * a1 * b2)^2,
    a2 * b2 * a2 * b1 * a1 * b2^-1 * a1 * b1,
    a1 * a2 * b2 * a1 * b2 * b1 * a2 * b2 * a1 * b1,
    a1 * b2 * b1 * (a1 * b1 * b2^-1)^3
];

# Group L3
F3 := FreeGroup("a1", "a2", "b");
a1 := F3.1; a2 := F3.2; b := F3.3;

L3 := F3 / [
    a1^2,
    a2^2,
    (a1 * a2)^2,
    b^6,
    a1 * b * a2 * b * a2 * b^-1 * a2 * b^-1,
    a2 * b^-1 * a2 * b * a2 * b * a1 * b^-1,
    (a1 * b)^4,
    a1 * b * a2 * b^-2 * a1 * b^-2 * a2 * b
];

# Group L4
F4 := FreeGroup("a1", "a2", "b1", "b2");
a1 := F4.1; a2 := F4.2; b1 := F4.3; b2 := F4.4;

L4 := F4 / [
    a1^2,
    a2^2,
    (a1 * a2)^2,
    b1^2,
    b2^3,
    (b1 * b2)^2,
    (a2 * b1 * a1 * b1)^2,
    (a1 * b1)^4,
    a2 * b2 * a2 * b1 * a1 * b2^-1 * a1 * b1,
    (a1 * b2^-1 * a1 * b2)^2,
    a2 * b2 * a1 * b2^-1 * a2 * a1 * b2 * a1 * b2^-1,
    a1 * b2^-1 * a2 * b1 * b2 * a2 * b2 * a1 * b1 * b2,
    a1 * b2 * a2 * b1 * b2^-1 * a2 * b2^-1 * a1 * b2 * b1
];

# Group L5
F5 := FreeGroup("a1", "a2", "b");
a1 := F5.1; a2 := F5.2; b := F5.3;

L5 := F5 / [
    a1^2,
    a2^2,
    (a1 * a2)^2,
    b^6,
    (a2 * b)^4,
    (a2 * b * a1 * b)^2,
    (a1 * b)^4,
    a2 * b^-1 * a1 * b^2 * a2 * b * a1 * b^-2,
    a2 * b^2 * a1 * b^-2 * a2 * b * a2 * b^-1
];

# Group L6
F6 := FreeGroup("a", "b1", "b2");
a := F6.1; b1 := F6.2; b2 := F6.3;

L6 := F6 / [
    b1^2,
    b2^3,
    a^4,
    (b1 * b2^-1)^2,
    (a * b2^-1 * a * b1)^2,
    a * b1 * a^-1 * b1 * a * b1 * a^-1 * b1 * b2^-1,
    a^-1 * b2^-1 * a * b2^-1 * a^-1 * b1 * a^-1 * b1 * b2
];

# Group L7
F7 := FreeGroup("a1", "a2", "b");
a1 := F7.1; a2 := F7.2; b := F7.3;

L7 := F7 / [
    a1^2,
    a2^2,
    (a1 * a2)^2,
    b^6,
    (a2 * b * a2 * b^-1)^2,
    (a1 * b * a2 * b^-1)^2,
    (a2 * b * a1 * b^-1)^2,
    (a1 * b * a1 * b^-1)^2,
    a1 * b * a2 * b * a1 * b^2 * a2 * b^2,
    (a1 * b * a1 * b^2)^2,
    a2 * b * a2 * b * a1 * a2 * b * a1 * b^3
];

# Group L8
F8 := FreeGroup("a1", "a2", "b");
a1 := F8.1; a2 := F8.2; b := F8.3;

L8 := F8 / [
    a1^2,
    a2^2,
    (a1 * a2)^2,
    b^6,
    (b * a1 * b^-1 * a2)^2,
    a2 * b * a1 * a2 * b * a2 * b^-1 * a2 * b^-1,
    a1 * b^2 * a2 * b * a2 * b^2 * a1 * b
];

# Group L9
F9 := FreeGroup("a", "b1", "b2");
a := F9.1; b1 := F9.2; b2 := F9.3;

L9 := F9 / [
    b1^2,
    b2^3,
    a^4,
    (b1 * b2)^2,
    (a * b2)^4,
    a * b2^-1 * a * b1 * a^-1 * b2 * a^-1 * b1 * b2,
    a * b1 * a * b1 * b2 * a * b2^-1 * a^-1 * b2^-1,
    a * b1 * b2 * a * b1 * a * b2 * a^-1 * b2,
    a * b2 * a * b1 * a * b1 * a^2 * b2 * b1
];

# Group L10
F10 := FreeGroup("a1", "a2", "b1", "b2");
a1 := F10.1; a2 := F10.2; b1 := F10.3; b2 := F10.4;

L10 := F10 / [
    a1^2,
    a2^2,
    (a1 * a2)^2,
    b1^2,
    b2^3,
    (b1 * b2)^2,
    (a1 * b2^-1 * a1 * b2)^2,
    a2 * b2^-1 * a1 * b1 * a1 * b2 * a2 * b2 * b1,
    a2 * a1 * b2^-1 * a1 * b1 * a2 * b2 * a1 * b1 * b2^-1,
    a2 * b2^-1 * a1 * b2 * b1 * a2 * b1 * b2^-1 * a1 * b2
];

# Group L11
F11 := FreeGroup("a1", "a2", "b1", "b2");
a1 := F11.1; a2 := F11.2; b1 := F11.3; b2 := F11.4;

L11 := F11 / [
    a1^2,
    a2^2,
    (a1 * a2)^2,
    b1^2,
    b2^3,
    (b1 * b2)^2,
    (a1 * b1)^4,
    (a2 * b2^-1 * a1 * b2)^2,
    (a1 * b2^-1 * a1 * b1)^2,
    (a1 * b2^-1 * a1 * b2)^2,
    a1 * b2 * a2 * b2 * a2 * b2 * b1 * a2 * b1,
    a1 * b2 * a2 * b1 * a2 * b2^-1 * a1 * b1 * b2
];

##########################################

# Group L12
F12 := FreeGroup("a", "b");
a := F12.1;
b := F12.2;
L12 := F12 / [
    a^4,
    b^4,
    a * b * a^-1 * b^-1
];

# Group L13
F13 := FreeGroup("a", "b");
a := F13.1;
b := F13.2;
L13 := F13 / [
    a^4,
    b^4,
    (a * b^-1)^2,
    (a * b)^2
];

# Group L14
F14 := FreeGroup("a", "b");
a := F14.1;
b := F14.2;
L14 := F14 / [
    a^4,
    b^4,
    a * b * a * b^-1
];

# Group L15
F15 := FreeGroup("a1", "a2", "b1", "b2");
a1 := F15.1;
a2 := F15.2;
b1 := F15.3;
b2 := F15.4;
L15 := F15 / [
    a1^2,
    a2^2,
    (a1 * a2)^2,
    b1^2,
    b2^2,
    (b1 * b2)^2,
    (a1 * b1)^2,
    (a1 * b2)^2,
    (a2 * b1)^2,
    a2 * a1 * b2 * a2 * b2
];

# Corrected Group L16
F16 := FreeGroup("a1", "a2", "b1", "b2");
a1 := F16.1;
a2 := F16.2;
b1 := F16.3;
b2 := F16.4;
L16 := F16 / [
    a1^2,
    a2^2,
    (a1 * a2)^2,
    b1^2,
    b2^2,
    (b1 * b2)^2,
    (a1 * b1)^2,
    (a1 * b2)^2,
    (a2 * b1)^2,
    a2 * a1 * b2 * a2 * b2 * b1
];

# Group L17
F17 := FreeGroup("a1", "a2", "b1", "b2");
a1 := F17.1;
a2 := F17.2;
b1 := F17.3;
b2 := F17.4;
L17 := F17 / [
    a1^2,
    a2^2,
    (a1 * a2)^2,
    b1^2,
    b2^2,
    (b1 * b2)^2,
    (a1 * b1)^2,
    (a1 * b2)^2,
    (a2 * b1)^2,
    (a2 * b2)^2
];

# Group L18
F18 := FreeGroup("a", "b1", "b2");
a := F18.1;
b1 := F18.2;
b2 := F18.3;
L18 := F18 / [
    a^4,
    b1^2,
    b2^2,
    (b1 * b2)^2,
    a * b1 * a^-1 * b1,
    a * b2 * a^-1 * b2 * b1
];

# Group L19
F19 := FreeGroup("a", "b1", "b2");
a := F19.1;
b1 := F19.2;
b2 := F19.3;
L19 := F19 / [
    a^4,
    b1^2,
    b2^2,
    (b1 * b2)^2,
    a * b1 * a^-1 * b1,
    (a * b2)^2 * b1,
    a^2 * b2 * a^-2 * b2
];

# Group L20
F20 := FreeGroup("a", "b1", "b2");
a := F20.1;
b1 := F20.2;
b2 := F20.3;
L20 := F20 / [
    a^4,
    b1^2,
    b2^2,
    (b1 * b2)^2,
    a * b2 * a^-1 * b2,
    a * b1 * a^-1 * b1
];

# Group L21
F21 := FreeGroup("a", "b1", "b2");
a := F21.1;
b1 := F21.2;
b2 := F21.3;
L21 := F21 / [
    a^4,
    b1^2,
    b2^2,
    (b1 * b2)^2,
    a * b1 * a^-1 * b1,
    (a * b2)^2
];

##########################################

F22 := FreeGroup("a", "b");
a := F22.1;
b := F22.2;
L22 := F22 / [
    a^6,
    b^6,
    (a*b)^2,
    (a*b^-1)^2
];

F23 := FreeGroup("a", "b");
a := F23.1;
b := F23.2;
L23 := F23 / [
    a^6,
    b^6,
    a*b*a^-1*b
];

F24 := FreeGroup("a", "b");
a := F24.1;
b := F24.2;
L24 := F24 / [
    a^6,
    b^6,
    (a*b^-1)^2,
    a^2 * b^-1 * a^-2 * b,
];

F25 := FreeGroup("a", "b");
a := F25.1;
b := F25.2;
L25 := F25 / [
    a^6,
    b^6,
    a * b * a^-1 * b^-1
];

F26 := FreeGroup("a1", "a2", "b1", "b2");
a1 := F26.1;
a2 := F26.2;
b1 := F26.3;
b2 := F26.4;
L26 := F26 / [
    # Relations involving only a generators
    a1^2,
    a2^3,
    (a1*a2)^2,
    # Relations involving only b generators
    b1^2,
    b2^3,
    (b1*b2)^2,
    # Mixed relations
    (a1 * b1)^2,
    a1 * b2 * a1 * b2^-1,
    a2 * b1 * a2^-1 * b1,
    a2 * b2 * a2^-1 * b2^-1
];


F27 := FreeGroup("a1", "a2", "b1", "b2");
a1 := F27.1;
a2 := F27.2;
b1 := F27.3;
b2 := F27.4;
L27 := F27 / [
    # Relations involving only a generators
    a1^2,
    a2^3,
    (a1*a2)^2,
    # Relations involving only b generators
    b1^2,
    b2^3,
    (b1*b2)^2,
    # Mixed relations
    (a1 * b1)^2,
    a1 * b2 * a1 * b2^-1,
    a2 * b2 * a2^-1 * b2^-1,
    (a2 * b1^-1)^2
];


F28 := FreeGroup("a1", "a2", "b1", "b2");
a1 := F28.1;
a2 := F28.2;
b1 := F28.3;
b2 := F28.4;
L28 := F28 / [
    # Relations involving only a generators
    a1^2,
    a2^3,
    (a1*a2)^2,
    # Relations involving only b generators
    b1^2,
    b2^3,
    (b1*b2)^2,
    # Mixed relations
    (a1*b1)^2,
    a1 * a2 * b2 * a1 * b2^-1,
    a2 * b2 * a2^-1 * b2^-1,
    (a2 * b1^-1)^2
];

F29 := FreeGroup("a1", "a2", "b1", "b2");
a1 := F29.1;
a2 := F29.2;
b1 := F29.3;
b2 := F29.4;
L29 := F29 / [
    # Relations involving only a generators
    a1^2,
    a2^3,
    (a1*a2)^2,
    # Relations involving only b generators
    b1^2,
    b2^3,
    (b1 * b2)^2,
    # Mixed relations
    (a1 * b1)^2,
    (a1 * b2)^2,
    a2 * b2 * a2^-1 * b2^-1,
    (a2 * b1^-1)^2
];

# Modified Presentation of L30
F30 := FreeGroup("a", "b1", "b2");
a := F30.1;
b1 := F30.2;
b2 := F30.3;
L30 := F30 / [
    # Relations involving only a generators
    a^6,
    # Relations involving only b generators
    b1^2,
    b2^3,
    (b1*b2)^2,
    # Mixed relations
    a * b2 * a^-1 * b2,
    (a*b1)^2
];

F31 := FreeGroup("a", "b1", "b2");
a := F31.1;
b1 := F31.2;
b2 := F31.3;
L31 := F31 / [
    # Relations involving only a generators
    a^6,
    # Relations involving only b generators
    b1^2,
    b2^3,
    (b1*b2)^2,
    # Mixed relations
    a^3 * b2^-1 * a^-1 * b2^-1,
    (a * b1)^2,
    (a * b2^-1)^2
];

F32 := FreeGroup("a", "b1", "b2");
a := F32.1;
b1 := F32.2;
b2 := F32.3;
L32 := F32 / [
    # Relations involving only a generators
    a^6,
    # Relations involving only b generators
    b1^2,
    b2^3,
    (b1*b2)^2,
    # Mixed relations
    a * b1 * a^-1 * b1,
    a * b2^-1 * a^-1 * b2
];

F33 := FreeGroup("a", "b1", "b2");
a := F33.1;
b1 := F33.2;
b2 := F33.3;
L33 := F33 / [
    # Relations involving only a generators
    a^6,
    # Relations involving only b generators
    b1^2,
    b2^3,
    (b1*b2)^2,
    # Mixed relations
    a * b1 * a^-1 * b2^-1 * b1,
    a * b2^-1 * a^-1 * b2
];

# Modified Presentation of L34
F34 := FreeGroup("a", "b1", "b2");
a := F34.1;
b1 := F34.2;
b2 := F34.3;
L34 := F34 / [
    # Relations involving only a generators
    a^6,
    # Relations involving only b generators
    b1^2,
    b2^3,
    (b1*b2)^2,
    # Mixed relations
    a * b1 * a^-1 * b1,
    a * b2^-1 * a^-1 * b2^-1
];

F35 := FreeGroup("a1", "b1", "b2");
a1 := F35.1;
b1 := F35.2;
b2 := F35.3;
L35 := F35 / [
    # Relations involving only a generators
    a1^6,
    # Relations involving only b generators
    b1^2,
    b2^3,
    (b1*b2)^2,
    # Mixed relations
    (a1 * b1^-1)^2,
    a1 * b2 * a1^-1 * b2^-1
];

VertexGroups :=
[
    L1, L2, L3, L4, L5, L6, L7, L8, L9, L10, L11,
    L12, L13, L14, L15, L16, L17, L18, L19, L20, L21,
    L22, L23, L24, L25, L26, L27, L28, L29, L30, L31, L32, L33, L34, L35
];