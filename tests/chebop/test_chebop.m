function pass = test_chebop
% TEST_CHEBOP   Basic tests of the chebop class.

pass = [];

% some tests of numVars
L = chebop(@(u) u);
pass(end+1) = numVars(L) == 1;
L = chebop(@(u) diff(u) + u);
pass(end+1) = numVars(L) == 1;

L = chebop(@(x, u) u);
pass(end+1) = numVars(L) == 1;
L = chebop(@(x, u) u + x);
pass(end+1) = numVars(L) == 1;

L = chebop(@(x, u, v) u + v);
pass(end+1) = numVars(L) == 2;
L = chebop(@(x, u, v, w) u + v + w);
pass(end+1) = numVars(L) == 3;

L = chebop(@(x, u) u{1} + u{2});
pass(end+1) = numVars(L) == 2;
L = chebop(@(x, u) u{1} + u{2} + u{3});
pass(end+1) = numVars(L) == 3;

end
