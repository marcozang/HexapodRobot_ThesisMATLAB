%%% Robot Setup

%% Setting Maximum Velocities

for t = 1:18
    
    groupSyncWriteAddParam(motor.group_num_speed, t, 0, motor.LEN_MX_MOVING_SPEED);
    
end

% Write synchronously the speed limit into the motor RAM address
groupSyncWriteTxPacket(motor.group_num_speed);

% Clear syncwrite parameter storage
groupSyncWriteClearParam(motor.group_num_speed);

%% Converting the Reference Angles to Servo control.firstposut

for i = 1:6
    
    control.(['firstpos' num2str(model2servoid(i,'coxa'))]) = rad2servo(temp.angles.(['theta' num2str(i)]),i,'coxa');
    control.(['firstpos' num2str(model2servoid(i,'femur'))]) = rad2servo(temp.angles.(['phi' num2str(i)]),i,'femur');
    control.(['firstpos' num2str(model2servoid(i,'tibia'))]) = rad2servo(temp.angles.(['psi' num2str(i)]),i,'tibia');
    
end

%% Writing Angles into Servos

for t = 1:18
    
    groupSyncWriteAddParam(motor.group_num_goal, t, control.(['firstpos' num2str(t)]), motor.LEN_MX_GOAL_POSITION);
    
end

groupSyncWriteTxPacket(motor.group_num_goal);

% Clear syncwrite parameter storage
groupSyncWriteClearParam(motor.group_num_goal);

%% Waiting for OK

disp('Press Enter to Start')
pause