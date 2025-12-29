%%% Kinetic Part of the dynamic model

%% Define Initial Position of the Robot

temp.dummy = rotm2eul(TMatr.(['gait' num2str(k)]).(['BM_rel' num2str(j-1)])(1:3,1:3));

temp.body.bodyPosX = TMatr.(['gait' num2str(k)]).(['BM_rel' num2str(j-1)])(1,4);
temp.body.bodyPosY = TMatr.(['gait' num2str(k)]).(['BM_rel' num2str(j-1)])(2,4);
temp.body.bodyPosZ = TMatr.(['gait' num2str(k)]).(['BM_rel' num2str(j-1)])(3,4);
temp.body.bodyRotX = temp.dummy(3);
temp.body.bodyRotY = temp.dummy(2);
temp.body.bodyRotZ = temp.dummy(1);

%%

dynamics.temp.legpush = data.(['gait' num2str(k)]).(['legdata' num2str(j)]).islegpushing;
dynamics.temp.legraise = data.(['gait' num2str(k)]).(['legdata' num2str(j)]).islegraised;
dynamics.temp.legmatrix = kronecker(diag(ones(1,6)),ones(1,3));

%%

for i = 1:6
    
    dynamics.angles(3*(i-1) + 1,1) = data.(['gait' num2str(k)]).(['angles' num2str(j-1)]).(['theta' num2str(i)]);
    dynamics.angles(3*(i-1) + 2,1) = data.(['gait' num2str(k)]).(['angles' num2str(j-1)]).(['phi' num2str(i)]);
    dynamics.angles(3*(i-1) + 3,1) = data.(['gait' num2str(k)]).(['angles' num2str(j-1)]).(['psi' num2str(i)]);
    
end

for i = 1:6
    
    temp.angles.(['theta' num2str(i)]) = dynamics.angles(3*(i-1) + 1,1);
    temp.angles.(['phi' num2str(i)]) = dynamics.angles(3*(i-1) + 2,1);
    temp.angles.(['psi' num2str(i)]) = dynamics.angles(3*(i-1) + 3,1);
    
end

%%

dynamics.temp.cycletimeExpF = 6; % Factor used to Expand the Cycletime
dynamics.sim.tmax = 1e-3*data.(['gait' num2str(k)]).gaitData.tranTime*dynamics.temp.cycletimeExpF;
dynamics.sim.dt = 5e-3;
dynamics.sim.time = 0:dynamics.sim.dt:dynamics.sim.tmax;

% Set Initial Values

dynamics.x(:,1) = [temp.body.bodyPosX temp.body.bodyPosY temp.body.bodyPosZ temp.body.bodyRotX temp.body.bodyRotY temp.body.bodyRotZ]';
dynamics.xp(:,1) = [0 0 0 0 0 0]';

%

dynamics.fun.Fxpp = bodyMotionCalc(dynamics.sim.tmax,TMatr.(['gait' num2str(k)]).(['BQ' num2str(j)]));

[dynamics.fun.Fanglesp , dynamics.fun.Fanglespp] = legMotionCalc(dynamics.sim.tmax,data.(['gait' num2str(k)]).(['angles' num2str(j-1)]),data.(['gait' num2str(k)]).(['angles' num2str(j)]));

%

temp.ind = 1;

for t = dynamics.sim.time
    
%     temp.wbar = waitbar(t/dynamics.sim.tmax);
    
    %
    
    dynamics.xpp(:,temp.ind) = dynamics.fun.Fxpp(t);
    
    %
    
    run('KinAux')
    
    dynamics.matrices.Jinv = -pinv(dynamics.matrices.BB)*dynamics.matrices.AA;
    
    dynamics.anglesp(:,temp.ind) = dynamics.matrices.Jinv*dynamics.xp(:,temp.ind) + diag(dynamics.temp.legraise*dynamics.temp.legmatrix)*dynamics.fun.Fanglesp(t);
    
    dynamics.qp(:,temp.ind) = [dynamics.anglesp(:,temp.ind) ; dynamics.xp(:,temp.ind)];
    
    %
    
    dynamics.matrices.AAp = (kronecker(dynamics.qp(:,temp.ind)',diag(ones(1,size(dynamics.matrices.AA,1))))*dynamics.matrices.dAAdq);
    dynamics.matrices.BBp = (kronecker(dynamics.qp(:,temp.ind)',diag(ones(1,size(dynamics.matrices.BB,1))))*dynamics.matrices.dBBdq);
    
    dynamics.anglespp(:,temp.ind) = -pinv(dynamics.matrices.BB)*(dynamics.matrices.BBp*dynamics.anglesp(:,temp.ind) + dynamics.matrices.AAp*dynamics.xp(:,temp.ind) + dynamics.matrices.AA*dynamics.xpp(:,temp.ind)) + diag(dynamics.temp.legraise*dynamics.temp.legmatrix)*dynamics.fun.Fanglespp(t);
    
    dynamics.qpp(:,temp.ind) = [dynamics.anglespp(:,temp.ind) ; dynamics.xpp(:,temp.ind)];
    
    %
    
    run('DynModel')
    
    dynamics.torques.ta(:,temp.ind) = dynamics.matrices.Ma*dynamics.qpp(:,temp.ind) + (kronecker(dynamics.qp(:,temp.ind)',diag(ones(1,size(dynamics.matrices.Ma,1))))*dynamics.matrices.dMadq - 0.5*kronecker(diag(ones(1,size(dynamics.matrices.Ma,1))),dynamics.qp(:,temp.ind)')*dynamics.matrices.dMdqa)*dynamics.qp(:,temp.ind) + dynamics.matrices.dGdqa;
    dynamics.torques.td(:,temp.ind) = dynamics.matrices.Md*dynamics.qpp(:,temp.ind) + (kronecker(dynamics.qp(:,temp.ind)',diag(ones(1,size(dynamics.matrices.Md,1))))*dynamics.matrices.dMddq - 0.5*kronecker(diag(ones(1,size(dynamics.matrices.Md,1))),dynamics.qp(:,temp.ind)')*dynamics.matrices.dMdqd)*dynamics.qp(:,temp.ind) + dynamics.matrices.dGdqd;
    
    dynamics.torques.tt(:,temp.ind) = 1e-6*(dynamics.torques.ta(:,temp.ind) + (-pinv(dynamics.matrices.AA)*dynamics.matrices.BB)'*dynamics.torques.td(:,temp.ind));
    
    dynamics.auxtorques.tg(:,temp.ind) = 1e-6*(dynamics.matrices.dGdqa + (-pinv(dynamics.matrices.AA)*dynamics.matrices.BB)'*dynamics.matrices.dGdqd);
    dynamics.auxtorques.tmg(:,temp.ind) = 1e-6*(dynamics.matrices.Ma*dynamics.qpp(:,temp.ind) + dynamics.matrices.dGdqa + (-pinv(dynamics.matrices.AA)*dynamics.matrices.BB)'*(dynamics.matrices.dGdqd + dynamics.matrices.Md*dynamics.qpp(:,temp.ind)));
%     dynamics.auxtorques.tmg(:,temp.ind) = 1e-6*(dynamics.matrices.Ma*dynamics.qpp(:,temp.ind) + (-pinv(dynamics.matrices.AA)*dynamics.matrices.BB)'*(dynamics.matrices.Md*dynamics.qpp(:,temp.ind)));
    
    %
    
    dynamics.angles(:,temp.ind+1) =  dynamics.angles(:,temp.ind) + dynamics.anglesp(:,temp.ind)*dynamics.sim.dt + 0.5*dynamics.anglespp(:,temp.ind)*dynamics.sim.dt^2;
    
    dynamics.xp(:,temp.ind+1) = dynamics.xp(:,temp.ind) + dynamics.xpp(:,temp.ind)*dynamics.sim.dt;
    dynamics.x(:,temp.ind+1) = dynamics.x(:,temp.ind) + dynamics.xp(:,temp.ind)*dynamics.sim.dt + 0.5*dynamics.xpp(:,temp.ind)*dynamics.sim.dt^2;
    
    %
    
    for i = 1:6
        
        temp.angles.(['theta' num2str(i)]) = dynamics.angles(3*(i-1) + 1,temp.ind);
        temp.angles.(['phi' num2str(i)]) = dynamics.angles(3*(i-1) + 2,temp.ind);
        temp.angles.(['psi' num2str(i)]) = dynamics.angles(3*(i-1) + 3,temp.ind);
        
    end
    
    temp.body.bodyPosX = dynamics.x(1,temp.ind);
    temp.body.bodyPosY = dynamics.x(2,temp.ind);
    temp.body.bodyPosZ = dynamics.x(3,temp.ind);
    temp.body.bodyRotX = dynamics.x(4,temp.ind);
    temp.body.bodyRotY = dynamics.x(5,temp.ind);
    temp.body.bodyRotZ = dynamics.x(6,temp.ind);
    
%     run('bodyTrans')
%     run('Robot_Visualizator')
%     view(3)
%     drawnow
    
    %
    
    temp.ind = temp.ind + 1;
    
end

% close(temp.wbar)

%% QoL Adjustments

temp.ind = temp.ind - 1;
dynamics.Torque = dynamics.torques.tt;
dynamics.time = dynamics.sim.time;
