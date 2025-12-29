%%% CONTROLLING THE MOTORS

%% Reading Current Positions of the Motors

for t = 1:18
    
    control.(['pos' num2str(t)])(y) = read2ByteTxRx(motor.port_num, motor.PROTOCOL_VERSION, t, motor.ADDR_MX_PRESENT_POSITION);
    
end

%% Converting the Reference Angles to Servo input

for i = 1:6
    
    control.(['goal' num2str(model2servoid(i,'coxa'))]) = rad2servo(data.(['gait' num2str(k)]).(['angles' num2str(j)]).(['theta' num2str(i)]),i,'coxa');
    control.(['goal' num2str(model2servoid(i,'femur'))]) = rad2servo(data.(['gait' num2str(k)]).(['angles' num2str(j)]).(['phi' num2str(i)]),i,'femur');
    control.(['goal' num2str(model2servoid(i,'tibia'))]) = rad2servo(data.(['gait' num2str(k)]).(['angles' num2str(j)]).(['psi' num2str(i)]),i,'tibia');
    
end

%% Calculating Maximum Velocities

temp.loweringphase = sum(data.(['gait' num2str(k)]).(['legdata' num2str(j)]).isleglowering);
% temp.loweringphase = 0; % Debug purposes, removes force feedback from control loop

% temp.expcoeff = 3*(1 - temp.loweringphase) + 8*temp.loweringphase; % Coefficient of expansion of the cycletime defined by NUKE for the movement
temp.expcoeff = 3*(1 - temp.loweringphase) + 15*temp.loweringphase; % Coefficient of expansion of the cycletime defined by NUKE for the movement

control.cycleTime = 1e-3*data.(['gait' num2str(k)]).gaitData.tranTime*temp.expcoeff;

for t = 1:18
    
    control.(['speed' num2str(t)]) = ceil(((abs(eval(['control.goal' num2str(t)]) - eval(['control.pos' num2str(t) '(y)']))*motor.ANGLE_UNIT)/control.cycleTime)/motor.SPEED_UNIT);
    
end

%% Setting Maximum Velocities

for t = 1:18
    
    groupSyncWriteAddParam(motor.group_num_speed, t, control.(['speed' num2str(t)]), motor.LEN_MX_MOVING_SPEED);
    
end

% Write synchronously the speed limit into the motor RAM address
groupSyncWriteTxPacket(motor.group_num_speed);

% Clear syncwrite parameter storage
groupSyncWriteClearParam(motor.group_num_speed);

%% Writing Servo Reference Angles

for t = 1:18
    
    groupSyncWriteAddParam(motor.group_num_goal, t, control.(['goal' num2str(t)]), motor.LEN_MX_GOAL_POSITION);
    
end

% Write synchronously the goal position into the motor RAM address
groupSyncWriteTxPacket(motor.group_num_goal);

% Clear syncwrite parameter storage
groupSyncWriteClearParam(motor.group_num_goal);

%% Wait for Motors to Finish

temp.legslowering = find(data.(['gait' num2str(k)]).(['legdata' num2str(j)]).isleglowering);

% Following loop divides into a case where legs are lowering (and therefore
% searching for ground, and the case where legs are rising, which is pure
% feedforward

if temp.loweringphase == 0
    
    y = 1;
    
    while 1
        
        for t = 1:18
            
            control.(['pos' num2str(t)])(y) = read2ByteTxRx(motor.port_num, motor.PROTOCOL_VERSION, t, motor.ADDR_MX_PRESENT_POSITION);
            control.(['mov' num2str(t)]) = abs(eval(['control.goal' num2str(t)]) - eval(['control.pos' num2str(t) '(y)'])) > motor.DXL_MOVING_STATUS_THRESHOLD;
            
            control.(['load' num2str(t)])(y) = loadadjust(read2ByteTxRx(motor.port_num, motor.PROTOCOL_VERSION, t, motor.ADDR_MX_TORQUE_LOAD),t);
            
        end
        
        for t = 1:18
            outvars.(['pos' num2str(t)])(o) = control.(['pos' num2str(t)])(y);
        end
        
        % Control if robot is not able to finish movement because has
        % reached saturation
        
        if y > 5
            for t = 1:18
                if control.(['mov' num2str(t)]) ~= 0
                    temp.dummy = [control.(['pos' num2str(t)])(y-1) control.(['pos' num2str(t)])(y-2) control.(['pos' num2str(t)])(y-3) control.(['pos' num2str(t)])(y-4)];
                    if sum(abs(temp.dummy - control.(['pos' num2str(t)])(y))) == 0
                        disp(['motor ' num2str(t) ' reached limit condition']) % Debug purposes...
                        control.(['mov' num2str(t)]) = 0;
                    end
                end
            end
        end
        
        % Wait for all motors to stop moving
        
        control.moving_tot = control.mov1 + control.mov2 + control.mov3 + control.mov4 + control.mov5 + control.mov6 + control.mov7 + control.mov8 + control.mov9 + control.mov10 + control.mov11 + control.mov12 + control.mov13 + control.mov14 + control.mov15 + control.mov16 + control.mov17 + control.mov18;
        
        if control.moving_tot == 0
            break
        end
        
        y = y + 1;
        o = o + 1;
        
    end
    
else
    
    % Clear loadfemur variable, where load values for force feedback are
    % stored
    
    for i = temp.legslowering
        
        control.(['loadfemur' num2str(i)]) = [];
        
    end
    
    while isempty(temp.legslowering) == 0
        
        for i = temp.legslowering
            
            t = model2servoid(i,'femur'); % Loads servo id for the femur of the leg is currently inspecting
            
            % Assess leg motor positions and calculate whether or not is
            % moving
            
            control.(['pos' num2str(model2servoid(i,'coxa'))])(y) = read2ByteTxRx(motor.port_num, motor.PROTOCOL_VERSION, model2servoid(i,'coxa'), motor.ADDR_MX_PRESENT_POSITION);
            control.(['pos' num2str(model2servoid(i,'femur'))])(y) = read2ByteTxRx(motor.port_num, motor.PROTOCOL_VERSION, model2servoid(i,'femur'), motor.ADDR_MX_PRESENT_POSITION);
            control.(['pos' num2str(model2servoid(i,'tibia'))])(y) = read2ByteTxRx(motor.port_num, motor.PROTOCOL_VERSION, model2servoid(i,'tibia'), motor.ADDR_MX_PRESENT_POSITION);
            control.(['movleg' num2str(i)]) = (abs(eval(['control.goal' num2str(model2servoid(i,'coxa'))]) - eval(['control.pos' num2str(model2servoid(i,'coxa')) '(y)'])) > motor.DXL_MOVING_STATUS_THRESHOLD) + (abs(eval(['control.goal' num2str(model2servoid(i,'femur'))]) - eval(['control.pos' num2str(model2servoid(i,'femur')) '(y)'])) > motor.DXL_MOVING_STATUS_THRESHOLD) + (abs(eval(['control.goal' num2str(model2servoid(i,'tibia'))]) - eval(['control.pos' num2str(model2servoid(i,'tibia')) '(y)'])) > motor.DXL_MOVING_STATUS_THRESHOLD);
            
            temp.auxvec = [model2servoid(i,'coxa') , model2servoid(i,'femur') , model2servoid(i,'tibia')];
            for n = 1:3
                outvars.(['pos' num2str(temp.auxvec(n))])(o) = control.(['pos' num2str(model2servoid(i,'coxa'))])(y)*(n==1) + control.(['pos' num2str(model2servoid(i,'femur'))])(y)*(n==2) + control.(['pos' num2str(model2servoid(i,'tibia'))])(y)*(n==3);
            end
            
            % Dynamic Model is now launched. Works real time and gives a
            % reference on the value of the load the motor should see when
            % reaching ground. For consistency a threshold of half the load
            % needed is used as a reference.
            
            run('KinModel')
            
            temp.loadtresh = dynamics.torque(3*(i-1) + 2,1)/motor.DXL_MAXIMUM_LOAD*1023*0.3;
            temp.loadtresh = max(temp.loadtresh,1); % Since motors very often gets stuck on zero feedback, a negative treshold while still dynamically accurate is way too much biased towards errors
            
            % Debug purposes...
            
%             disp(num2str(temp.loadtresh))
            
%             if (i == 5 || i == 6) && temp.loadtresh < 0
%             disp(num2str(temp.loadtresh))
%             end
            
            % Load of the motor is inspected and compared to one predicted.
            % If it thinks to have touched ground, then the loop is
            % activated.
            
            control.(['loadfemur' num2str(i)])(y) = loadadjust(read2ByteTxRx(motor.port_num, motor.PROTOCOL_VERSION, t, motor.ADDR_MX_TORQUE_LOAD),t);
            control.(['touch' num2str(i)]) = control.(['loadfemur' num2str(i)])(y) >= temp.loadtresh;
             
            if control.(['touch' num2str(i)]) == 1
                
                temp.extracorsa = [0 0 3 0]'; % Extracorsa to be used to assure load from motors is retained when imposing motor full stop
%                 temp.extracorsa = [0 0 2 0]'; % Extracorsa to be used to assure load from motors is retained when imposing motor full stop
                
%                 disp('debug code') % Debug Purposes...
                
                % Motor is stopped where it is. This allows for us to
                % double check if the load is actual or if it was just a
                % fluke.
                
                temp.dummy2.coxa = read2ByteTxRx(motor.port_num, motor.PROTOCOL_VERSION, model2servoid(i,'coxa'), motor.ADDR_MX_PRESENT_POSITION);
                temp.dummy2.femur = read2ByteTxRx(motor.port_num, motor.PROTOCOL_VERSION, model2servoid(i,'femur'), motor.ADDR_MX_PRESENT_POSITION);
                temp.dummy2.tibia = read2ByteTxRx(motor.port_num, motor.PROTOCOL_VERSION, model2servoid(i,'tibia'), motor.ADDR_MX_PRESENT_POSITION);
                
                temp.dummy3 = Leg_Position(servo2rad(temp.dummy2.coxa,i,'coxa'),servo2rad(temp.dummy2.femur,i,'femur'),servo2rad(temp.dummy2.tibia,i,'tibia'),dim,eval(['dim.posits.pos' num2str(i)]));
                temp.dummy = (eval(['bodyCS.M_bodyleg' num2str(i)]))\temp.dummy3.tibia + temp.extracorsa;
                
                % temp.dummy now has stored the req for the leg to be
                % stopped right where it is while still having some
                % extracorsa to bear load. Now angles are calculated and
                % written into motors RAM.
                
                temp.sol = legIK(temp.dummy(1),temp.dummy(2),temp.dummy(3),dim.lc,dim.lf,dim.lt);
                temp.sol.coxa = -temp.sol.coxa; % Coxa angle needs to be converted into body CS
                
                temp.angles.(['theta' num2str(i)]) = temp.sol.coxa - dim.posits.(['pos' num2str(i)]).epsilon;
                temp.angles.(['phi' num2str(i)]) = -(temp.sol.femur - pi/2);
                temp.angles.(['psi' num2str(i)]) = pi - temp.sol.tibia;
                
                groupSyncWriteAddParam(motor.group_num_goal, model2servoid(i,'coxa'), rad2servo(temp.angles.(['theta' num2str(i)]),i,'coxa'), motor.LEN_MX_GOAL_POSITION);
                groupSyncWriteAddParam(motor.group_num_goal, model2servoid(i,'femur'), rad2servo(temp.angles.(['phi' num2str(i)]),i,'femur'), motor.LEN_MX_GOAL_POSITION);
                groupSyncWriteAddParam(motor.group_num_goal, model2servoid(i,'tibia'), rad2servo(temp.angles.(['psi' num2str(i)]),i,'tibia'), motor.LEN_MX_GOAL_POSITION);
                
                % Write synchronously the goal position into the motor RAM address
                groupSyncWriteTxPacket(motor.group_num_goal);
                
                % Clear syncwrite parameter storage
                groupSyncWriteClearParam(motor.group_num_goal);
                
                % Double checking load
                % A pause is needed to stop the motor completely. A
                % gaussian function is used as the motor is way more
                % unstable at giving low values than it is at giving high
                % ones.
                
%                 pause(0.3)
                temp.sigma = 100;
                temp.pausef = @(x) 250/(temp.sigma*sqrt(2*pi))*exp(-0.5*(x/temp.sigma).^2);
                pause(0.35*temp.pausef(temp.loadtresh))
                
                control.(['loadfemur' num2str(i)])(y) = loadadjust(read2ByteTxRx(motor.port_num, motor.PROTOCOL_VERSION, t, motor.ADDR_MX_TORQUE_LOAD),t);
                control.(['touch' num2str(i)]) = control.(['loadfemur' num2str(i)])(y) >= temp.loadtresh;
                
                % If doublecheck is positive then the motor it is thought
                % of having touched ground. It is stopped where it is and
                % the req is stored in memory to account for the unforseen
                % terrain.
                
                if control.(['touch' num2str(i)]) == 1
                    
                    disp(['leg ' num2str(i) ' found terrain']) % Debug purposes...
                    
                    temp.dummy3 = Leg_Position(servo2rad(temp.dummy2.coxa,i,'coxa'),servo2rad(temp.dummy2.femur,i,'femur'),servo2rad(temp.dummy2.tibia,i,'tibia'),dim,eval(['dim.posits.pos' num2str(i)]));
                    temp.dummy = inv(eval(['bodyCS.M_bodyleg' num2str(i)]))*temp.dummy3.tibia;
                    
                    temp.req.(['leg' num2str(i)]).x = temp.dummy(1);
                    temp.req.(['leg' num2str(i)]).y = temp.dummy(2);
                    temp.req.(['leg' num2str(i)]).z = temp.dummy(3);
                    
                    % Leg is removed from the list of legs lowering. Its
                    % motor is no longer calle again from the force
                    % feedback loop.
                    
                    temp.legslowering(find(temp.legslowering == i)) = [];
                    
                else
                    
                    % False Positive
                    
                    control.(['touch' num2str(i)]) = 0;
                    
                    % We reset the motor to its previous stage. Will check
                    % for terrain again as normal.
                    
                    groupSyncWriteAddParam(motor.group_num_goal, model2servoid(i,'coxa'), control.(['goal' num2str(model2servoid(i,'coxa'))]), motor.LEN_MX_GOAL_POSITION);
                    groupSyncWriteAddParam(motor.group_num_goal, model2servoid(i,'femur'), control.(['goal' num2str(model2servoid(i,'femur'))]), motor.LEN_MX_GOAL_POSITION);
                    groupSyncWriteAddParam(motor.group_num_goal, model2servoid(i,'tibia'), control.(['goal' num2str(model2servoid(i,'tibia'))]), motor.LEN_MX_GOAL_POSITION);
                    
                    % Write synchronously the goal position into the motor RAM address
                    groupSyncWriteTxPacket(motor.group_num_goal);
                    
                    % Clear syncwrite parameter storage
                    groupSyncWriteClearParam(motor.group_num_goal);
                    
                end
                
            end
            
            % Loop for the case where the motor stops because has reached
            % reference condition but still hasn't found ground based on
            % load. Reference is adjourned by adding some space downwards.
            
            if control.(['movleg' num2str(i)]) == 0 && control.(['touch' num2str(i)]) == 0
                
                disp(['leg ' num2str(i) ' did not find terrain, retrying..']) % Debug purposes...
                
                % Updating req
                
                temp.req.(['leg' num2str(i)]).z = temp.req.(['leg' num2str(i)]).z + 10;
                
                % Recomputing necessary angles
                
                temp.sol = legIK(eval(['temp.req.leg' num2str(i) '.x']),eval(['temp.req.leg' num2str(i) '.y']),eval(['temp.req.leg' num2str(i) '.z']),dim.lc,dim.lf,dim.lt);
                temp.sol.coxa = -temp.sol.coxa; % Coxa angle needs to be converted into body CS
                
                temp.angles.(['theta' num2str(i)]) = temp.sol.coxa - dim.posits.(['pos' num2str(i)]).epsilon;
                temp.angles.(['phi' num2str(i)]) = -(temp.sol.femur - pi/2);
                temp.angles.(['psi' num2str(i)]) = pi - temp.sol.tibia;
                
                % Writing angles
                
                groupSyncWriteAddParam(motor.group_num_speed, model2servoid(i,'coxa'), 20, motor.LEN_MX_MOVING_SPEED);
                groupSyncWriteAddParam(motor.group_num_speed, model2servoid(i,'femur'), 20, motor.LEN_MX_MOVING_SPEED);
                groupSyncWriteAddParam(motor.group_num_speed, model2servoid(i,'tibia'), 20, motor.LEN_MX_MOVING_SPEED);
                
                % Write synchronously the speed limit into the motor RAM address
                groupSyncWriteTxPacket(motor.group_num_speed);
                
                % Clear syncwrite parameter storage
                groupSyncWriteClearParam(motor.group_num_speed);
                
                % Updating goal for motors
                
                control.(['goal' num2str(model2servoid(i,'coxa'))]) = rad2servo(temp.angles.(['theta' num2str(i)]),i,'coxa');
                control.(['goal' num2str(model2servoid(i,'femur'))]) = rad2servo(temp.angles.(['phi' num2str(i)]),i,'femur');
                control.(['goal' num2str(model2servoid(i,'tibia'))]) = rad2servo(temp.angles.(['psi' num2str(i)]),i,'tibia');
                
                groupSyncWriteAddParam(motor.group_num_goal, model2servoid(i,'coxa'), control.(['goal' num2str(model2servoid(i,'coxa'))]), motor.LEN_MX_GOAL_POSITION);
                groupSyncWriteAddParam(motor.group_num_goal, model2servoid(i,'femur'), control.(['goal' num2str(model2servoid(i,'femur'))]), motor.LEN_MX_GOAL_POSITION);
                groupSyncWriteAddParam(motor.group_num_goal, model2servoid(i,'tibia'), control.(['goal' num2str(model2servoid(i,'tibia'))]), motor.LEN_MX_GOAL_POSITION);
                
                % Write synchronously the goal position into the motor RAM address
                groupSyncWriteTxPacket(motor.group_num_goal);
                
                % Clear syncwrite parameter storage
                groupSyncWriteClearParam(motor.group_num_goal);
                
            end
            
        end
        
        o = o + 1;
        
    end
    
end
