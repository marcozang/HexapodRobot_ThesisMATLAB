
dynamics.matrices.AA = dynamics.temp.legpush(1)*dynamics.fun.A(dynamics.body.bodyRotX,dynamics.body.bodyRotY,dynamics.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,dim.lt,dynamics.angles.phi1,dynamics.angles.psi1,dynamics.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.BB = dynamics.temp.legpush(1)*kronecker(diag([1 0 0 0 0 0]),dynamics.fun.B(dynamics.body.bodyRotX,dynamics.body.bodyRotY,dynamics.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,dim.lt,dynamics.angles.phi1,dynamics.angles.psi1,dynamics.angles.theta1));

for p = 2:6
    
    temp.dummy = zeros(6,1);
    temp.dummy(p) = 1;
    
    %
    
    dynamics.matrices.AA = vertcat(dynamics.matrices.AA,dynamics.temp.legpush(p)*dynamics.fun.A(dynamics.body.bodyRotX,dynamics.body.bodyRotY,dynamics.body.bodyRotZ,dim.posits.(['pos' num2str(p)]).epsilon,dim.lc,dim.lf,dim.lt,dynamics.angles.(['phi' num2str(p)]),dynamics.angles.(['psi' num2str(p)]),dynamics.angles.(['theta' num2str(p)]),dim.posits.(['pos' num2str(p)]).x,dim.posits.(['pos' num2str(p)]).y,dim.posits.(['pos' num2str(p)]).z));
    dynamics.matrices.BB = dynamics.matrices.BB + kronecker(diag(temp.dummy),dynamics.temp.legpush(p)*dynamics.fun.B(dynamics.body.bodyRotX,dynamics.body.bodyRotY,dynamics.body.bodyRotZ,dim.posits.(['pos' num2str(p)]).epsilon,dim.lc,dim.lf,dim.lt,dynamics.angles.(['phi' num2str(p)]),dynamics.angles.(['psi' num2str(p)]),dynamics.angles.(['theta' num2str(p)])));
    
    %
    
end
