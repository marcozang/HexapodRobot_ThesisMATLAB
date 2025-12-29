function[out] = TerrainCompensation2(globalCS,bodyCS,M,terrain)

terrainfun = terrain.fun;
dztdx = terrain.dfundx;
dztdy = terrain.dfundy;

%% Defining Data

Mrotonly = [M(1:3,1:3) zeros(3,1) ; zeros(1,3) 1];

T = M*[0 ; 0 ; 0 ; 1];

%% Gathering Data

x1 = bodyCS.posits.pos1(1);
x2 = bodyCS.posits.pos2(1);
x3 = bodyCS.posits.pos3(1);
x4 = bodyCS.posits.pos4(1);
x5 = bodyCS.posits.pos5(1);
x6 = bodyCS.posits.pos6(1);

y1 = bodyCS.posits.pos1(2);
y2 = bodyCS.posits.pos2(2);
y3 = bodyCS.posits.pos3(2);
y4 = bodyCS.posits.pos4(2);
y5 = bodyCS.posits.pos5(2);
y6 = bodyCS.posits.pos6(2);

z1 = bodyCS.posits.pos1(3);
z2 = bodyCS.posits.pos2(3);
z3 = bodyCS.posits.pos3(3);
z4 = bodyCS.posits.pos4(3);
z5 = bodyCS.posits.pos5(3);
z6 = bodyCS.posits.pos6(3);

%% Lagrange Multipliers Method

% Rotation Equations

x1rotp = @(x) x1*cos(x(2)) + z1*cos(x(3))*sin(x(2)) + y1*sin(x(3))*sin(x(2));
x2rotp = @(x) x2*cos(x(2)) + z2*cos(x(3))*sin(x(2)) + y2*sin(x(3))*sin(x(2));
x3rotp = @(x) x3*cos(x(2)) + z3*cos(x(3))*sin(x(2)) + y3*sin(x(3))*sin(x(2));
x4rotp = @(x) x4*cos(x(2)) + z4*cos(x(3))*sin(x(2)) + y4*sin(x(3))*sin(x(2));
x5rotp = @(x) x5*cos(x(2)) + z5*cos(x(3))*sin(x(2)) + y5*sin(x(3))*sin(x(2));
x6rotp = @(x) x6*cos(x(2)) + z6*cos(x(3))*sin(x(2)) + y6*sin(x(3))*sin(x(2));

dx1rotpdb = @(x) -x1*sin(x(2)) + z1*cos(x(3))*cos(x(2)) + y1*sin(x(3))*cos(x(2));
dx2rotpdb = @(x) -x2*sin(x(2)) + z2*cos(x(3))*cos(x(2)) + y2*sin(x(3))*cos(x(2));
dx3rotpdb = @(x) -x3*sin(x(2)) + z3*cos(x(3))*cos(x(2)) + y3*sin(x(3))*cos(x(2));
dx4rotpdb = @(x) -x4*sin(x(2)) + z4*cos(x(3))*cos(x(2)) + y4*sin(x(3))*cos(x(2));
dx5rotpdb = @(x) -x5*sin(x(2)) + z5*cos(x(3))*cos(x(2)) + y5*sin(x(3))*cos(x(2));
dx6rotpdb = @(x) -x6*sin(x(2)) + z6*cos(x(3))*cos(x(2)) + y6*sin(x(3))*cos(x(2));

dx1rotpdc = @(x) -z1*sin(x(3))*sin(x(2)) + y1*cos(x(3))*sin(x(2));
dx2rotpdc = @(x) -z2*sin(x(3))*sin(x(2)) + y2*cos(x(3))*sin(x(2));
dx3rotpdc = @(x) -z3*sin(x(3))*sin(x(2)) + y3*cos(x(3))*sin(x(2));
dx4rotpdc = @(x) -z4*sin(x(3))*sin(x(2)) + y4*cos(x(3))*sin(x(2));
dx5rotpdc = @(x) -z5*sin(x(3))*sin(x(2)) + y5*cos(x(3))*sin(x(2));
dx6rotpdc = @(x) -z6*sin(x(3))*sin(x(2)) + y6*cos(x(3))*sin(x(2));

y1rotp = @(x) y1*cos(x(3)) - z1*sin(x(3));
y2rotp = @(x) y2*cos(x(3)) - z2*sin(x(3));
y3rotp = @(x) y3*cos(x(3)) - z3*sin(x(3));
y4rotp = @(x) y4*cos(x(3)) - z4*sin(x(3));
y5rotp = @(x) y5*cos(x(3)) - z5*sin(x(3));
y6rotp = @(x) y6*cos(x(3)) - z6*sin(x(3));

dy1rotpdb = @(x) 0;
dy2rotpdb = @(x) 0;
dy3rotpdb = @(x) 0;
dy4rotpdb = @(x) 0;
dy5rotpdb = @(x) 0;
dy6rotpdb = @(x) 0;

dy1rotpdc = @(x) -y1*sin(x(3)) - z1*cos(x(3));
dy2rotpdc = @(x) -y2*sin(x(3)) - z2*cos(x(3));
dy3rotpdc = @(x) -y3*sin(x(3)) - z3*cos(x(3));
dy4rotpdc = @(x) -y4*sin(x(3)) - z4*cos(x(3));
dy5rotpdc = @(x) -y5*sin(x(3)) - z5*cos(x(3));
dy6rotpdc = @(x) -y6*sin(x(3)) - z6*cos(x(3));

z1rotp = @(x) x(1) - x1*sin(x(2)) + z1*cos(x(3))*cos(x(2)) + y1*cos(x(2))*sin(x(3));
z2rotp = @(x) x(1) - x2*sin(x(2)) + z2*cos(x(3))*cos(x(2)) + y2*cos(x(2))*sin(x(3));
z3rotp = @(x) x(1) - x3*sin(x(2)) + z3*cos(x(3))*cos(x(2)) + y3*cos(x(2))*sin(x(3));
z4rotp = @(x) x(1) - x4*sin(x(2)) + z4*cos(x(3))*cos(x(2)) + y4*cos(x(2))*sin(x(3));
z5rotp = @(x) x(1) - x5*sin(x(2)) + z5*cos(x(3))*cos(x(2)) + y5*cos(x(2))*sin(x(3));
z6rotp = @(x) x(1) - x6*sin(x(2)) + z6*cos(x(3))*cos(x(2)) + y6*cos(x(2))*sin(x(3));

x1rot = @(x) [1 0 0 0]*Mrotonly*[x1rotp(x) ; y1rotp(x) ; z1rotp(x) ; 1];
y1rot = @(x) [0 1 0 0]*Mrotonly*[x1rotp(x) ; y1rotp(x) ; z1rotp(x) ; 1];
z1rot = @(x) [0 0 1 0]*Mrotonly*[x1rotp(x) ; y1rotp(x) ; z1rotp(x) ; 1];

dx1rotdb = @(x) [1 0 0 0]*Mrotonly*[dx1rotpdb(x) ; dy1rotpdb(x) ; 0 ; 1];
dy1rotdb = @(x) [0 1 0 0]*Mrotonly*[dx1rotpdb(x) ; dy1rotpdb(x) ; 0 ; 1];

dx1rotdc = @(x) [1 0 0 0]*Mrotonly*[dx1rotpdc(x) ; dy1rotpdc(x) ; 0 ; 1];
dy1rotdc = @(x) [0 1 0 0]*Mrotonly*[dx1rotpdc(x) ; dy1rotpdc(x) ; 0 ; 1];

x2rot = @(x) [1 0 0 0]*Mrotonly*[x2rotp(x) ; y2rotp(x) ; z2rotp(x) ; 1];
y2rot = @(x) [0 1 0 0]*Mrotonly*[x2rotp(x) ; y2rotp(x) ; z2rotp(x) ; 1];
z2rot = @(x) [0 0 1 0]*Mrotonly*[x2rotp(x) ; y2rotp(x) ; z2rotp(x) ; 1];

dx2rotdb = @(x) [1 0 0 0]*Mrotonly*[dx2rotpdb(x) ; dy2rotpdb(x) ; 0 ; 1];
dy2rotdb = @(x) [0 1 0 0]*Mrotonly*[dx2rotpdb(x) ; dy2rotpdb(x) ; 0 ; 1];

dx2rotdc = @(x) [1 0 0 0]*Mrotonly*[dx2rotpdc(x) ; dy2rotpdc(x) ; 0 ; 1];
dy2rotdc = @(x) [0 1 0 0]*Mrotonly*[dx2rotpdc(x) ; dy2rotpdc(x) ; 0 ; 1];

x3rot = @(x) [1 0 0 0]*Mrotonly*[x3rotp(x) ; y3rotp(x) ; z3rotp(x) ; 1];
y3rot = @(x) [0 1 0 0]*Mrotonly*[x3rotp(x) ; y3rotp(x) ; z3rotp(x) ; 1];
z3rot = @(x) [0 0 1 0]*Mrotonly*[x3rotp(x) ; y3rotp(x) ; z3rotp(x) ; 1];

dx3rotdb = @(x) [1 0 0 0]*Mrotonly*[dx3rotpdb(x) ; dy3rotpdb(x) ; 0 ; 1];
dy3rotdb = @(x) [0 1 0 0]*Mrotonly*[dx3rotpdb(x) ; dy3rotpdb(x) ; 0 ; 1];

dx3rotdc = @(x) [1 0 0 0]*Mrotonly*[dx3rotpdc(x) ; dy3rotpdc(x) ; 0 ; 1];
dy3rotdc = @(x) [0 1 0 0]*Mrotonly*[dx3rotpdc(x) ; dy3rotpdc(x) ; 0 ; 1];

x4rot = @(x) [1 0 0 0]*Mrotonly*[x4rotp(x) ; y4rotp(x) ; z4rotp(x) ; 1];
y4rot = @(x) [0 1 0 0]*Mrotonly*[x4rotp(x) ; y4rotp(x) ; z4rotp(x) ; 1];
z4rot = @(x) [0 0 1 0]*Mrotonly*[x4rotp(x) ; y4rotp(x) ; z4rotp(x) ; 1];

dx4rotdb = @(x) [1 0 0 0]*Mrotonly*[dx4rotpdb(x) ; dy4rotpdb(x) ; 0 ; 1];
dy4rotdb = @(x) [0 1 0 0]*Mrotonly*[dx4rotpdb(x) ; dy4rotpdb(x) ; 0 ; 1];

dx4rotdc = @(x) [1 0 0 0]*Mrotonly*[dx4rotpdc(x) ; dy4rotpdc(x) ; 0 ; 1];
dy4rotdc = @(x) [0 1 0 0]*Mrotonly*[dx4rotpdc(x) ; dy4rotpdc(x) ; 0 ; 1];

x5rot = @(x) [1 0 0 0]*Mrotonly*[x5rotp(x) ; y5rotp(x) ; z5rotp(x) ; 1];
y5rot = @(x) [0 1 0 0]*Mrotonly*[x5rotp(x) ; y5rotp(x) ; z5rotp(x) ; 1];
z5rot = @(x) [0 0 1 0]*Mrotonly*[x5rotp(x) ; y5rotp(x) ; z5rotp(x) ; 1];

dx5rotdb = @(x) [1 0 0 0]*Mrotonly*[dx5rotpdb(x) ; dy5rotpdb(x) ; 0 ; 1];
dy5rotdb = @(x) [0 1 0 0]*Mrotonly*[dx5rotpdb(x) ; dy5rotpdb(x) ; 0 ; 1];

dx5rotdc = @(x) [1 0 0 0]*Mrotonly*[dx5rotpdc(x) ; dy5rotpdc(x) ; 0 ; 1];
dy5rotdc = @(x) [0 1 0 0]*Mrotonly*[dx5rotpdc(x) ; dy5rotpdc(x) ; 0 ; 1];

x6rot = @(x) [1 0 0 0]*Mrotonly*[x6rotp(x) ; y6rotp(x) ; z6rotp(x) ; 1];
y6rot = @(x) [0 1 0 0]*Mrotonly*[x6rotp(x) ; y6rotp(x) ; z6rotp(x) ; 1];
z6rot = @(x) [0 0 1 0]*Mrotonly*[x6rotp(x) ; y6rotp(x) ; z6rotp(x) ; 1];

dx6rotdb = @(x) [1 0 0 0]*Mrotonly*[dx6rotpdb(x) ; dy6rotpdb(x) ; 0 ; 1];
dy6rotdb = @(x) [0 1 0 0]*Mrotonly*[dx6rotpdb(x) ; dy6rotpdb(x) ; 0 ; 1];

dx6rotdc = @(x) [1 0 0 0]*Mrotonly*[dx6rotpdc(x) ; dy6rotpdc(x) ; 0 ; 1];
dy6rotdc = @(x) [0 1 0 0]*Mrotonly*[dx6rotpdc(x) ; dy6rotpdc(x) ; 0 ; 1];

% Lagrangian System

par1 = @(x) z1rot(x) - (terrainfun(T(1) + x1rot(x),T(2) + y1rot(x)) + T(3));
par2 = @(x) z2rot(x) - (terrainfun(T(1) + x2rot(x),T(2) + y2rot(x)) + T(3));
par3 = @(x) z3rot(x) - (terrainfun(T(1) + x3rot(x),T(2) + y3rot(x)) + T(3));
par4 = @(x) z4rot(x) - (terrainfun(T(1) + x4rot(x),T(2) + y4rot(x)) + T(3));
par5 = @(x) z5rot(x) - (terrainfun(T(1) + x5rot(x),T(2) + y5rot(x)) + T(3));
par6 = @(x) z6rot(x) - (terrainfun(T(1) + x6rot(x),T(2) + y6rot(x)) + T(3));

system = @(x) [2*par1(x) + 2*par2(x) + 2*par3(x) + 2*par4(x) + 2*par5(x) + 2*par6(x) ;
        2*par1(x)*(-x1*cos(x(2)) - z1*cos(x(3))*sin(x(2)) - y1*sin(x(2))*sin(x(3)) - dztdx(T(1)+x1rot(x),T(2)+y1rot(x))*dx1rotdb(x) - dztdy(T(1)+x1rot(x),T(2)+y1rot(x))*dy1rotdb(x)) + 2*par2(x)*(-x2*cos(x(2)) - z2*cos(x(3))*sin(x(2)) - y2*sin(x(2))*sin(x(3)) - dztdx(T(1)+x2rot(x),T(2)+y2rot(x))*dx2rotdb(x) - dztdy(T(1)+x2rot(x),T(2)+y2rot(x))*dy2rotdb(x)) + 2*par3(x)*(-x3*cos(x(2)) - z3*cos(x(3))*sin(x(2)) - y3*sin(x(2))*sin(x(3)) - dztdx(T(1)+x3rot(x),T(2)+y3rot(x))*dx3rotdb(x) - dztdy(T(1)+x3rot(x),T(2)+y3rot(x))*dy3rotdb(x)) + 2*par4(x)*(-x4*cos(x(2)) - z4*cos(x(3))*sin(x(2)) - y4*sin(x(2))*sin(x(3)) - dztdx(T(1)+x4rot(x),T(2)+y4rot(x))*dx4rotdb(x) - dztdy(T(1)+x4rot(x),T(2)+y4rot(x))*dy4rotdb(x)) + 2*par5(x)*(-x5*cos(x(2)) - z5*cos(x(3))*sin(x(2)) - y5*sin(x(2))*sin(x(3)) - dztdx(T(1)+x5rot(x),T(2)+y5rot(x))*dx5rotdb(x) - dztdy(T(1)+x5rot(x),T(2)+y5rot(x))*dy5rotdb(x)) + 2*par6(x)*(-x6*cos(x(2)) - z6*cos(x(3))*sin(x(2)) - y6*sin(x(2))*sin(x(3)) - dztdx(T(1)+x6rot(x),T(2)+y6rot(x))*dx6rotdb(x) - dztdy(T(1)+x6rot(x),T(2)+y6rot(x))*dy6rotdb(x)) ;
        2*par1(x)*(-z1*sin(x(3))*cos(x(2)) + y1*cos(x(2))*cos(x(3)) - dztdx(T(1)+x1rot(x),T(2)+y1rot(x))*dx1rotdc(x) - dztdy(T(1)+x1rot(x),T(2)+y1rot(x))*dy1rotdc(x)) + 2*par2(x)*(-z2*sin(x(3))*cos(x(2)) + y2*cos(x(2))*cos(x(3)) - dztdx(T(1)+x2rot(x),T(2)+y2rot(x))*dx2rotdc(x) - dztdy(T(1)+x2rot(x),T(2)+y2rot(x))*dy2rotdc(x)) + 2*par3(x)*(-z3*sin(x(3))*cos(x(2)) + y3*cos(x(2))*cos(x(3)) - dztdx(T(1)+x3rot(x),T(2)+y3rot(x))*dx3rotdc(x) - dztdy(T(1)+x3rot(x),T(2)+y3rot(x))*dy3rotdc(x)) + 2*par4(x)*(-z4*sin(x(3))*cos(x(2)) + y4*cos(x(2))*cos(x(3)) - dztdx(T(1)+x4rot(x),T(2)+y4rot(x))*dx4rotdc(x) - dztdy(T(1)+x4rot(x),T(2)+y4rot(x))*dy4rotdc(x)) + 2*par5(x)*(-z5*sin(x(3))*cos(x(2)) + y5*cos(x(2))*cos(x(3)) - dztdx(T(1)+x5rot(x),T(2)+y5rot(x))*dx5rotdc(x) - dztdy(T(1)+x5rot(x),T(2)+y5rot(x))*dy5rotdc(x)) + 2*par6(x)*(-z6*sin(x(3))*cos(x(2)) + y6*cos(x(2))*cos(x(3)) - dztdx(T(1)+x6rot(x),T(2)+y6rot(x))*dx6rotdc(x) - dztdy(T(1)+x6rot(x),T(2)+y6rot(x))*dy6rotdc(x))];

% fun = @(x) par1(x)^2 + par2(x)^2 + par3(x)^2 + par4(x)^2 + par5(x)^2 + par6(x)^2;
   
% # Solver

x0 = [terrainfun(T(1),T(2)) 0 0];

% # First Option

% options = optimoptions('fsolve','MaxIter',1e4,'MaxFunEvals',1e4,'Display','final');
% 
% estimation = fsolve(gradient,x0,options);

% # Second Option

x0 = x0' - 1;
xnew = x0 + 1;

% i = 1;

while (sum(abs((xnew-x0))) > 1e-2) && (i < 2000)
    
    x0 = xnew;
    
    direction = system(x0);
    
%     weight = fminunc(@(y)fun(x0-y*direction),1e-3)
    weight = 5e-5;
    
    xnew = x0 - weight*direction;

%     i = i + 1;
    
end

estimation = xnew;

%% Translation Matrix Formation

beta = estimation(2);
alpha = estimation(3);
bodyZ = estimation(1);

roty = [cos(beta) 0 sin(beta) 0 ;
        0 1 0 0 ;
        -sin(beta) 0 cos(beta) 0 ;
        0 0 0 1];

rotx = [1 0 0 0 ;
        0 cos(alpha) -sin(alpha) 0 ;
        0 sin(alpha) cos(alpha) 0 ;
        0 0 0 1];

tras = [1 0 0 0 ;
        0 1 0 0 ;
        0 0 1 bodyZ ;
        0 0 0 1];

Q = tras*roty*rotx;
% Q = tras;

out = globalCS.M_globalbody*Q/globalCS.M_globalbody;

end