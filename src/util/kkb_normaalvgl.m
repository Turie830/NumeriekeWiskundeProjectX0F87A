function p = kkb_normaalvgl(x, y, n)

x = double(x(:));
b = double(y(:));
A = x .^ (0:double(n));

G = A' * A;
rechterlid = A' * b;
R = chol(G);

% los R' * z = rechterlid op met voorwaartse substitutie
L = R';
z = zeros(size(rechterlid), 'like', rechterlid);
for i = 1:numel(z) % numel = aantal elementen
    z(i) = (rechterlid(i) - L(i, 1:i-1) * z(1:i-1)) / L(i, i);
end

% los R * c = z op met achterwaartse substitutie
c = asubst([R z]);
p = flipud(c).'; % flipud draait volgorde om en .' maakt er rijvector van
end
