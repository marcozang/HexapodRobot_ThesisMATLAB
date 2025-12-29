%%% Inverse Kinematics

%% Body Rotation and Position Matrices Definition

temp.bodydisp.rotz = [cos(temp.body.bodyRotZ) -sin(temp.body.bodyRotZ) 0 0 ;
    sin(temp.body.bodyRotZ) cos(temp.body.bodyRotZ) 0 0 ;
    0 0 1 0 ;
    0 0 0 1];

temp.bodydisp.roty = [cos(temp.body.bodyRotY) 0 sin(temp.body.bodyRotY) 0 ;
    0 1 0 0 ;
    -sin(temp.body.bodyRotY) 0 cos(temp.body.bodyRotY) 0 ;
    0 0 0 1];

temp.bodydisp.rotx = [1 0 0 0 ;
    0 cos(temp.body.bodyRotX) -sin(temp.body.bodyRotX) 0 ;
    0 sin(temp.body.bodyRotX) cos(temp.body.bodyRotX) 0 ;
    0 0 0 1];


temp.bodydisp.movbody = [1 0 0 temp.body.bodyPosX ;
    0 1 0 temp.body.bodyPosY ;
    0 0 1 temp.body.bodyPosZ ;
    0 0 0 1];

TMatr.(['gait' num2str(k)]).(['M' num2str(j)]) = (globalCS.M_globalbody*(temp.bodydisp.movbody*temp.bodydisp.rotz*temp.bodydisp.roty*temp.bodydisp.rotx)/globalCS.M_globalbody);

%% Position of the Pushing Legs regarding Body Position and Inclination

TMatr.(['gait' num2str(k)]).(['Q' num2str(j)]) = eval(['TMatr.gait' num2str(k) '.M' num2str(j)]);
TMatr.(['gait' num2str(k)]).(['BQ' num2str(j)]) = inv(globalCS.M_globalbody)*eval(['TMatr.gait' num2str(k) '.Q' num2str(j)])*globalCS.M_globalbody;

for i = 1:6
    
    temp.LQter = eval(['bodyCS.M_bodyleg' num2str(i)])\inv(eval(['TMatr.gait' num2str(k) '.BQ' num2str(j)]))*eval(['bodyCS.M_bodyleg' num2str(i)]);
    
    temp.dummy = temp.LQter*[eval(['temp.reqold.leg' num2str(i) '.x']) ; eval(['temp.reqold.leg' num2str(i) '.y']) ; eval(['temp.reqold.leg' num2str(i) '.z']) ; 1];
    
    temp.req.(['leg' num2str(i)]).x = temp.dummy(1);
    temp.req.(['leg' num2str(i)]).y = temp.dummy(2);
    temp.req.(['leg' num2str(i)]).z = temp.dummy(3);
    
end

%% Inverse Kinematics for Body and Legs

for i = 1:6
    
    temp.sol = legIK(eval(['temp.req.leg' num2str(i) '.x']),eval(['temp.req.leg' num2str(i) '.y']),eval(['temp.req.leg' num2str(i) '.z']),dim.lc,dim.lf,dim.lt);
    
    temp.sol.coxa = -temp.sol.coxa; % Coxa angle needs to be converted into body CS
    
    temp.angles.(['theta' num2str(i)]) = temp.sol.coxa - dim.posits.(['pos' num2str(i)]).epsilon;
    temp.angles.(['phi' num2str(i)]) = -(temp.sol.femur - pi/2);
    temp.angles.(['psi' num2str(i)]) = pi - temp.sol.tibia;
    
end
