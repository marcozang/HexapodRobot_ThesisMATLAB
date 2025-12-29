function [out] = bodyMotionCalc(tmax,Q)

a = zeros(6,1);

%

dummy = rotm2eul(Q(1:3,1:3));

dispposx = Q(1,4);
dispposy = Q(2,4);
dispposz = Q(3,4);
disprotx = dummy(3);
disproty = dummy(2);
disprotz = dummy(1);

% Triangle velocity distribution is assumed

a(1) = dispposx/(tmax^2/4);
a(2) = dispposy/(tmax^2/4);
a(3) = dispposz/(tmax^2/4);
a(4) = disprotx/(tmax^2/4);
a(5) = disproty/(tmax^2/4);
a(6) = disprotz/(tmax^2/4);

%

out = @(t) a*(t <= tmax/2) - a*(t > tmax/2);

end
