%%% Reduced Kinematic model

%% Initial Guess for Pushing Legs

dynamics.temp.legpush = ones(6,1);

%% Reading Angles and updating Pushing Legs

for p = 1:6
    
    dynamics.angles.(['theta' num2str(p)]) = servo2rad(control.(['pos' num2str(model2servoid(p,'coxa'))])(y),p,'coxa');
    dynamics.angles.(['phi' num2str(p)]) = servo2rad(control.(['pos' num2str(model2servoid(p,'femur'))])(y),p,'femur');
    dynamics.angles.(['psi' num2str(p)]) = servo2rad(control.(['pos' num2str(model2servoid(p,'tibia'))])(y),p,'tibia');
    
end

for p = temp.legslowering
    
    dynamics.temp.legpush(p) = 0;
    
end

dynamics.temp.legpush(i) = 1; % Assuming inspected leg to have reached ground..

%% Start Dynamic Model

run('KinAux')

dynamics.matrices.Jinv = -pinv(dynamics.matrices.BB)*dynamics.matrices.AA;

run('DynModel')

% Torque vector is stored to be used as a reference for later use.

dynamics.torque = 1e-6*(dynamics.matrices.dGdqa + (-pinv(dynamics.matrices.AA)*dynamics.matrices.BB)'*dynamics.matrices.dGdqd);
