%%% P Controlled speed

%% Initial Point Generation

temp.body.bodyRotX = fun.body.bodyRotX(1,1,1);
temp.body.bodyRotY = fun.body.bodyRotY(1,1,1);
temp.body.bodyRotZ = fun.body.bodyRotZ(1,1,1);
temp.body.bodyPosX = fun.body.bodyPosX(1,1,1);
temp.body.bodyPosY = fun.body.bodyPosY(1,1,1);
temp.body.bodyPosZ = fun.body.bodyPosZ(1,1,1);

temp.body.absbodyPosX = fun.body.absbodyPosX(1,1,1);
temp.body.absbodyPosY = fun.body.absbodyPosY(1,1,1);
temp.body.absbodyPosZ = fun.body.absbodyPosZ(1,1,1);

temp.firstiter = 1;
run('Inverse_Kinematics')
temp.firstiter = 0;
run('Robot_Visualizator')

TMatr.gait1.M0 = TMatr.gait1.M1;
TMatr.gait1.M_Tr0 = TMatr.gait1.M_Tr1;

TMatr.gait1.BM_rel0 = TMatr.gait1.BM_rel1;
data.gait1.v0 =  temp.v;
data.gait1.angles0 =  temp.angles;
data.gait1.legdata0.islegpushing = temp.islegpushing;
data.gait1.legdata0.islegraised = temp.islegraised;
data.gait1.legdata0.isleglowering = temp.isleglowering;

temp.reqold = temp.req;
temp.gaitold = temp.gait;
temp.bodyold = temp.body;

if ctrl.control == 1
run('Robot_Setup')
end

%% Control Loop

figure(1)

if ctrl.gif.saveasgif == 1
    temp.iter = 1;
end

while(l <= ref.lmax && k <= ref.kmax)
    
    if k==1 || temp.distance > 20
        temp.gaitData = gaitSelect(mov.GaitType);
    else
        temp.gaitData = gaitSelect('NONE');
        l = l + 1;
    end
    
    ref.x = fun.ref.x(k,l);
    ref.y = fun.ref.y(k,l);
    ref.z = terrain.fun(ref.x,ref.y);
    
    temp.Nsteps = temp.gaitData.stepsInCycle;
    
    if k ~=1
        
        TMatr.(['gait' num2str(k)]).M0 = TMatr.(['gait' num2str(k-1)]).(['M' num2str(j)]);
        TMatr.(['gait' num2str(k)]).M_Tr0 = TMatr.(['gait' num2str(k-1)]).(['M_Tr' num2str(j)]);
        
        TMatr.(['gait' num2str(k)]).BM_rel0 = TMatr.(['gait' num2str(k-1)]).(['BM_rel' num2str(j)]);
        data.(['gait' num2str(k)]).v0 =  data.(['gait' num2str(k-1)]).(['v' num2str(j)]);
        data.(['gait' num2str(k)]).angles0 =  data.(['gait' num2str(k-1)]).(['angles' num2str(j)]);
        data.(['gait' num2str(k)]).legdata0.islegpushing = data.(['gait' num2str(k-1)]).(['legdata' num2str(j)]).islegpushing;
        data.(['gait' num2str(k)]).legdata0.islegraised = data.(['gait' num2str(k-1)]).(['legdata' num2str(j)]).islegraised;
        data.(['gait' num2str(k)]).legdata0.isleglowering = data.(['gait' num2str(k-1)]).(['legdata' num2str(j)]).isleglowering;
        
    end
    
    data.bodypos.x(k) = [1 0 0 0]*eval(['TMatr.gait' num2str(k) '.M0'])*globalCS.M_globalbody*[0 ; 0 ; 0 ; 1];
    data.bodypos.y(k) = [0 1 0 0]*eval(['TMatr.gait' num2str(k) '.M0'])*globalCS.M_globalbody*[0 ; 0 ; 0 ; 1];
    data.bodypos.z(k) = [0 0 1 0]*eval(['TMatr.gait' num2str(k) '.M0'])*globalCS.M_globalbody*[0 ; 0 ; 0 ; 1];
    
    temp.dummy = inv(eval(['TMatr.gait' num2str(k) '.M_Tr0']))*[ref.x ; ref.y ; ref.z ; 1];
    
    bodyref.x = temp.dummy(1);
    bodyref.y = temp.dummy(2);
    
    temp.theta = atan2(bodyref.y,bodyref.x);
    temp.distance = sqrt((bodyref.y)^2 + (bodyref.x)^2);
    
    temp.kp = 125*(temp.distance > 125) + temp.distance*(temp.distance <= 125);
    
    mov.Xspeed(k) = temp.kp*cos(temp.theta);
    mov.Yspeed(k) = temp.kp*sin(temp.theta)/2;
    mov.Rspeed(k) = temp.kp*temp.theta/pi/100;
    
    for j = 1:temp.Nsteps
        
        for i = 1:6
            
            temp.gait = temp.gaitData.gaitGen(i,j,k,mov,temp.gait,temp.gaitData);
            
        end
        
        temp.body.bodyRotX = fun.body.bodyRotX(j,k,temp.Nsteps);
        temp.body.bodyRotY = fun.body.bodyRotY(j,k,temp.Nsteps);
        temp.body.bodyRotZ = fun.body.bodyRotZ(j,k,temp.Nsteps);
        temp.body.bodyPosX = fun.body.bodyPosX(j,k,temp.Nsteps);
        temp.body.bodyPosY = fun.body.bodyPosY(j,k,temp.Nsteps);
        temp.body.bodyPosZ = fun.body.bodyPosZ(j,k,temp.Nsteps);
        
        temp.body.absbodyPosX = fun.body.absbodyPosX(j,k,temp.Nsteps);
        temp.body.absbodyPosY = fun.body.absbodyPosY(j,k,temp.Nsteps);
        temp.body.absbodyPosZ = fun.body.absbodyPosZ(j,k,temp.Nsteps);
                
        run('Inverse_Kinematics')
        run('Robot_Visualizator')
        drawnow
        
        temp.bodyterrot = rotm2eul(TMatr.(['gait' num2str(k)]).(['Q_Ter' num2str(j)])(1:3,1:3));
        temp.bodytermov = TMatr.(['gait' num2str(k)]).(['Q_Ter' num2str(j)])(1:3,4);
        
        dynamics.body.bodyRotX = temp.body.bodyRotX + temp.bodyterrot(1);
        dynamics.body.bodyRotY = temp.body.bodyRotY + temp.bodyterrot(2);
        dynamics.body.bodyRotZ = temp.body.bodyRotZ + temp.bodyterrot(3);
        dynamics.body.bodyPosX = temp.body.bodyPosX + temp.bodytermov(1);
        dynamics.body.bodyPosY = temp.body.bodyPosY + temp.bodytermov(2);
        dynamics.body.bodyPosZ = temp.body.bodyPosZ + temp.bodytermov(3);
        
        data.(['gait' num2str(k)]).(['v' num2str(j)]) =  temp.v;
        data.(['gait' num2str(k)]).(['angles' num2str(j)]) = temp.angles;
        data.(['gait' num2str(k)]).gaitData =  temp.gaitData;
        data.(['gait' num2str(k)]).(['legdata' num2str(j)]).islegpushing = temp.islegpushing;
        data.(['gait' num2str(k)]).(['legdata' num2str(j)]).islegraised = temp.islegraised;
        data.(['gait' num2str(k)]).(['legdata' num2str(j)]).isleglowering = temp.isleglowering;
        
		if ctrl.control == 1
            run('RobotController')
        end
        
        temp.reqold = temp.req;
        temp.gaitold = temp.gait;
        temp.bodyold = temp.body;
        
        if ctrl.framebyframe == 0
            pause(ctrl.additionalpause/temp.Nsteps)
        else
            disp('Press Enter to Continue')
            pause
        end
        
    end
    
    k = k + 1;
    
end
