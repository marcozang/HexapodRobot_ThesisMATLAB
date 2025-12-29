
syms bodyRotZ bodyRotX bodyRotY bodyPosX bodyPosY bodyPosZ initialZ

rotzbody = [cos(bodyRotZ) -sin(bodyRotZ) 0 0 ; sin(bodyRotZ) cos(bodyRotZ) 0 0 ; 0 0 1 0 ; 0 0 0 1];
rotybody = [cos(bodyRotY) 0 sin(bodyRotY) 0 ; 0 1 0 0 ; -sin(bodyRotY) 0 cos(bodyRotY) 0 ; 0 0 0 1];
rotxbody = [1 0 0 0 ; 0 cos(bodyRotX) -sin(bodyRotX) 0 ; 0 sin(bodyRotX) cos(bodyRotX) 0 ; 0 0 0 1];
movbody = [1 0 0 bodyPosX ; 0 1 0 bodyPosY ; 0 0 1 (bodyPosZ+initialZ) ; 0 0 0 1];

Mbody = movbody*rotzbody*rotybody*rotxbody;
Rbody = Mbody(1:3,1:3);

Mbodyang = horzcat((rotxbody).'*[1 0 0 0]',(rotybody*rotxbody).'*[0 1 0 0]',(rotzbody*rotybody*rotxbody).'*[0 0 1 0]');

Rbodyang = Mbodyang(1:3,1:3);

Mbodylin = (rotzbody*rotybody*rotxbody).';
Rbodylin = Mbodylin(1:3,1:3);

syms epsilon theta phi psi x y z lc lf lt

M0 = Mbody*[1 0 0 x ; 0 1 0 y ; 0 0 1 z ; 0 0 0 1];

Q1 = [cos(theta+epsilon) -sin(theta+epsilon) 0 0 ; sin(theta+epsilon) cos(theta+epsilon) 0 0 ; 0 0 1 0 ; 0 0 0 1];
M1 = [1 0 0 lc ; 0 1 0 0 ; 0 0 1 0 ; 0 0 0 1];
Q2 = [cos(phi) 0 sin(phi) 0 ; 0 1 0 0 ; -sin(phi) 0 cos(phi) 0 ; 0 0 0 1];
M2 = [1 0 0 lf ; 0 1 0 0 ; 0 0 1 0 ; 0 0 0 1];
Q3 = [cos(psi) 0 sin(psi) 0 ; 0 1 0 0 ; -sin(psi) 0 cos(psi) 0 ; 0 0 0 1];
M3 = [1 0 0 lt ; 0 1 0 0 ; 0 0 1 0 ; 0 0 0 1];

M.jpos = M0;
M.coxa = M0*Q1*M1;
M.femur = M0*Q1*M1*Q2*M2;
M.tibia = M0*Q1*M1*Q2*M2*Q3*M3;
M.coxaA = M0*Q1;
M.femurA = M0*Q1*M1*Q2;
M.tibiaA = M0*Q1*M1*Q2*M2*Q3;

R.coxa = M.coxa(1:3,1:3);
R.femur = M.femur(1:3,1:3);
R.tibia = M.tibia(1:3,1:3);

Tv.center = Mbody*[0 ; 0 ; 0 ; 1];
Tv.jpos = M.jpos*[0 ; 0 ; 0 ; 1];
Tv.coxa = M.coxa*[0 ; 0 ; 0 ; 1];
Tv.femur = M.femur*[0 ; 0 ; 0 ; 1];
Tv.tibia = M.tibia*[0 ; 0 ; 0 ; 1];

R1 = Tv.tibia - Tv.center;
R2 = Tv.tibia - Tv.jpos;
R3 = Tv.tibia - Tv.coxa;
R4 = Tv.tibia - Tv.femur;

Rj = Tv.jpos - Tv.center;
Rc = Tv.coxa - Tv.jpos;
Rf = Tv.femur - Tv.coxa;
Rt = Tv.tibia - Tv.tibia;

Acoxa = M.coxaA*[0 0 1 0]';
Afemur = M.femurA*[0 1 0 0]';
Atibia = M.tibiaA*[0 1 0 0]';

Acoxa = Acoxa(1:3);
Afemur = Afemur(1:3);
Atibia = Atibia(1:3);

% h = [diag(ones(1,3)) -cross(R1) -cross(R2)*Acoxa -cross(R3)*Afemur -cross(R4)*Atibia];
% 
% syms xp yp zp omx omy omz thp phip psip
% 
% q = [xp ; yp ; zp ; omx ; omy ; omz ; thp ; phip ; psip];

%%

A = [diag(ones(1,3)) -cross(R1)]*[diag(ones(1,3)) zeros(3) ; zeros(3) Rbody*Rbodyang];
B = [-cross(R2)*Acoxa -cross(R3)*Afemur -cross(R4)*Atibia];

% qd = [xp ; yp ; zp ; omx ; omy ; omz];
% qa = [thp ; phip ; psip];

Jinv = -inv(B)*A;

%%

dAdth = diff(A,theta);
dAdphi = diff(A,phi);
dAdpsi = diff(A,psi);
dAdposx = diff(A,bodyPosX);
dAdposy = diff(A,bodyPosY);
dAdposz = diff(A,bodyPosZ);
dAdrotx = diff(A,bodyRotX);
dAdroty = diff(A,bodyRotY);
dAdrotz = diff(A,bodyRotZ);

dBdth = diff(B,theta);
dBdphi = diff(B,phi);
dBdpsi = diff(B,psi);
dBdposx = diff(B,bodyPosX);
dBdposy = diff(B,bodyPosY);
dBdposz = diff(B,bodyPosZ);
dBdrotx = diff(B,bodyRotX);
dBdroty = diff(B,bodyRotY);
dBdrotz = diff(B,bodyRotZ);

%%

Jplat = [Rbodylin zeros(3) ; zeros(3) Rbodyang];

%

Jjointc = [R.coxa.' zeros(3) ; zeros(3) R.coxa.']*[diag(ones(1,3)) -cross(Rj) ; zeros(3) diag(ones(1,3))]*[diag(ones(1,3)) zeros(3) ; zeros(3) Rbody'*Rbodyang];
Jjointf = [R.femur.' zeros(3) ; zeros(3) R.femur.']*[diag(ones(1,3)) -cross(Rj+Rc) ; zeros(3) diag(ones(1,3))]*[diag(ones(1,3)) zeros(3) ; zeros(3) Rbody'*Rbodyang];
Jjointt = [R.tibia.' zeros(3) ; zeros(3) R.tibia.']*[diag(ones(1,3)) -cross(Rj+Rc+Rf) ; zeros(3) diag(ones(1,3))]*[diag(ones(1,3)) zeros(3) ; zeros(3) Rbody'*Rbodyang];

%

Jcoxa = [R.coxa.' zeros(3) ; zeros(3) R.coxa.']*[zeros(3,1) zeros(3,1) zeros(3,1) ;
    Acoxa zeros(3,1) zeros(3,1)];

Jfemur = [R.femur.' zeros(3) ; zeros(3) R.femur.']*[-cross(Rc)*Acoxa zeros(3,1) zeros(3,1) ;
    Acoxa Afemur zeros(3,1)];

Jtibia = [R.tibia.' zeros(3) ; zeros(3) R.tibia.']*[-cross(Rc+Rf)*Acoxa -cross(Rf)*Afemur zeros(3,1) ;
    Acoxa Afemur Atibia];

%%

dJcoxadth = diff(Jcoxa,theta);
dJcoxadphi = diff(Jcoxa,phi);
dJcoxadpsi = diff(Jcoxa,psi);
dJcoxadposx = diff(Jcoxa,bodyPosX);
dJcoxadposy = diff(Jcoxa,bodyPosY);
dJcoxadposz = diff(Jcoxa,bodyPosZ);
dJcoxadrotx = diff(Jcoxa,bodyRotX);
dJcoxadroty = diff(Jcoxa,bodyRotY);
dJcoxadrotz = diff(Jcoxa,bodyRotZ);

dJfemurdth = diff(Jfemur,theta);
dJfemurdphi = diff(Jfemur,phi);
dJfemurdpsi = diff(Jfemur,psi);
dJfemurdposx = diff(Jfemur,bodyPosX);
dJfemurdposy = diff(Jfemur,bodyPosY);
dJfemurdposz = diff(Jfemur,bodyPosZ);
dJfemurdrotx = diff(Jfemur,bodyRotX);
dJfemurdroty = diff(Jfemur,bodyRotY);
dJfemurdrotz = diff(Jfemur,bodyRotZ);

dJtibiadth = diff(Jtibia,theta);
dJtibiadphi = diff(Jtibia,phi);
dJtibiadpsi = diff(Jtibia,psi);
dJtibiadposx = diff(Jtibia,bodyPosX);
dJtibiadposy = diff(Jtibia,bodyPosY);
dJtibiadposz = diff(Jtibia,bodyPosZ);
dJtibiadrotx = diff(Jtibia,bodyRotX);
dJtibiadroty = diff(Jtibia,bodyRotY);
dJtibiadrotz = diff(Jtibia,bodyRotZ);

dJplatdth = diff(Jplat,theta);
dJplatdphi = diff(Jplat,phi);
dJplatdpsi = diff(Jplat,psi);
dJplatdposx = diff(Jplat,bodyPosX);
dJplatdposy = diff(Jplat,bodyPosY);
dJplatdposz = diff(Jplat,bodyPosZ);
dJplatdrotx = diff(Jplat,bodyRotX);
dJplatdroty = diff(Jplat,bodyRotY);
dJplatdrotz = diff(Jplat,bodyRotZ);

dJjointcdth = diff(Jjointc,theta);
dJjointcdphi = diff(Jjointc,phi);
dJjointcdpsi = diff(Jjointc,psi);
dJjointcdposx = diff(Jjointc,bodyPosX);
dJjointcdposy = diff(Jjointc,bodyPosY);
dJjointcdposz = diff(Jjointc,bodyPosZ);
dJjointcdrotx = diff(Jjointc,bodyRotX);
dJjointcdroty = diff(Jjointc,bodyRotY);
dJjointcdrotz = diff(Jjointc,bodyRotZ);

dJjointfdth = diff(Jjointf,theta);
dJjointfdphi = diff(Jjointf,phi);
dJjointfdpsi = diff(Jjointf,psi);
dJjointfdposx = diff(Jjointf,bodyPosX);
dJjointfdposy = diff(Jjointf,bodyPosY);
dJjointfdposz = diff(Jjointf,bodyPosZ);
dJjointfdrotx = diff(Jjointf,bodyRotX);
dJjointfdroty = diff(Jjointf,bodyRotY);
dJjointfdrotz = diff(Jjointf,bodyRotZ);

dJjointtdth = diff(Jjointt,theta);
dJjointtdphi = diff(Jjointt,phi);
dJjointtdpsi = diff(Jjointt,psi);
dJjointtdposx = diff(Jjointt,bodyPosX);
dJjointtdposy = diff(Jjointt,bodyPosY);
dJjointtdposz = diff(Jjointt,bodyPosZ);
dJjointtdrotx = diff(Jjointt,bodyRotX);
dJjointtdroty = diff(Jjointt,bodyRotY);
dJjointtdrotz = diff(Jjointt,bodyRotZ);

%%

g = 1e3*[0 0 -9.81]'; %[mm/s^2]

Uplat = -[g' 0]*Mbody;
Ucoxa = -[g' 0]*M.coxaA;
Ufemur = -[g' 0]*M.femurA;
Utibia = -[g' 0]*M.tibiaA;

dUplatdth = diff(Uplat,theta);
dUplatdphi = diff(Uplat,phi);
dUplatdpsi = diff(Uplat,psi);
dUplatdposx = diff(Uplat,bodyPosX);
dUplatdposy = diff(Uplat,bodyPosY);
dUplatdposz = diff(Uplat,bodyPosZ);
dUplatdrotx = diff(Uplat,bodyRotX);
dUplatdroty = diff(Uplat,bodyRotY);
dUplatdrotz = diff(Uplat,bodyRotZ);

dUcoxadth = diff(Ucoxa,theta);
dUcoxadphi = diff(Ucoxa,phi);
dUcoxadpsi = diff(Ucoxa,psi);
dUcoxadposx = diff(Ucoxa,bodyPosX);
dUcoxadposy = diff(Ucoxa,bodyPosY);
dUcoxadposz = diff(Ucoxa,bodyPosZ);
dUcoxadrotx = diff(Ucoxa,bodyRotX);
dUcoxadroty = diff(Ucoxa,bodyRotY);
dUcoxadrotz = diff(Ucoxa,bodyRotZ);

dUfemurdth = diff(Ufemur,theta);
dUfemurdphi = diff(Ufemur,phi);
dUfemurdpsi = diff(Ufemur,psi);
dUfemurdposx = diff(Ufemur,bodyPosX);
dUfemurdposy = diff(Ufemur,bodyPosY);
dUfemurdposz = diff(Ufemur,bodyPosZ);
dUfemurdrotx = diff(Ufemur,bodyRotX);
dUfemurdroty = diff(Ufemur,bodyRotY);
dUfemurdrotz = diff(Ufemur,bodyRotZ);

dUtibiadth = diff(Utibia,theta);
dUtibiadphi = diff(Utibia,phi);
dUtibiadpsi = diff(Utibia,psi);
dUtibiadposx = diff(Utibia,bodyPosX);
dUtibiadposy = diff(Utibia,bodyPosY);
dUtibiadposz = diff(Utibia,bodyPosZ);
dUtibiadrotx = diff(Utibia,bodyRotX);
dUtibiadroty = diff(Utibia,bodyRotY);
dUtibiadrotz = diff(Utibia,bodyRotZ);

%

dGplatdqd = [dUplatdposx ;
    dUplatdposy ;
    dUplatdposz ;
    dUplatdrotx ;
    dUplatdroty ;
    dUplatdrotz];

dGcoxadqa = [dUcoxadth ;
    dUcoxadphi ;
    dUcoxadpsi];

dGcoxadqd = [dUcoxadposx ;
    dUcoxadposy ;
    dUcoxadposz ;
    dUcoxadrotx ;
    dUcoxadroty ;
    dUcoxadrotz];

dGfemurdqa = [dUfemurdth ;
    dUfemurdphi ;
    dUfemurdpsi];

dGfemurdqd = [dUfemurdposx ;
    dUfemurdposy ;
    dUfemurdposz ;
    dUfemurdrotx ;
    dUfemurdroty ;
    dUfemurdrotz];

dGtibiadqa = [dUtibiadth ;
    dUtibiadphi ;
    dUtibiadpsi];

dGtibiadqd = [dUtibiadposx ;
    dUtibiadposy ;
    dUtibiadposz ;
    dUtibiadrotx ;
    dUtibiadroty ;
    dUtibiadrotz];
