%%% Main Script Caller

clear
close all
clc

% figure(1)

%% Control Panel

ctrl.control = 0; % Set to 1 to control the robot while the simulation plays

ctrl.boolanimate = 1; % Set to 1 to get the robot animated
ctrl.boolplot = 0; % Set to 1 to plot the robot

ctrl.boolgait = 1; % Set to 1 to get gait (predefined) movement
ctrl.boolP = 0; % Set to 1 to get P-controlled movement


ctrl.showfeet = 1; % Set to 1 to put markers on leg endpoints
ctrl.showterrain = 1; % Set to 1 to show terrain mesh
ctrl.showorigin = 0; % Set to 1 to always show [0,0] point

ctrl.viewType = 3; % 3 for 3D Animation, 2 for 2D Animation (Top View)

terrain = TerrainFun('SINUSOIDAL'); % Terrain to use, choose from FLAT RAMP STAIRCASE SINUSOIDAL SINUSOIDAL_LINEAR
terrain.radius = 1200; %[mm] Terrain Half Side length

terrain.compensator = 1; % Select terrain compensator algorithm to use: 1 - Quadratic Reduced ; 2 - Standard ; 3 - Quadratic ; 4 - Quadratic Reduced optimized for Staircase Terrain

% For Animations Only

ctrl.gif.saveasgif = 1;
ctrl.gif.filename = 'test.gif';

ctrl.framebyframe = 0; % Set to 1 for frame by frame animation
ctrl.additionalpause = 0; % Number of seconds increase for each cycle in the animation
ctrl.nobounce = 1; % System to prevent animation from bouncing due to legs raising

% For Controlling the Motors

control.n = 1; % Number of intermediate interpolations for the servo angles
control.itermax = 3; % Number of iterations in which a read loop is performed to check the angle of the servos

%% Initializing

run('Position_and_Movement')
run('Robot_Data')
run('Data_Initialization')

if ctrl.control == 1
    run('Motor_Setup')
    load('Formulas')
    run('Additional_Robot_Data')
end

%% Plotting the Robot

if ctrl.boolplot == 1
    
    temp.gait = GaitSetup;
    
    run('Inverse_Kinematics')
    run('Robot_Visualizator')
    
end

%% Animating the Robot

if ctrl.boolanimate == 1
    
    if ctrl.boolgait == 1
       
        run('Gait')
    end
    
    if ctrl.boolP == 1
       run('P_control') 
    end
    
end

%% Closing Port

if ctrl.control == 1
    closePort(motor.port_num)
end

if ctrl.control == 1
    for t = 1:18
        outvars.(['pos' num2str(t)]) = outvars.(['pos' num2str(t)])(find(not(outvars.(['pos' num2str(t)])==0)));
    end
end