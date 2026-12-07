function p = kkb_qr(x,y, n)
% Oplossen van stelsel met qr
% x is xpunten
% y is y punten
% en n is de graad
    
    % bouw A matrix van vergelijking waar de punten zijn ingevuld
    x = x(:);
    A = ones(numel(x), n + 1);
    
    for j = 1:n
        A(:, j) = x.^(n - j + 1);
    end
    
    [Q, R] = qr(A, 'econ');
    c = R \ (Q' * y(:));
    p = c.';
end
