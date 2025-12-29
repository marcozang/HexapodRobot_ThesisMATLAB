
dynamics.matrices.AA = dynamics.temp.legpush(1)*dynamics.fun.A(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.BB = dynamics.temp.legpush(1)*kronecker(diag([1 0 0 0 0 0]),dynamics.fun.B(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1));

dynamics.matrices.dAAdqa = dynamics.temp.legpush(1)*[kronecker([1 0 0 0 0 0]',dynamics.fun.dAdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1)) ;
    kronecker([1 0 0 0 0 0]',dynamics.fun.dAdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lf,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1)) ;
    kronecker([1 0 0 0 0 0]',dynamics.fun.dAdpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1))];

dynamics.matrices.dAAdposx = dynamics.temp.legpush(1)*dynamics.fun.dAdposx();
dynamics.matrices.dAAdposy = dynamics.temp.legpush(1)*dynamics.fun.dAdposy();
dynamics.matrices.dAAdposz = dynamics.temp.legpush(1)*dynamics.fun.dAdposz();
dynamics.matrices.dAAdrotx = dynamics.temp.legpush(1)*dynamics.fun.dAdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dAAdroty = dynamics.temp.legpush(1)*dynamics.fun.dAdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dAAdrotz = dynamics.temp.legpush(1)*dynamics.fun.dAdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);

dynamics.matrices.dBBdqa = dynamics.temp.legpush(1)*[kronecker(diag([1 0 0 0 0 0]),dynamics.fun.dBdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1)) ;
    kronecker(diag([1 0 0 0 0 0]),dynamics.fun.dBdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lf,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1)) ;
    kronecker(diag([1 0 0 0 0 0]),dynamics.fun.dBdpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1))];

dynamics.matrices.dBBdposx = dynamics.temp.legpush(1)*kronecker(diag([1 0 0 0 0 0]),dynamics.fun.dBdposx());
dynamics.matrices.dBBdposy = dynamics.temp.legpush(1)*kronecker(diag([1 0 0 0 0 0]),dynamics.fun.dBdposy());
dynamics.matrices.dBBdposz = dynamics.temp.legpush(1)*kronecker(diag([1 0 0 0 0 0]),dynamics.fun.dBdposz());
dynamics.matrices.dBBdrotx = dynamics.temp.legpush(1)*kronecker(diag([1 0 0 0 0 0]),dynamics.fun.dBdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1));
dynamics.matrices.dBBdroty = dynamics.temp.legpush(1)*kronecker(diag([1 0 0 0 0 0]),dynamics.fun.dBdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1));
dynamics.matrices.dBBdrotz = dynamics.temp.legpush(1)*kronecker(diag([1 0 0 0 0 0]),dynamics.fun.dBdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,dim.lt,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1));


for i = 2:6
    
    temp.dummy = zeros(6,1);
    temp.dummy(i) = 1;
    
    %
    
    dynamics.matrices.AA = vertcat(dynamics.matrices.AA,dynamics.temp.legpush(i)*dynamics.fun.A(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lc,dim.lf,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)]),dim.posits.(['pos' num2str(i)]).x,dim.posits.(['pos' num2str(i)]).y,dim.posits.(['pos' num2str(i)]).z));
    dynamics.matrices.BB = dynamics.matrices.BB + kronecker(diag(temp.dummy),dynamics.temp.legpush(i)*dynamics.fun.B(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lc,dim.lf,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)])));
    
    %
    
    dynamics.matrices.dAAdqa = vertcat(dynamics.matrices.dAAdqa,dynamics.temp.legpush(i)*[kronecker(temp.dummy,dynamics.fun.dAdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lc,dim.lf,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)]))) ;
        kronecker(temp.dummy,dynamics.fun.dAdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lf,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)]))) ;
        kronecker(temp.dummy,dynamics.fun.dAdpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)])))]);
    
    dynamics.matrices.dAAdposx = vertcat(dynamics.matrices.dAAdposx,dynamics.temp.legpush(i)*dynamics.fun.dAdposx());
    dynamics.matrices.dAAdposy = vertcat(dynamics.matrices.dAAdposy,dynamics.temp.legpush(i)*dynamics.fun.dAdposy());
    dynamics.matrices.dAAdposz = vertcat(dynamics.matrices.dAAdposz,dynamics.temp.legpush(i)*dynamics.fun.dAdposz());
    dynamics.matrices.dAAdrotx = vertcat(dynamics.matrices.dAAdrotx,dynamics.temp.legpush(i)*dynamics.fun.dAdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lc,dim.lf,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)]),dim.posits.(['pos' num2str(i)]).y,dim.posits.(['pos' num2str(i)]).z));
    dynamics.matrices.dAAdroty = vertcat(dynamics.matrices.dAAdroty,dynamics.temp.legpush(i)*dynamics.fun.dAdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lc,dim.lf,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)]),dim.posits.(['pos' num2str(i)]).x,dim.posits.(['pos' num2str(i)]).y,dim.posits.(['pos' num2str(i)]).z));
    dynamics.matrices.dAAdrotz = vertcat(dynamics.matrices.dAAdrotz,dynamics.temp.legpush(i)*dynamics.fun.dAdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lc,dim.lf,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)]),dim.posits.(['pos' num2str(i)]).x,dim.posits.(['pos' num2str(i)]).y,dim.posits.(['pos' num2str(i)]).z));
    
    dynamics.matrices.dBBdqa = vertcat(dynamics.matrices.dBBdqa,dynamics.temp.legpush(i)*[kronecker(diag(temp.dummy),dynamics.fun.dBdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lc,dim.lf,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)]))) ;
        kronecker(diag(temp.dummy),dynamics.fun.dBdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lf,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)]))) ;
        kronecker(diag(temp.dummy),dynamics.fun.dBdpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)])))]);
    
    dynamics.matrices.dBBdposx = dynamics.matrices.dBBdposx + kronecker(diag(temp.dummy),dynamics.temp.legpush(i)*dynamics.fun.dBdposx());
    dynamics.matrices.dBBdposy = dynamics.matrices.dBBdposy + kronecker(diag(temp.dummy),dynamics.temp.legpush(i)*dynamics.fun.dBdposy());
    dynamics.matrices.dBBdposz = dynamics.matrices.dBBdposz + kronecker(diag(temp.dummy),dynamics.temp.legpush(i)*dynamics.fun.dBdposz());
    dynamics.matrices.dBBdrotx = dynamics.matrices.dBBdrotx + kronecker(diag(temp.dummy),dynamics.temp.legpush(i)*dynamics.fun.dBdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lc,dim.lf,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)])));
    dynamics.matrices.dBBdroty = dynamics.matrices.dBBdroty + kronecker(diag(temp.dummy),dynamics.temp.legpush(i)*dynamics.fun.dBdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lc,dim.lf,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)])));
    dynamics.matrices.dBBdrotz = dynamics.matrices.dBBdrotz + kronecker(diag(temp.dummy),dynamics.temp.legpush(i)*dynamics.fun.dBdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.(['pos' num2str(i)]).epsilon,dim.lc,dim.lf,dim.lt,temp.angles.(['phi' num2str(i)]),temp.angles.(['psi' num2str(i)]),temp.angles.(['theta' num2str(i)])));
    
end

dynamics.matrices.dAAdqd = [dynamics.matrices.dAAdposx ; dynamics.matrices.dAAdposy ; dynamics.matrices.dAAdposz ; dynamics.matrices.dAAdrotx ; dynamics.matrices.dAAdroty ; dynamics.matrices.dAAdrotz];

dynamics.matrices.dAAdq = [dynamics.matrices.dAAdqa ; dynamics.matrices.dAAdqd];

dynamics.matrices.dBBdqd = [dynamics.matrices.dBBdposx ; dynamics.matrices.dBBdposy ; dynamics.matrices.dBBdposz ; dynamics.matrices.dBBdrotx ; dynamics.matrices.dBBdroty ; dynamics.matrices.dBBdrotz];

dynamics.matrices.dBBdq = [dynamics.matrices.dBBdqa ; dynamics.matrices.dBBdqd];
