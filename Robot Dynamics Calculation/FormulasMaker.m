%%% This script generates the Formulas used in the dynamic algorithm

%% Kinetic Energy Part

dynamics.fun.Jplat = matlabFunction(Jplat);
dynamics.fun.Jjointc = matlabFunction(Jjointc);
dynamics.fun.Jjointf = matlabFunction(Jjointf);
dynamics.fun.Jjointt = matlabFunction(Jjointt);
dynamics.fun.Jcoxa = matlabFunction(Jcoxa);
dynamics.fun.Jfemur = matlabFunction(Jfemur);
dynamics.fun.Jtibia = matlabFunction(Jtibia);
dynamics.fun.A = matlabFunction(A);
dynamics.fun.B = matlabFunction(B);

dynamics.fun.dJplatdth = matlabFunction(dJplatdth);
dynamics.fun.dJplatdphi = matlabFunction(dJplatdphi);
dynamics.fun.dJplatdpsi = matlabFunction(dJplatdpsi);
dynamics.fun.dJplatdposx = matlabFunction(dJplatdposx);
dynamics.fun.dJplatdposy = matlabFunction(dJplatdposy);
dynamics.fun.dJplatdposz = matlabFunction(dJplatdposz);
dynamics.fun.dJplatdrotx = matlabFunction(dJplatdrotx);
dynamics.fun.dJplatdroty = matlabFunction(dJplatdroty);
dynamics.fun.dJplatdrotz = matlabFunction(dJplatdrotz);

dynamics.fun.dJjointcdth = matlabFunction(dJjointcdth);
dynamics.fun.dJjointcdphi = matlabFunction(dJjointcdphi);
dynamics.fun.dJjointcdpsi = matlabFunction(dJjointcdpsi);
dynamics.fun.dJjointcdposx = matlabFunction(dJjointcdposx);
dynamics.fun.dJjointcdposy = matlabFunction(dJjointcdposy);
dynamics.fun.dJjointcdposz = matlabFunction(dJjointcdposz);
dynamics.fun.dJjointcdrotx = matlabFunction(dJjointcdrotx);
dynamics.fun.dJjointcdroty = matlabFunction(dJjointcdroty);
dynamics.fun.dJjointcdrotz = matlabFunction(dJjointcdrotz);

dynamics.fun.dJjointfdth = matlabFunction(dJjointfdth);
dynamics.fun.dJjointfdphi = matlabFunction(dJjointfdphi);
dynamics.fun.dJjointfdpsi = matlabFunction(dJjointfdpsi);
dynamics.fun.dJjointfdposx = matlabFunction(dJjointfdposx);
dynamics.fun.dJjointfdposy = matlabFunction(dJjointfdposy);
dynamics.fun.dJjointfdposz = matlabFunction(dJjointfdposz);
dynamics.fun.dJjointfdrotx = matlabFunction(dJjointfdrotx);
dynamics.fun.dJjointfdroty = matlabFunction(dJjointfdroty);
dynamics.fun.dJjointfdrotz = matlabFunction(dJjointfdrotz);

dynamics.fun.dJjointtdth = matlabFunction(dJjointtdth);
dynamics.fun.dJjointtdphi = matlabFunction(dJjointtdphi);
dynamics.fun.dJjointtdpsi = matlabFunction(dJjointtdpsi);
dynamics.fun.dJjointtdposx = matlabFunction(dJjointtdposx);
dynamics.fun.dJjointtdposy = matlabFunction(dJjointtdposy);
dynamics.fun.dJjointtdposz = matlabFunction(dJjointtdposz);
dynamics.fun.dJjointtdrotx = matlabFunction(dJjointtdrotx);
dynamics.fun.dJjointtdroty = matlabFunction(dJjointtdroty);
dynamics.fun.dJjointtdrotz = matlabFunction(dJjointtdrotz);

dynamics.fun.dJcoxadth = matlabFunction(dJcoxadth);
dynamics.fun.dJcoxadphi = matlabFunction(dJcoxadphi);
dynamics.fun.dJcoxadpsi = matlabFunction(dJcoxadpsi);
dynamics.fun.dJcoxadposx = matlabFunction(dJcoxadposx);
dynamics.fun.dJcoxadposy = matlabFunction(dJcoxadposy);
dynamics.fun.dJcoxadposz = matlabFunction(dJcoxadposz);
dynamics.fun.dJcoxadrotx = matlabFunction(dJcoxadrotx);
dynamics.fun.dJcoxadroty = matlabFunction(dJcoxadroty);
dynamics.fun.dJcoxadrotz = matlabFunction(dJcoxadrotz);

dynamics.fun.dJfemurdth = matlabFunction(dJfemurdth);
dynamics.fun.dJfemurdphi = matlabFunction(dJfemurdphi);
dynamics.fun.dJfemurdpsi = matlabFunction(dJfemurdpsi);
dynamics.fun.dJfemurdposx = matlabFunction(dJfemurdposx);
dynamics.fun.dJfemurdposy = matlabFunction(dJfemurdposy);
dynamics.fun.dJfemurdposz = matlabFunction(dJfemurdposz);
dynamics.fun.dJfemurdrotx = matlabFunction(dJfemurdrotx);
dynamics.fun.dJfemurdroty = matlabFunction(dJfemurdroty);
dynamics.fun.dJfemurdrotz = matlabFunction(dJfemurdrotz);

dynamics.fun.dJtibiadth = matlabFunction(dJtibiadth);
dynamics.fun.dJtibiadphi = matlabFunction(dJtibiadphi);
dynamics.fun.dJtibiadpsi = matlabFunction(dJtibiadpsi);
dynamics.fun.dJtibiadposx = matlabFunction(dJtibiadposx);
dynamics.fun.dJtibiadposy = matlabFunction(dJtibiadposy);
dynamics.fun.dJtibiadposz = matlabFunction(dJtibiadposz);
dynamics.fun.dJtibiadrotx = matlabFunction(dJtibiadrotx);
dynamics.fun.dJtibiadroty = matlabFunction(dJtibiadroty);
dynamics.fun.dJtibiadrotz = matlabFunction(dJtibiadrotz);

dynamics.fun.dAdth = matlabFunction(dAdth);
dynamics.fun.dAdphi = matlabFunction(dAdphi);
dynamics.fun.dAdpsi = matlabFunction(dAdpsi);
dynamics.fun.dAdposx = matlabFunction(dAdposx);
dynamics.fun.dAdposy = matlabFunction(dAdposy);
dynamics.fun.dAdposz = matlabFunction(dAdposz);
dynamics.fun.dAdrotx = matlabFunction(dAdrotx);
dynamics.fun.dAdroty = matlabFunction(dAdroty);
dynamics.fun.dAdrotz = matlabFunction(dAdrotz);

dynamics.fun.dBdth = matlabFunction(dBdth);
dynamics.fun.dBdphi = matlabFunction(dBdphi);
dynamics.fun.dBdpsi = matlabFunction(dBdpsi);
dynamics.fun.dBdposx = matlabFunction(dBdposx);
dynamics.fun.dBdposy = matlabFunction(dBdposy);
dynamics.fun.dBdposz = matlabFunction(dBdposz);
dynamics.fun.dBdrotx = matlabFunction(dBdrotx);
dynamics.fun.dBdroty = matlabFunction(dBdroty);
dynamics.fun.dBdrotz = matlabFunction(dBdrotz);

%% Potential Energy Part

% dynamics.fun.dGplatdqa = matlabFunction(dGplatdqa);
dynamics.fun.dGcoxadqa = matlabFunction(dGcoxadqa);
dynamics.fun.dGfemurdqa = matlabFunction(dGfemurdqa);
dynamics.fun.dGtibiadqa = matlabFunction(dGtibiadqa);
dynamics.fun.dGplatdqd = matlabFunction(dGplatdqd);
dynamics.fun.dGcoxadqd = matlabFunction(dGcoxadqd);
dynamics.fun.dGfemurdqd = matlabFunction(dGfemurdqd);
dynamics.fun.dGtibiadqd = matlabFunction(dGtibiadqd);

%% Generating the Result

save('Formulas','dynamics');
clear
