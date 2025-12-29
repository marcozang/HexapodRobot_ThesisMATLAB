%%% Result Gifs Creator

clear all
close all
clc

figure(1)

%% Initialization

ctrl.boolanimate = 1; % Set to 1 to get the robot animated
ctrl.boolplot = 0; % Set to 1 to plot the robot

ctrl.boolgait = 0; % Set to 1 to get gait (predefined) movement
ctrl.boolP = 1; % Set to 1 to get P-controlled movement

ctrl.showfeet = 1; % Set to 1 to put markers on leg endpoints
ctrl.showterrain = 1; % Set to 1 to show terrain mesh
ctrl.showorigin = 1; % Set to 1 to always show [0,0] point

ctrl.viewType = 3; % 3 for 3D Animation, 2 for 2D Animation (Top View)

ctrl.gif.saveasgif = 1;

ctrl.framebyframe = 0; % Set to 1 for frame by frame animation
ctrl.additionalpause = 0; % Number of seconds increase for each cycle in the animation
ctrl.nobounce = 1; % System to prevent animation from bouncing due to legs raising

run('Robot_Data')

mov.GaitType = 'AMBLE_SMOOTH'; % Choose from RIPPLE RIPPLE_SMOOTH AMBLE AMBLE_SMOOTH TRIPOD TRIPOD_SMOOTH

fun.body.bodyRotX = @(j,k,Nsteps) 0;
fun.body.bodyRotY = @(j,k,Nsteps) 0;
fun.body.bodyRotZ = @(j,k,Nsteps) 0;
fun.body.bodyPosX = @(j,k,Nsteps) 0;
fun.body.bodyPosY = @(j,k,Nsteps) 0;
fun.body.bodyPosZ = @(j,k,Nsteps) 0;

fun.body.absbodyPosX = @(j,k,Nsteps) 0;
fun.body.absbodyPosY = @(j,k,Nsteps) 0;
fun.body.absbodyPosZ = @(j,k,Nsteps) 0;

mov.liftHeight = 35; %[mm]

% # GIFs Generation

%% FLAT Terrain

terrain = TerrainFun('FLAT');
terrain.radius = 1000; %[mm] Terrain Half Side length
terrain.compensator = 1; % Select terrain compensator algorithm to use: 1 - Quadratic Reduced ; 2 - Standard ; 3 - Quadratic

run('Data_Initialization')

ctrl.gif.filename = 'FLATCIRCLE.gif';
fun.ref.x = @(k,l) 1000*cos(2*pi/50*k);
fun.ref.y = @(k,l) 1000*sin(2*pi/50*k);
ref.lmax = inf;
ref.kmax = 100;

run('P_control')
clear data

run('Data_Initialization')

ctrl.gif.filename = 'FLATSTAR.gif';
fun.ref.x = @(k,l) 0*(l == 1) + 1000*cos(deg2rad(90-72))*(l == 4) + 1000*cos(deg2rad(90-144))*(l == 2) + 1000*cos(deg2rad(90+144))*(l == 5) + 1000*cos(deg2rad(90+72))*(l == 3) + 0*(l == 6);
fun.ref.y = @(k,l) 1000*(l == 1) + 1000*sin(deg2rad(90-72))*(l == 4) + 1000*sin(deg2rad(90-144))*(l == 2) + 1000*sin(deg2rad(90+144))*(l == 5) + 1000*sin(deg2rad(90+72))*(l == 3) + 1000*(l == 6);
ref.lmax = 6;
ref.kmax = inf;

run('P_control')
clear data

%% RAMP Terrain

terrain = TerrainFun('RAMP');
terrain.radius = 1000; %[mm] Terrain Half Side length
terrain.compensator = 1; % Select terrain compensator algorithm to use: 1 - Quadratic Reduced ; 2 - Standard ; 3 - Quadratic

run('Data_Initialization')

ctrl.gif.filename = 'RAMPCIRCLE.gif';
fun.ref.x = @(k,l) 1000*cos(2*pi/50*k);
fun.ref.y = @(k,l) 1000*sin(2*pi/50*k);
ref.lmax = inf;
ref.kmax = 100;

run('P_control')
clear data

run('Data_Initialization')

ctrl.gif.filename = 'RAMPSTAR.gif';
fun.ref.x = @(k,l) 0*(l == 1) + 1000*cos(deg2rad(90-72))*(l == 4) + 1000*cos(deg2rad(90-144))*(l == 2) + 1000*cos(deg2rad(90+144))*(l == 5) + 1000*cos(deg2rad(90+72))*(l == 3) + 0*(l == 6);
fun.ref.y = @(k,l) 1000*(l == 1) + 1000*sin(deg2rad(90-72))*(l == 4) + 1000*sin(deg2rad(90-144))*(l == 2) + 1000*sin(deg2rad(90+144))*(l == 5) + 1000*sin(deg2rad(90+72))*(l == 3) + 1000*(l == 6);
ref.lmax = 6;
ref.kmax = inf;

run('P_control')
clear data

%% SINUSOIDAL Terrain

terrain = TerrainFun('SINUSOIDAL');
terrain.radius = 1000; %[mm] Terrain Half Side length
terrain.compensator = 1; % Select terrain compensator algorithm to use: 1 - Quadratic Reduced ; 2 - Standard ; 3 - Quadratic

run('Data_Initialization')

ctrl.gif.filename = 'SINCIRCLE.gif';
fun.ref.x = @(k,l) 1000*cos(2*pi/50*k);
fun.ref.y = @(k,l) 1000*sin(2*pi/50*k);
ref.lmax = inf;
ref.kmax = 100;

run('P_control')
clear data

run('Data_Initialization')

ctrl.gif.filename = 'SINSTAR.gif';
fun.ref.x = @(k,l) 0*(l == 1) + 1000*cos(deg2rad(90-72))*(l == 4) + 1000*cos(deg2rad(90-144))*(l == 2) + 1000*cos(deg2rad(90+144))*(l == 5) + 1000*cos(deg2rad(90+72))*(l == 3) + 0*(l == 6);
fun.ref.y = @(k,l) 1000*(l == 1) + 1000*sin(deg2rad(90-72))*(l == 4) + 1000*sin(deg2rad(90-144))*(l == 2) + 1000*sin(deg2rad(90+144))*(l == 5) + 1000*sin(deg2rad(90+72))*(l == 3) + 1000*(l == 6);
ref.lmax = 6;
ref.kmax = inf;

run('P_control')
clear data

%% SINUSOIDAL_LINEAR Terrain

terrain = TerrainFun('SINUSOIDAL_LINEAR');
terrain.radius = 1000; %[mm] Terrain Half Side length
terrain.compensator = 1; % Select terrain compensator algorithm to use: 1 - Quadratic Reduced ; 2 - Standard ; 3 - Quadratic

run('Data_Initialization')

ctrl.gif.filename = 'SINLCIRCLE.gif';
fun.ref.x = @(k,l) 1000*cos(2*pi/50*k);
fun.ref.y = @(k,l) 1000*sin(2*pi/50*k);
ref.lmax = inf;
ref.kmax = 100;

run('P_control')
clear data

run('Data_Initialization')

ctrl.gif.filename = 'SINLSTAR.gif';
fun.ref.x = @(k,l) 0*(l == 1) + 1000*cos(deg2rad(90-72))*(l == 4) + 1000*cos(deg2rad(90-144))*(l == 2) + 1000*cos(deg2rad(90+144))*(l == 5) + 1000*cos(deg2rad(90+72))*(l == 3) + 0*(l == 6);
fun.ref.y = @(k,l) 1000*(l == 1) + 1000*sin(deg2rad(90-72))*(l == 4) + 1000*sin(deg2rad(90-144))*(l == 2) + 1000*sin(deg2rad(90+144))*(l == 5) + 1000*sin(deg2rad(90+72))*(l == 3) + 1000*(l == 6);
ref.lmax = 6;
ref.kmax = inf;

run('P_control')
clear data

%% STAIRCASE Terrain

terrain = TerrainFun('STAIRCASE');
terrain.radius = 1000; %[mm] Terrain Half Side length
terrain.compensator = 4; % Select terrain compensator algorithm to use: 1 - Quadratic Reduced ; 2 - Standard ; 3 - Quadratic

run('Data_Initialization')

ctrl.gif.filename = 'STAIRCIRCLE.gif';
fun.ref.x = @(k,l) 1000*cos(2*pi/50*k);
fun.ref.y = @(k,l) 1000*sin(2*pi/50*k);
ref.lmax = inf;
ref.kmax = 100;

run('P_control')
clear data

run('Data_Initialization')

ctrl.gif.filename = 'STAIRSTAR.gif';
fun.ref.x = @(k,l) 0*(l == 1) + 1000*cos(deg2rad(90-72))*(l == 4) + 1000*cos(deg2rad(90-144))*(l == 2) + 1000*cos(deg2rad(90+144))*(l == 5) + 1000*cos(deg2rad(90+72))*(l == 3) + 0*(l == 6);
fun.ref.y = @(k,l) 1000*(l == 1) + 1000*sin(deg2rad(90-72))*(l == 4) + 1000*sin(deg2rad(90-144))*(l == 2) + 1000*sin(deg2rad(90+144))*(l == 5) + 1000*sin(deg2rad(90+72))*(l == 3) + 1000*(l == 6);
ref.lmax = 6;
ref.kmax = inf;

run('P_control')
clear data
