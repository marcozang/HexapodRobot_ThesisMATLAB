function [out] = bodyIK(X,Y,Z,Zrot,endpointX,endpointY,endpointZ,Xdisp,Ydisp,Mgb,Mter,Mtras,terrainfun)

%% Position Matrices

M01 = [1 0 0 (Xdisp) ; 0 -1 0 (Ydisp) ; 0 0 -1 0 ; 0 0 0 1];

rotzp = [cos(Zrot) -sin(Zrot) 0 0 ; sin(Zrot) cos(Zrot) 0 0 ; 0 0 1 0 ; 0 0 0 1];


%% Raising Leg Position

% # First Raising Possibility

Gpos = Mter*Mgb*M01*(rotzp*[X + endpointX ; Y + endpointY ; endpointZ + Z ; 1]);

Zter = terrainfun(Gpos(1),Gpos(2));
Zlift = -Z;

Greq = [Gpos(1) ; Gpos(2) ; Zter + Zlift ; 1];

% # Second Raising Possibility

% Gpos = Mter*Mgb*M01*(rotzp*[X + endpointX ; Y + endpointY ; endpointZ + Z ; 1]);
% 
% Zter = terrainfun(Gpos(1),Gpos(2));
% 
% if Z == 0
%     Greq = [Gpos(1) ; Gpos(2) ; Zter ; 1];
% else
%     Greq = Gpos;
% end

%% Finalizing the LegCS Position

Lreq = inv(Mtras*Mgb*M01)*Greq;

%% Output Definition

out.x = Lreq(1);
out.y = Lreq(2);
out.z = Lreq(3);

end