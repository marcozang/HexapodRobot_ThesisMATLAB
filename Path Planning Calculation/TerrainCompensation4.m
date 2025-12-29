function[out] = TerrainCompensation4(globalCS,bodyCS,M,terrain)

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

x1r = [1 0 0 0]*Mrotonly*[x1 ; y1 ; z1 ; 1];
x2r = [1 0 0 0]*Mrotonly*[x2 ; y2 ; z2 ; 1];
x3r = [1 0 0 0]*Mrotonly*[x3 ; y3 ; z3 ; 1];
x4r = [1 0 0 0]*Mrotonly*[x4 ; y4 ; z4 ; 1];
x5r = [1 0 0 0]*Mrotonly*[x5 ; y5 ; z5 ; 1];
x6r = [1 0 0 0]*Mrotonly*[x6 ; y6 ; z6 ; 1];
y1r = [0 1 0 0]*Mrotonly*[x1 ; y1 ; z1 ; 1];
y2r = [0 1 0 0]*Mrotonly*[x2 ; y2 ; z2 ; 1];
y3r = [0 1 0 0]*Mrotonly*[x3 ; y3 ; z3 ; 1];
y4r = [0 1 0 0]*Mrotonly*[x4 ; y4 ; z4 ; 1];
y5r = [0 1 0 0]*Mrotonly*[x5 ; y5 ; z5 ; 1];
y6r = [0 1 0 0]*Mrotonly*[x6 ; y6 ; z6 ; 1];

%% Lagrange Multipliers Method

% Rotation Equations

x1rotp = @(x) x1*x(4) + z1*x(3)*x(2) + y1*x(5)*x(2);
x2rotp = @(x) x2*x(4) + z2*x(3)*x(2) + y2*x(5)*x(2);
x3rotp = @(x) x3*x(4) + z3*x(3)*x(2) + y3*x(5)*x(2);
x4rotp = @(x) x4*x(4) + z4*x(3)*x(2) + y4*x(5)*x(2);
x5rotp = @(x) x5*x(4) + z5*x(3)*x(2) + y5*x(5)*x(2);
x6rotp = @(x) x6*x(4) + z6*x(3)*x(2) + y6*x(5)*x(2);

dx1rotpdb = @(x) z1*x(3) + y1*x(5);
dx2rotpdb = @(x) z2*x(3) + y2*x(5);
dx3rotpdb = @(x) z3*x(3) + y3*x(5);
dx4rotpdb = @(x) z4*x(3) + y4*x(5);
dx5rotpdb = @(x) z5*x(3) + y5*x(5);
dx6rotpdb = @(x) z6*x(3) + y6*x(5);

dx1rotpdc = @(x) z1*x(2);
dx2rotpdc = @(x) z2*x(2);
dx3rotpdc = @(x) z3*x(2);
dx4rotpdc = @(x) z4*x(2);
dx5rotpdc = @(x) z5*x(2);
dx6rotpdc = @(x) z6*x(2);

dx1rotpdd = @(x) x1;
dx2rotpdd = @(x) x2;
dx3rotpdd = @(x) x3;
dx4rotpdd = @(x) x4;
dx5rotpdd = @(x) x5;
dx6rotpdd = @(x) x6;

dx1rotpde = @(x) y1*x(2);
dx2rotpde = @(x) y2*x(2);
dx3rotpde = @(x) y3*x(2);
dx4rotpde = @(x) y4*x(2);
dx5rotpde = @(x) y5*x(2);
dx6rotpde = @(x) y6*x(2);

y1rotp = @(x) y1*x(3) - z1*x(5);
y2rotp = @(x) y2*x(3) - z2*x(5);
y3rotp = @(x) y3*x(3) - z3*x(5);
y4rotp = @(x) y4*x(3) - z4*x(5);
y5rotp = @(x) y5*x(3) - z5*x(5);
y6rotp = @(x) y6*x(3) - z6*x(5);

dy1rotpdc = @(x) y1;
dy2rotpdc = @(x) y2;
dy3rotpdc = @(x) y3;
dy4rotpdc = @(x) y4;
dy5rotpdc = @(x) y5;
dy6rotpdc = @(x) y6;

dy1rotpde = @(x) -z1;
dy2rotpde = @(x) -z2;
dy3rotpde = @(x) -z3;
dy4rotpde = @(x) -z4;
dy5rotpde = @(x) -z5;
dy6rotpde = @(x) -z6;

z1rotp = @(x) x(1) - x1*x(2) + z1*x(3)*x(4) + y1*x(4)*x(5);
z2rotp = @(x) x(1) - x2*x(2) + z2*x(3)*x(4) + y2*x(4)*x(5);
z3rotp = @(x) x(1) - x3*x(2) + z3*x(3)*x(4) + y3*x(4)*x(5);
z4rotp = @(x) x(1) - x4*x(2) + z4*x(3)*x(4) + y4*x(4)*x(5);
z5rotp = @(x) x(1) - x5*x(2) + z5*x(3)*x(4) + y5*x(4)*x(5);
z6rotp = @(x) x(1) - x6*x(2) + z6*x(3)*x(4) + y6*x(4)*x(5);

x1rot = @(x) [1 0 0 0]*Mrotonly*[x1rotp(x) ; y1rotp(x) ; z1rotp(x) ; 1];
y1rot = @(x) [0 1 0 0]*Mrotonly*[x1rotp(x) ; y1rotp(x) ; z1rotp(x) ; 1];
z1rot = @(x) [0 0 1 0]*Mrotonly*[x1rotp(x) ; y1rotp(x) ; z1rotp(x) ; 1];

dx1rotdb = @(x) [1 0 0 0]*Mrotonly*[dx1rotpdb(x) ; 0 ; 0 ; 1];
dy1rotdb = @(x) [0 1 0 0]*Mrotonly*[dx1rotpdb(x) ; 0 ; 0 ; 1];

dx1rotdc = @(x) [1 0 0 0]*Mrotonly*[dx1rotpdc(x) ; dy1rotpdc(x) ; 0 ; 1];
dy1rotdc = @(x) [0 1 0 0]*Mrotonly*[dx1rotpdc(x) ; dy1rotpdc(x) ; 0 ; 1];

dx1rotdd = @(x) [1 0 0 0]*Mrotonly*[dx1rotpdd(x) ; 0 ; 0 ; 1];
dy1rotdd = @(x) [0 1 0 0]*Mrotonly*[dx1rotpdd(x) ; 0 ; 0 ; 1];

dx1rotde = @(x) [1 0 0 0]*Mrotonly*[dx1rotpde(x) ; dy1rotpde(x) ; 0 ; 1];
dy1rotde = @(x) [0 1 0 0]*Mrotonly*[dx1rotpde(x) ; dy1rotpde(x) ; 0 ; 1];

x2rot = @(x) [1 0 0 0]*Mrotonly*[x2rotp(x) ; y2rotp(x) ; z2rotp(x) ; 1];
y2rot = @(x) [0 1 0 0]*Mrotonly*[x2rotp(x) ; y2rotp(x) ; z2rotp(x) ; 1];
z2rot = @(x) [0 0 1 0]*Mrotonly*[x2rotp(x) ; y2rotp(x) ; z2rotp(x) ; 1];

dx2rotdb = @(x) [1 0 0 0]*Mrotonly*[dx2rotpdb(x) ; 0 ; 0 ; 1];
dy2rotdb = @(x) [0 1 0 0]*Mrotonly*[dx2rotpdb(x) ; 0 ; 0 ; 1];

dx2rotdc = @(x) [1 0 0 0]*Mrotonly*[dx2rotpdc(x) ; dy2rotpdc(x) ; 0 ; 1];
dy2rotdc = @(x) [0 1 0 0]*Mrotonly*[dx2rotpdc(x) ; dy2rotpdc(x) ; 0 ; 1];

dx2rotdd = @(x) [1 0 0 0]*Mrotonly*[dx2rotpdd(x) ; 0 ; 0 ; 1];
dy2rotdd = @(x) [0 1 0 0]*Mrotonly*[dx2rotpdd(x) ; 0 ; 0 ; 1];

dx2rotde = @(x) [1 0 0 0]*Mrotonly*[dx2rotpde(x) ; dy2rotpde(x) ; 0 ; 1];
dy2rotde = @(x) [0 1 0 0]*Mrotonly*[dx2rotpde(x) ; dy2rotpde(x) ; 0 ; 1];

x3rot = @(x) [1 0 0 0]*Mrotonly*[x3rotp(x) ; y3rotp(x) ; z3rotp(x) ; 1];
y3rot = @(x) [0 1 0 0]*Mrotonly*[x3rotp(x) ; y3rotp(x) ; z3rotp(x) ; 1];
z3rot = @(x) [0 0 1 0]*Mrotonly*[x3rotp(x) ; y3rotp(x) ; z3rotp(x) ; 1];

dx3rotdb = @(x) [1 0 0 0]*Mrotonly*[dx3rotpdb(x) ; 0 ; 0 ; 1];
dy3rotdb = @(x) [0 1 0 0]*Mrotonly*[dx3rotpdb(x) ; 0 ; 0 ; 1];

dx3rotdc = @(x) [1 0 0 0]*Mrotonly*[dx3rotpdc(x) ; dy3rotpdc(x) ; 0 ; 1];
dy3rotdc = @(x) [0 1 0 0]*Mrotonly*[dx3rotpdc(x) ; dy3rotpdc(x) ; 0 ; 1];

dx3rotdd = @(x) [1 0 0 0]*Mrotonly*[dx3rotpdd(x) ; 0 ; 0 ; 1];
dy3rotdd = @(x) [0 1 0 0]*Mrotonly*[dx3rotpdd(x) ; 0 ; 0 ; 1];

dx3rotde = @(x) [1 0 0 0]*Mrotonly*[dx3rotpde(x) ; dy3rotpde(x) ; 0 ; 1];
dy3rotde = @(x) [0 1 0 0]*Mrotonly*[dx3rotpde(x) ; dy3rotpde(x) ; 0 ; 1];

x4rot = @(x) [1 0 0 0]*Mrotonly*[x4rotp(x) ; y4rotp(x) ; z4rotp(x) ; 1];
y4rot = @(x) [0 1 0 0]*Mrotonly*[x4rotp(x) ; y4rotp(x) ; z4rotp(x) ; 1];
z4rot = @(x) [0 0 1 0]*Mrotonly*[x4rotp(x) ; y4rotp(x) ; z4rotp(x) ; 1];

dx4rotdb = @(x) [1 0 0 0]*Mrotonly*[dx4rotpdb(x) ; 0 ; 0 ; 1];
dy4rotdb = @(x) [0 1 0 0]*Mrotonly*[dx4rotpdb(x) ; 0 ; 0 ; 1];

dx4rotdc = @(x) [1 0 0 0]*Mrotonly*[dx4rotpdc(x) ; dy4rotpdc(x) ; 0 ; 1];
dy4rotdc = @(x) [0 1 0 0]*Mrotonly*[dx4rotpdc(x) ; dy4rotpdc(x) ; 0 ; 1];

dx4rotdd = @(x) [1 0 0 0]*Mrotonly*[dx4rotpdd(x) ; 0 ; 0 ; 1];
dy4rotdd = @(x) [0 1 0 0]*Mrotonly*[dx4rotpdd(x) ; 0 ; 0 ; 1];

dx4rotde = @(x) [1 0 0 0]*Mrotonly*[dx4rotpde(x) ; dy4rotpde(x) ; 0 ; 1];
dy4rotde = @(x) [0 1 0 0]*Mrotonly*[dx4rotpde(x) ; dy4rotpde(x) ; 0 ; 1];

x5rot = @(x) [1 0 0 0]*Mrotonly*[x5rotp(x) ; y5rotp(x) ; z5rotp(x) ; 1];
y5rot = @(x) [0 1 0 0]*Mrotonly*[x5rotp(x) ; y5rotp(x) ; z5rotp(x) ; 1];
z5rot = @(x) [0 0 1 0]*Mrotonly*[x5rotp(x) ; y5rotp(x) ; z5rotp(x) ; 1];

dx5rotdb = @(x) [1 0 0 0]*Mrotonly*[dx5rotpdb(x) ; 0 ; 0 ; 1];
dy5rotdb = @(x) [0 1 0 0]*Mrotonly*[dx5rotpdb(x) ; 0 ; 0 ; 1];

dx5rotdc = @(x) [1 0 0 0]*Mrotonly*[dx5rotpdc(x) ; dy5rotpdc(x) ; 0 ; 1];
dy5rotdc = @(x) [0 1 0 0]*Mrotonly*[dx5rotpdc(x) ; dy5rotpdc(x) ; 0 ; 1];

dx5rotdd = @(x) [1 0 0 0]*Mrotonly*[dx5rotpdd(x) ; 0 ; 0 ; 1];
dy5rotdd = @(x) [0 1 0 0]*Mrotonly*[dx5rotpdd(x) ; 0 ; 0 ; 1];

dx5rotde = @(x) [1 0 0 0]*Mrotonly*[dx5rotpde(x) ; dy5rotpde(x) ; 0 ; 1];
dy5rotde = @(x) [0 1 0 0]*Mrotonly*[dx5rotpde(x) ; dy5rotpde(x) ; 0 ; 1];

x6rot = @(x) [1 0 0 0]*Mrotonly*[x6rotp(x) ; y6rotp(x) ; z6rotp(x) ; 1];
y6rot = @(x) [0 1 0 0]*Mrotonly*[x6rotp(x) ; y6rotp(x) ; z6rotp(x) ; 1];
z6rot = @(x) [0 0 1 0]*Mrotonly*[x6rotp(x) ; y6rotp(x) ; z6rotp(x) ; 1];

dx6rotdb = @(x) [1 0 0 0]*Mrotonly*[dx6rotpdb(x) ; 0 ; 0 ; 1];
dy6rotdb = @(x) [0 1 0 0]*Mrotonly*[dx6rotpdb(x) ; 0 ; 0 ; 1];

dx6rotdc = @(x) [1 0 0 0]*Mrotonly*[dx6rotpdc(x) ; dy6rotpdc(x) ; 0 ; 1];
dy6rotdc = @(x) [0 1 0 0]*Mrotonly*[dx6rotpdc(x) ; dy6rotpdc(x) ; 0 ; 1];

dx6rotdd = @(x) [1 0 0 0]*Mrotonly*[dx6rotpdd(x) ; 0 ; 0 ; 1];
dy6rotdd = @(x) [0 1 0 0]*Mrotonly*[dx6rotpdd(x) ; 0 ; 0 ; 1];

dx6rotde = @(x) [1 0 0 0]*Mrotonly*[dx6rotpde(x) ; dy6rotpde(x) ; 0 ; 1];
dy6rotde = @(x) [0 1 0 0]*Mrotonly*[dx6rotpde(x) ; dy6rotpde(x) ; 0 ; 1];

% Lagrangian System

% # First System

par1 = @(x) z1rot(x) - (terrainfun(T(1) + x1rot(x),T(2) + y1rot(x)) + T(3));
par2 = @(x) z2rot(x) - (terrainfun(T(1) + x2rot(x),T(2) + y2rot(x)) + T(3));
par3 = @(x) z3rot(x) - (terrainfun(T(1) + x3rot(x),T(2) + y3rot(x)) + T(3));
par4 = @(x) z4rot(x) - (terrainfun(T(1) + x4rot(x),T(2) + y4rot(x)) + T(3));
par5 = @(x) z5rot(x) - (terrainfun(T(1) + x5rot(x),T(2) + y5rot(x)) + T(3));
par6 = @(x) z6rot(x) - (terrainfun(T(1) + x6rot(x),T(2) + y6rot(x)) + T(3));

system = @(x) [2*par1(x) + 2*par2(x) + 2*par3(x) + 2*par4(x) + 2*par5(x) + 2*par6(x) ;
               2*par1(x)*(-x1 - dztdx(T(1)+x1rot(x),T(2)+y1rot(x))*dx1rotdb(x) - dztdy(T(1)+x1rot(x),T(2)+y1rot(x))*dy1rotdb(x)) + 2*par2(x)*(-x2 - dztdx(T(1)+x2rot(x),T(2)+y2rot(x))*dx2rotdb(x) - dztdy(T(1)+x2rot(x),T(2)+y2rot(x))*dy2rotdb(x)) + 2*par3(x)*(-x3 - dztdx(T(1)+x3rot(x),T(2)+y3rot(x))*dx3rotdb(x) - dztdy(T(1)+x3rot(x),T(2)+y3rot(x))*dy3rotdb(x)) + 2*par4(x)*(-x4 - dztdx(T(1)+x4rot(x),T(2)+y4rot(x))*dx4rotdb(x) - dztdy(T(1)+x4rot(x),T(2)+y4rot(x))*dy4rotdb(x)) + 2*par5(x)*(-x5 - dztdx(T(1)+x5rot(x),T(2)+y5rot(x))*dx5rotdb(x) - dztdy(T(1)+x5rot(x),T(2)+y5rot(x))*dy5rotdb(x)) + 2*par6(x)*(-x6 - dztdx(T(1)+x6rot(x),T(2)+y6rot(x))*dx6rotdb(x) - dztdy(T(1)+x6rot(x),T(2)+y6rot(x))*dy6rotdb(x)) + x(7)*2*x(2) ;
               2*par1(x)*(z1*x(4) - dztdx(T(1)+x1rot(x),T(2)+y1rot(x))*dx1rotdc(x) - dztdy(T(1)+x1rot(x),T(2)+y1rot(x))*dy1rotdc(x)) + 2*par2(x)*(z2*x(4) - dztdx(T(1)+x2rot(x),T(2)+y2rot(x))*dx2rotdc(x) - dztdy(T(1)+x2rot(x),T(2)+y2rot(x))*dy2rotdc(x)) + 2*par3(x)*(z3*x(4) - dztdx(T(1)+x3rot(x),T(2)+y3rot(x))*dx3rotdc(x) - dztdy(T(1)+x3rot(x),T(2)+y3rot(x))*dy3rotdc(x)) + 2*par4(x)*(z4*x(4) - dztdx(T(1)+x4rot(x),T(2)+y4rot(x))*dx4rotdc(x) - dztdy(T(1)+x4rot(x),T(2)+y4rot(x))*dy4rotdc(x)) + 2*par5(x)*(z5*x(4) - dztdx(T(1)+x5rot(x),T(2)+y5rot(x))*dx5rotdc(x) - dztdy(T(1)+x5rot(x),T(2)+y5rot(x))*dy5rotdc(x)) + 2*par6(x)*(z6*x(4) - dztdx(T(1)+x6rot(x),T(2)+y6rot(x))*dx6rotdc(x) - dztdy(T(1)+x6rot(x),T(2)+y6rot(x))*dy6rotdc(x)) + x(6)*2*x(3) ;
               2*par1(x)*(y1*x(5)+z1*x(3) - dztdx(T(1)+x1rot(x),T(2)+y1rot(x))*dx1rotdd(x) - dztdy(T(1)+x1rot(x),T(2)+y1rot(x))*dy1rotdd(x)) + 2*par2(x)*(y2*x(5)+z2*x(3) - dztdx(T(1)+x2rot(x),T(2)+y2rot(x))*dx2rotdd(x) - dztdy(T(1)+x2rot(x),T(2)+y2rot(x))*dy2rotdd(x)) + 2*par3(x)*(y3*x(5)+z3*x(3) - dztdx(T(1)+x3rot(x),T(2)+y3rot(x))*dx3rotdd(x) - dztdy(T(1)+x3rot(x),T(2)+y3rot(x))*dy3rotdd(x)) + 2*par4(x)*(y4*x(5)+z4*x(3) - dztdx(T(1)+x4rot(x),T(2)+y4rot(x))*dx4rotdd(x) - dztdy(T(1)+x4rot(x),T(2)+y4rot(x))*dy4rotdd(x)) + 2*par5(x)*(y5*x(5)+z5*x(3) - dztdx(T(1)+x5rot(x),T(2)+y5rot(x))*dx5rotdd(x) - dztdy(T(1)+x5rot(x),T(2)+y5rot(x))*dy5rotdd(x)) + 2*par6(x)*(y6*x(5)+z6*x(3) - dztdx(T(1)+x6rot(x),T(2)+y6rot(x))*dx6rotdd(x) - dztdy(T(1)+x6rot(x),T(2)+y6rot(x))*dy6rotdd(x)) + x(7)*2*x(4) ;
               2*par1(x)*(y1*x(4) - dztdx(T(1)+x1rot(x),T(2)+y1rot(x))*dx1rotde(x) - dztdy(T(1)+x1rot(x),T(2)+y1rot(x))*dy1rotde(x)) + 2*par2(x)*(y2*x(4) - dztdx(T(1)+x2rot(x),T(2)+y2rot(x))*dx2rotde(x) - dztdy(T(1)+x2rot(x),T(2)+y2rot(x))*dy2rotde(x)) + 2*par3(x)*(y3*x(4) - dztdx(T(1)+x3rot(x),T(2)+y3rot(x))*dx3rotde(x) - dztdy(T(1)+x3rot(x),T(2)+y3rot(x))*dy3rotde(x)) + 2*par4(x)*(y4*x(4) - dztdx(T(1)+x4rot(x),T(2)+y4rot(x))*dx4rotde(x) - dztdy(T(1)+x4rot(x),T(2)+y4rot(x))*dy4rotde(x)) + 2*par5(x)*(y5*x(4) - dztdx(T(1)+x5rot(x),T(2)+y5rot(x))*dx5rotde(x) - dztdy(T(1)+x5rot(x),T(2)+y5rot(x))*dy5rotde(x)) + 2*par6(x)*(y6*x(4) - dztdx(T(1)+x6rot(x),T(2)+y6rot(x))*dx6rotde(x) - dztdy(T(1)+x6rot(x),T(2)+y6rot(x))*dy6rotde(x)) + x(6)*2*x(5) ;
               x(3)^2 + x(5)^2 - 1 ;
               x(2)^2 + x(4)^2 - 1 ];
           
x0 = [terrainfun(T(1),T(2)) 0 1 1 0 0 0];

% # Second System

% par1 = @(x) z1rot(x) - (terrainfun(T(1) + x(20),T(2) + x(26)) + T(3));
% par2 = @(x) z2rot(x) - (terrainfun(T(1) + x(21),T(2) + x(27)) + T(3));
% par3 = @(x) z3rot(x) - (terrainfun(T(1) + x(22),T(2) + x(28)) + T(3));
% par4 = @(x) z4rot(x) - (terrainfun(T(1) + x(23),T(2) + x(29)) + T(3));
% par5 = @(x) z5rot(x) - (terrainfun(T(1) + x(24),T(2) + x(30)) + T(3));
% par6 = @(x) z6rot(x) - (terrainfun(T(1) + x(25),T(2) + x(31)) + T(3));
% 
% system = @(x) [2*par1(x) + 2*par2(x) + 2*par3(x) + 2*par4(x) + 2*par5(x) + 2*par6(x);
%                2*par1(x)*(-x1) + 2*par2(x)*(-x2) + 2*par3(x)*(-x3) + 2*par4(x)*(-x4) + 2*par5(x)*(-x5) + 2*par6(x)*(-x6) + x(7)*2*x(2) - x(8)*dx1rotdb(x) - x(9)*dx2rotdb(x) - x(10)*dx3rotdb(x) - x(11)*dx4rotdb(x) - x(12)*dx5rotdb(x) - x(13)*dx6rotdb(x) - x(14)*dy1rotdb(x) - x(15)*dy2rotdb(x) - x(16)*dy3rotdb(x) - x(17)*dy4rotdb(x) - x(18)*dy5rotdb(x) - x(19)*dy6rotdb(x) ;
%                2*par1(x)*(z1*x(4)) + 2*par2(x)*(z2*x(4)) + 2*par3(x)*(z3*x(4)) + 2*par4(x)*(z4*x(4)) + 2*par5(x)*(z5*x(4)) + 2*par6(x)*(z6*x(4)) + x(6)*2*x(3) - x(8)*dx1rotdc(x) - x(9)*dx2rotdc(x) - x(10)*dx3rotdc(x) - x(11)*dx4rotdc(x) - x(12)*dx5rotdc(x) - x(13)*dx6rotdc(x) - x(14)*dy1rotdc(x) - x(15)*dy2rotdc(x) - x(16)*dy3rotdc(x) - x(17)*dy4rotdc(x) - x(18)*dy5rotdc(x) - x(19)*dy6rotdc(x) ;
%                2*par1(x)*(z1*x(3)+y1*x(5)) + 2*par2(x)*(z2*x(3)+y2*x(5)) + 2*par3(x)*(z3*x(3)+y3*x(5)) + 2*par4(x)*(z4*x(3)+y4*x(5)) + 2*par5(x)*(z5*x(3)+y5*x(5)) + 2*par6(x)*(z6*x(3)+y6*x(5)) + x(7)*2*x(4)  - x(8)*dx1rotdd(x) - x(9)*dx2rotdd(x) - x(10)*dx3rotdd(x) - x(11)*dx4rotdd(x) - x(12)*dx5rotdd(x) - x(13)*dx6rotdd(x) - x(14)*dy1rotdd(x) - x(15)*dy2rotdd(x) - x(16)*dy3rotdd(x) - x(17)*dy4rotdd(x) - x(18)*dy5rotdd(x) - x(19)*dy6rotdd(x) ;
%                2*par1(x)*(y1*x(4)) + 2*par2(x)*(y2*x(4)) + 2*par3(x)*(y3*x(4)) + 2*par4(x)*(y4*x(4)) + 2*par5(x)*(y5*x(4)) + 2*par6(x)*(y6*x(4)) + x(6)*2*x(5) - x(8)*dx1rotde(x) - x(9)*dx2rotde(x) - x(10)*dx3rotde(x) - x(11)*dx4rotde(x) - x(12)*dx5rotde(x) - x(13)*dx6rotde(x) - x(14)*dy1rotde(x) - x(15)*dy2rotde(x) - x(16)*dy3rotde(x) - x(17)*dy4rotde(x) - x(18)*dy5rotde(x) - x(19)*dy6rotde(x) ;
%                x(3)^2 + x(5)^2 - 1 ;
%                x(2)^2 + x(4)^2 - 1 ;
%                2*par1(x)*(-dztdx(T(1)+x(20),T(2)+x(26))) + x(8) ;
%                2*par1(x)*(-dztdy(T(1)+x(20),T(2)+x(26))) + x(14) ;
%                2*par2(x)*(-dztdx(T(1)+x(21),T(2)+x(27))) + x(9) ;
%                2*par2(x)*(-dztdy(T(1)+x(21),T(2)+x(27))) + x(15) ;
%                2*par3(x)*(-dztdx(T(1)+x(22),T(2)+x(28))) + x(10) ;
%                2*par3(x)*(-dztdy(T(1)+x(22),T(2)+x(28))) + x(16) ;
%                2*par4(x)*(-dztdx(T(1)+x(23),T(2)+x(29))) + x(11) ;
%                2*par4(x)*(-dztdy(T(1)+x(23),T(2)+x(29))) + x(17) ;
%                2*par5(x)*(-dztdx(T(1)+x(24),T(2)+x(30))) + x(12) ;
%                2*par5(x)*(-dztdy(T(1)+x(24),T(2)+x(30))) + x(18) ;
%                2*par6(x)*(-dztdx(T(1)+x(25),T(2)+x(31))) + x(13) ;
%                2*par6(x)*(-dztdy(T(1)+x(25),T(2)+x(31))) + x(19) ;
%                x(20) - x1rot(x) ;
%                x(21) - x2rot(x) ;
%                x(22) - x3rot(x) ;
%                x(23) - x4rot(x) ;
%                x(24) - x5rot(x) ;
%                x(25) - x6rot(x) ;
%                x(26) - y1rot(x) ;
%                x(27) - y2rot(x) ;
%                x(28) - y3rot(x) ;
%                x(29) - y4rot(x) ;
%                x(30) - y5rot(x) ;
%                x(31) - y6rot(x) ];
% 
% x0 = [terrainfun(T(1),T(2)) 0 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 x1r x2r x3r x4r x5r x6r y1r y2r y3r y4r y5r y6r];



% fun = @(x) par1(x)^2 + par2(x)^2 + par3(x)^2 + par4(x)^2 + par5(x)^2 + par6(x)^2;
           
% # Solver

% # First Option

% options = optimoptions('fsolve','MaxIter',1e4,'MaxFunEvals',1e4,'Display','none');
% estimation = fsolve(system,x0,options);

% # Second Option

x0 = x0' - 1;
xnew = x0 + 1;

% i = 1;

while sum(abs((xnew-x0))) > 0.1
    
    x0 = xnew;
    
    direction = system(x0);
    
%     weight = fminunc(@(y)fun(x0-y*direction),1e-3)
    weight = 1e-5;
    
    xnew = x0 - weight*direction;

%     i = i + 1;
    
end

estimation = xnew;

%% Translation Matrix Formation

beta = atan2(estimation(2),estimation(4));
alpha = atan2(estimation(5),estimation(3));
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