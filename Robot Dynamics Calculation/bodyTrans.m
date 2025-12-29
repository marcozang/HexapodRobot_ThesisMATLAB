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
