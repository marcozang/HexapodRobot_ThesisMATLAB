function [out1,out2] = legMotionCalc(tmax,angles1,angles2)

%

for i = 1:6
    
    anglesdisp(3*(i-1) + 1,1) = angles2.(['theta' num2str(i)]) - angles1.(['theta' num2str(i)]);
    anglesdisp(3*(i-1) + 2,1) = angles2.(['phi' num2str(i)]) - angles1.(['phi' num2str(i)]);
    anglesdisp(3*(i-1) + 3,1) = angles2.(['psi' num2str(i)]) - angles1.(['psi' num2str(i)]);
    
end

% Triangle velocity distribution is assumed

a = anglesdisp/(tmax^2/4);

%

out2 = @(t) a*(t <= tmax/2) - a*(t > tmax/2);
out1 = @(t) (a*t)*(t <= tmax/2) + (a*tmax - a*t)*(t > tmax/2);

end
