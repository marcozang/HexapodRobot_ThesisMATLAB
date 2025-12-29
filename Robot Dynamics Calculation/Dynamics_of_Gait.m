%%% This script calculates the torques of the motors required to move the
%%% robot as described in the Movement Simulation

load('Formulas')
run('Additional_Robot_Data')

%% Kinmodel Caller

temp.gaitend = vars.Nloops;

dynres.tmax = 0;

for k = 1:temp.gaitend
    
    temp.wbar = waitbar(k/temp.gaitend);
    
    temp.Nsteps = (numel(fieldnames(data.(['gait' num2str(k)]))) - 3)/3;
    
    for j = 1:temp.Nsteps
        
        run('KinModel')
        
        dynres.(['gait' num2str(k)]).(['x' num2str(j)]) = dynamics.x(:,1:length(dynamics.time));
        dynres.(['gait' num2str(k)]).(['angles' num2str(j)]) = dynamics.angles(:,1:length(dynamics.time));
        dynres.(['gait' num2str(k)]).(['Torque' num2str(j)]) = dynamics.Torque(:,1:length(dynamics.time));
        dynres.(['gait' num2str(k)]).(['Tg' num2str(j)]) = dynamics.auxtorques.tg(:,1:length(dynamics.time));
        dynres.(['gait' num2str(k)]).(['Tmg' num2str(j)]) = dynamics.auxtorques.tmg(:,1:length(dynamics.time));
        
        dynres.tmax = dynres.tmax + dynamics.sim.tmax;
        
    end
    
end

dynres.time = 0:dynamics.sim.dt:dynres.tmax;

%

close(temp.wbar)

%% Stitching Vectors Toghether

dynres.x = dynres.gait1.x1(:,1);
dynres.angles = dynres.gait1.angles1(:,1);
dynres.Torque = dynres.gait1.Torque1(:,1);
dynres.Tg = dynres.gait1.Tg1(:,1);
dynres.Tmg = dynres.gait1.Tmg1(:,1);

for k = 1:temp.gaitend
    
    temp.Nsteps = (numel(fieldnames(data.(['gait' num2str(k)]))) - 3)/3;
    
    for j = 1:temp.Nsteps
        
        dynres.x = horzcat(dynres.x,dynres.(['gait' num2str(k)]).(['x' num2str(j)])(:,2:end));
        dynres.angles = horzcat(dynres.angles,dynres.(['gait' num2str(k)]).(['angles' num2str(j)])(:,2:end));
        dynres.Torque = horzcat(dynres.Torque,dynres.(['gait' num2str(k)]).(['Torque' num2str(j)])(:,2:end));
        dynres.Tg = horzcat(dynres.Tg,dynres.(['gait' num2str(k)]).(['Tg' num2str(j)])(:,2:end));
        dynres.Tmg = horzcat(dynres.Tmg,dynres.(['gait' num2str(k)]).(['Tmg' num2str(j)])(:,2:end));
        
    end
    
end

%% Redying Vectors to Simscape Environment

% time = dynres.time;
% tmax = dynres.tmax;
% 
% angles = horzcat(zeros(18,1),dynres.angles);

dim.initialZ = 97;

% run('Simscape_Robot_Data')
