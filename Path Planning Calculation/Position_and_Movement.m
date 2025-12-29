%% Define Initial Position of the Robot

temp.body.globalBodyPosX = 0;
temp.body.globalBodyPosY = 0;
temp.robotRotationZ = 0;

%% FOR PLOTTING # Define Orientation of the Robot Body

if ctrl.boolplot == 1
    
    temp.body.bodyRotX = 0;
    temp.body.bodyRotY = 0;
    temp.body.bodyRotZ = 0;
    temp.body.bodyPosX = 0;
    temp.body.bodyPosY = 0;
    temp.body.bodyPosZ = 0;
    
    temp.body.absbodyPosX = 0;
    temp.body.absbodyPosY = 0;
    temp.body.absbodyPosZ = 0;
    
end

%% FOR ANIMATING # Define Movement of the Robot

if ctrl.boolgait == 1
    
%     mov.GaitType = {'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH'}; % Create a vector with a gait type for each movement gait # Choose from RIPPLE RIPPLE_SMOOTH AMBLE AMBLE_SMOOTH TRIPOD TRIPOD_SMOOTH NONE
%     
%     mov.Xspeed = 0.75*[100 100 100 100 100 100 100 100 100 100 100 100 0 0 0 0 0 0 0 0 0 100 100 100 100 100 100 100 100 100 100 100 100].*multiplier(mov.GaitType)/2;
%     mov.Yspeed = [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0].*multiplier(mov.GaitType)/2;
%     mov.Rspeed = [0 0 0 0 0 0 0 0 0 0 0 0 44.752 44.752 44.752 44.752 44.752 44.752 44.752 44.752 44.752 0 0 0 0 0 0 0 0 0 0 0 0]/100;

%     mov.Xspeed = 0.75*[100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100].*multiplier(mov.GaitType)/2;
%     mov.Rspeed = [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0]/100;
    
%     mov.GaitType = {'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH' 'AMBLE_SMOOTH'}; % Create a vector with a gait type for each movement gait # Choose from RIPPLE RIPPLE_SMOOTH AMBLE AMBLE_SMOOTH TRIPOD TRIPOD_SMOOTH NONE
%     mov.GaitType = {'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE'}; % Create a vector with a gait type for each movement gait # Choose from RIPPLE RIPPLE_SMOOTH AMBLE AMBLE_SMOOTH TRIPOD TRIPOD_SMOOTH NONE
%     mov.GaitType = {'TRIPOD' 'TRIPOD' 'TRIPOD' 'TRIPOD' 'TRIPOD' 'TRIPOD' 'TRIPOD' 'TRIPOD' 'TRIPOD' 'TRIPOD' 'TRIPOD'}; % Create a vector with a gait type for each movement gait # Choose from RIPPLE RIPPLE_SMOOTH AMBLE AMBLE_SMOOTH TRIPOD TRIPOD_SMOOTH NONE
    
%     mov.Xspeed = 0.70*[100 100 100 100 100 100 100 100 100 100 100].*multiplier(mov.GaitType)/2; % NB Joystick values (in brackets []) should be between -125 and 125
%     mov.Yspeed = [0 0 0 0 0 0 0 0 0 0 0].*multiplier(mov.GaitType)/2;
%     mov.Rspeed = [40.28 40.28 40.28 40.28 40.28 -40.28 -40.28 -40.28 -40.28 -40.28 0]/100;
%     mov.Rspeed = [0 0 0 0 0 0 0 0 0 0 0]/100;

%     mov.GaitType = {'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE'}; % Create a vector with a gait type for each movement gait # Choose from RIPPLE RIPPLE_SMOOTH AMBLE AMBLE_SMOOTH TRIPOD TRIPOD_SMOOTH NONE
%     mov.Xspeed = 0.8*[100 100 100 100 100 100 100 100 100 100 100 100 100 100 100 100].*multiplier(mov.GaitType)/2; % NB Joystick values (in brackets []) should be between -125 and 125
%     mov.Yspeed = [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0].*multiplier(mov.GaitType)/2;
%     mov.Rspeed = [0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0]/100;
    
%     mov.GaitType = {'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE' 'AMBLE'}; % Create a vector with a gait type for each movement gait # Choose from RIPPLE RIPPLE_SMOOTH AMBLE AMBLE_SMOOTH TRIPOD TRIPOD_SMOOTH NONE
%     mov.Xspeed = 0.8*[100 100 100 100 100 100 100 100 100 100 100 100 100].*multiplier(mov.GaitType)/2; % NB Joystick values (in brackets []) should be between -125 and 125
%     mov.Yspeed = [0 0 0 0 0 0 0 0 0 0 0 0 0].*multiplier(mov.GaitType)/2;
%     mov.Rspeed = [0 0 0 0 0 0 0 0 0 0 0 0 0]/100;
    
    mov.GaitType = {'AMBLE' 'AMBLE' 'AMBLE'}; % Create a vector with a gait type for each movement gait # Choose from RIPPLE RIPPLE_SMOOTH AMBLE AMBLE_SMOOTH TRIPOD TRIPOD_SMOOTH NONE
    mov.Xspeed = 0.8*[100 100 100].*multiplier(mov.GaitType)/2; % NB Joystick values (in brackets []) should be between -125 and 125
    mov.Yspeed = [0 0 0].*multiplier(mov.GaitType)/2;
    mov.Rspeed = [0 0 0]/100;
    
%         mov.GaitType = {'NONE' 'NONE' 'NONE'};
    
    fun.body.bodyRotX = @(j,k,Nsteps,Nloops) 0*pi/10*sin(j/Nsteps*2*pi);
    fun.body.bodyRotY = @(j,k,Nsteps,Nloops) 0*pi/10*sin(j/Nsteps*2*pi);
    fun.body.bodyRotZ = @(j,k,Nsteps,Nloops) 0*pi/10*sin(j/Nsteps*2*pi);
    fun.body.bodyPosX = @(j,k,Nsteps,Nloops) 0*40*cos(j/Nsteps*2*pi);
    fun.body.bodyPosY = @(j,k,Nsteps,Nloops) 0*60*sin(j/Nsteps*2*pi);
    fun.body.bodyPosZ = @(j,k,Nsteps,Nloops) 0*(abs(80*cos(j/Nsteps*2*pi)));
    
    fun.body.absbodyPosX = @(j,k,Nsteps,Nloops) 0*40*cos(j/Nsteps*2*pi);
    fun.body.absbodyPosY = @(j,k,Nsteps,Nloops) 0*40*sin(j/Nsteps*2*pi);
    fun.body.absbodyPosZ = @(j,k,Nsteps,Nloops) 0*40*sin(j/Nsteps*2*pi);
    
end

if ctrl.boolP == 1
    
    mov.GaitType = 'AMBLE'; % Choose from RIPPLE RIPPLE_SMOOTH AMBLE AMBLE_SMOOTH TRIPOD TRIPOD_SMOOTH
    
    % # REFERENCE CASE 1
    
    %     fun.ref.x = @(k,l) 0*(l == 1) + 1000*cos(deg2rad(90-72))*(l == 4) + 1000*cos(deg2rad(90-144))*(l == 2) + 1000*cos(deg2rad(90+144))*(l == 5) + 1000*cos(deg2rad(90+72))*(l == 3) + 0*(l == 6);
    %     fun.ref.y = @(k,l) 1000*(l == 1) + 1000*sin(deg2rad(90-72))*(l == 4) + 1000*sin(deg2rad(90-144))*(l == 2) + 1000*sin(deg2rad(90+144))*(l == 5) + 1000*sin(deg2rad(90+72))*(l == 3) + 1000*(l == 6);
    %     ref.lmax = 6;
    %     ref.kmax = inf;
    
    % # REFERENCE CASE 2
    
    fun.ref.x = @(k,l) 1000*cos(2*pi/50*k);
    fun.ref.y = @(k,l) 1000*sin(2*pi/50*k);
    ref.lmax = inf;
    ref.kmax = 100;
    
    fun.body.bodyRotX = @(j,k,Nsteps) 0*pi/6*sin(j/Nsteps*2*pi);
    fun.body.bodyRotY = @(j,k,Nsteps) 0*pi/6*sin(j/Nsteps*2*pi);
    fun.body.bodyRotZ = @(j,k,Nsteps) 0*pi/6*sin(j/Nsteps*2*pi);
    fun.body.bodyPosX = @(j,k,Nsteps) 0*40*cos(j/Nsteps*2*pi);
    fun.body.bodyPosY = @(j,k,Nsteps) 0*40*sin(j/Nsteps*2*pi);
    fun.body.bodyPosZ = @(j,k,Nsteps) 0*40*sin(j/Nsteps*2*pi);
    
    fun.body.absbodyPosX = @(j,k,Nsteps) 0*40*cos(j/Nsteps*2*pi);
    fun.body.absbodyPosY = @(j,k,Nsteps) 0*40*sin(j/Nsteps*2*pi);
    fun.body.absbodyPosZ = @(j,k,Nsteps) 0*40*sin(j/Nsteps*2*pi);
    
end

% mov.liftHeight = 35; %[mm]
% mov.liftHeight = 35; %[mm]
mov.liftHeight = 60; %[mm]
