%%%

dynamics.matrices.Jc1 = dynamics.fun.Jcoxa(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,temp.angles.theta1);
dynamics.matrices.Jf1 = dynamics.fun.Jfemur(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,temp.angles.phi1,temp.angles.theta1);
dynamics.matrices.Jt1 = dynamics.fun.Jtibia(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1);
dynamics.matrices.Jjc1 = dynamics.fun.Jjointc(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.Jjf1 = dynamics.fun.Jjointf(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,temp.angles.phi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.Jjt1 = dynamics.fun.Jjointt(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);

%

dynamics.matrices.Jc2 = dynamics.fun.Jcoxa(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,temp.angles.theta2);
dynamics.matrices.Jf2 = dynamics.fun.Jfemur(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,temp.angles.phi2,temp.angles.theta2);
dynamics.matrices.Jt2 = dynamics.fun.Jtibia(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2);
dynamics.matrices.Jjc2 = dynamics.fun.Jjointc(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.Jjf2 = dynamics.fun.Jjointf(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,temp.angles.phi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.Jjt2 = dynamics.fun.Jjointt(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);

%

dynamics.matrices.Jc3 = dynamics.fun.Jcoxa(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,temp.angles.theta3);
dynamics.matrices.Jf3 = dynamics.fun.Jfemur(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,temp.angles.phi3,temp.angles.theta3);
dynamics.matrices.Jt3 = dynamics.fun.Jtibia(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3);
dynamics.matrices.Jjc3 = dynamics.fun.Jjointc(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.Jjf3 = dynamics.fun.Jjointf(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,temp.angles.phi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.Jjt3 = dynamics.fun.Jjointt(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);

%

dynamics.matrices.Jc4 = dynamics.fun.Jcoxa(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,temp.angles.theta4);
dynamics.matrices.Jf4 = dynamics.fun.Jfemur(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,temp.angles.phi4,temp.angles.theta4);
dynamics.matrices.Jt4 = dynamics.fun.Jtibia(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4);
dynamics.matrices.Jjc4 = dynamics.fun.Jjointc(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.Jjf4 = dynamics.fun.Jjointf(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,temp.angles.phi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.Jjt4 = dynamics.fun.Jjointt(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);

%

dynamics.matrices.Jc5 = dynamics.fun.Jcoxa(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,temp.angles.theta5);
dynamics.matrices.Jf5 = dynamics.fun.Jfemur(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,temp.angles.phi5,temp.angles.theta5);
dynamics.matrices.Jt5 = dynamics.fun.Jtibia(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5);
dynamics.matrices.Jjc5 = dynamics.fun.Jjointc(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.Jjf5 = dynamics.fun.Jjointf(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,temp.angles.phi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.Jjt5 = dynamics.fun.Jjointt(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);

%

dynamics.matrices.Jc6 = dynamics.fun.Jcoxa(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,temp.angles.theta6);
dynamics.matrices.Jf6 = dynamics.fun.Jfemur(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,temp.angles.phi6,temp.angles.theta6);
dynamics.matrices.Jt6 = dynamics.fun.Jtibia(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6);
dynamics.matrices.Jjc6 = dynamics.fun.Jjointc(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.Jjf6 = dynamics.fun.Jjointf(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,temp.angles.phi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.Jjt6 = dynamics.fun.Jjointt(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);

%

dynamics.matrices.Jp = dynamics.fun.Jplat(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ);

%%

dynamics.fun.J_1 = @(A,B) [A zeros(6,3) zeros(6,3) zeros(6,3) zeros(6,3) zeros(6,3) B];
dynamics.fun.J_2 = @(A,B) [zeros(6,3) A zeros(6,3) zeros(6,3) zeros(6,3) zeros(6,3) B];
dynamics.fun.J_3 = @(A,B) [zeros(6,3) zeros(6,3) A zeros(6,3) zeros(6,3) zeros(6,3) B];
dynamics.fun.J_4 = @(A,B) [zeros(6,3) zeros(6,3) zeros(6,3) A zeros(6,3) zeros(6,3) B];
dynamics.fun.J_5 = @(A,B) [zeros(6,3) zeros(6,3) zeros(6,3) zeros(6,3) A zeros(6,3) B];
dynamics.fun.J_6 = @(A,B) [zeros(6,3) zeros(6,3) zeros(6,3) zeros(6,3) zeros(6,3) A B];

dynamics.fun.Jplatform = @(A) [zeros(6,3) zeros(6,3) zeros(6,3) zeros(6,3) zeros(6,3) zeros(6,3) A];

%%

dynamics.matrices.M_coxa = [dim.inertia.m_coxa*diag(ones(3,1)) cross(dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa]).' ; cross(dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa]) [dim.inertia.Ixx_coxa dim.inertia.Ixy_coxa dim.inertia.Ixz_coxa ; dim.inertia.Ixy_coxa dim.inertia.Iyy_coxa dim.inertia.Iyz_coxa ; dim.inertia.Ixz_coxa dim.inertia.Iyz_coxa dim.inertia.Izz_coxa]];
dynamics.matrices.M_femur = [dim.inertia.m_femur*diag(ones(3,1)) cross(dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur]).' ; cross(dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur]) [dim.inertia.Ixx_femur dim.inertia.Ixy_femur dim.inertia.Ixz_femur ; dim.inertia.Ixy_femur dim.inertia.Iyy_femur dim.inertia.Iyz_femur ; dim.inertia.Ixz_femur dim.inertia.Iyz_femur dim.inertia.Izz_femur]];
dynamics.matrices.M_tibia = [dim.inertia.m_tibia*diag(ones(3,1)) cross(dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia]).' ; cross(dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia]) [dim.inertia.Ixx_tibia dim.inertia.Ixy_tibia dim.inertia.Ixz_tibia ; dim.inertia.Ixy_tibia dim.inertia.Iyy_tibia dim.inertia.Iyz_tibia ; dim.inertia.Ixz_tibia dim.inertia.Iyz_tibia dim.inertia.Izz_tibia]];
dynamics.matrices.M_platform = [dim.inertia.m_platform*diag(ones(3,1)) cross(dim.inertia.m_platform*[dim.inertia.xg_platform dim.inertia.yg_platform dim.inertia.zg_platform]).' ; cross(dim.inertia.m_platform*[dim.inertia.xg_platform dim.inertia.yg_platform dim.inertia.zg_platform]) [dim.inertia.Ixx_platform dim.inertia.Ixy_platform dim.inertia.Ixz_platform ; dim.inertia.Ixy_platform dim.inertia.Iyy_platform dim.inertia.Iyz_platform ; dim.inertia.Ixz_platform dim.inertia.Iyz_platform dim.inertia.Izz_platform]];

%%

dynamics.matrices.Mcoxa_1 = dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1);
dynamics.matrices.Mfemur_1 = dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1);
dynamics.matrices.Mtibia_1 = dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1);

dynamics.matrices.M1 = dynamics.matrices.Mcoxa_1 + dynamics.matrices.Mfemur_1 + dynamics.matrices.Mtibia_1;

dynamics.matrices.Mcoxa_2 = dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2);
dynamics.matrices.Mfemur_2 = dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2);
dynamics.matrices.Mtibia_2 = dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2);

dynamics.matrices.M2 = dynamics.matrices.Mcoxa_2 + dynamics.matrices.Mfemur_2 + dynamics.matrices.Mtibia_2;

dynamics.matrices.Mcoxa_3 = dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3);
dynamics.matrices.Mfemur_3 = dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3);
dynamics.matrices.Mtibia_3 = dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3);

dynamics.matrices.M3 = dynamics.matrices.Mcoxa_3 + dynamics.matrices.Mfemur_3 + dynamics.matrices.Mtibia_3;

dynamics.matrices.Mcoxa_4 = dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4);
dynamics.matrices.Mfemur_4 = dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4);
dynamics.matrices.Mtibia_4 = dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4);

dynamics.matrices.M4 = dynamics.matrices.Mcoxa_4 + dynamics.matrices.Mfemur_4 + dynamics.matrices.Mtibia_4;

dynamics.matrices.Mcoxa_5 = dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5);
dynamics.matrices.Mfemur_5 = dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5);
dynamics.matrices.Mtibia_5 = dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5);

dynamics.matrices.M5 = dynamics.matrices.Mcoxa_5 + dynamics.matrices.Mfemur_5 + dynamics.matrices.Mtibia_5;

dynamics.matrices.Mcoxa_6 = dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6);
dynamics.matrices.Mfemur_6 = dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6);
dynamics.matrices.Mtibia_6 = dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6);

dynamics.matrices.M6 = dynamics.matrices.Mcoxa_6 + dynamics.matrices.Mfemur_6 + dynamics.matrices.Mtibia_6;

dynamics.matrices.Mplat = dynamics.fun.Jplatform(dynamics.matrices.Jp).'*dynamics.matrices.M_platform*dynamics.fun.Jplatform(dynamics.matrices.Jp);

%%

dynamics.matrices.dJc1dth = dynamics.fun.dJcoxadth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,temp.angles.theta1);
dynamics.matrices.dJc1dphi = dynamics.fun.dJcoxadphi();
dynamics.matrices.dJc1dpsi = dynamics.fun.dJcoxadpsi();
dynamics.matrices.dJc1dposx = dynamics.fun.dJcoxadposx();
dynamics.matrices.dJc1dposy = dynamics.fun.dJcoxadposy();
dynamics.matrices.dJc1dposz = dynamics.fun.dJcoxadposz();
dynamics.matrices.dJc1drotx = dynamics.fun.dJcoxadrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,temp.angles.theta1);
dynamics.matrices.dJc1droty = dynamics.fun.dJcoxadroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,temp.angles.theta1);
dynamics.matrices.dJc1drotz = dynamics.fun.dJcoxadrotz();

dynamics.matrices.dJf1dth = dynamics.fun.dJfemurdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,temp.angles.phi1,temp.angles.theta1);
dynamics.matrices.dJf1dphi = dynamics.fun.dJfemurdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,temp.angles.phi1,temp.angles.theta1);
dynamics.matrices.dJf1dpsi = dynamics.fun.dJfemurdpsi();
dynamics.matrices.dJf1dposx = dynamics.fun.dJfemurdposx();
dynamics.matrices.dJf1dposy = dynamics.fun.dJfemurdposy();
dynamics.matrices.dJf1dposz = dynamics.fun.dJfemurdposz();
dynamics.matrices.dJf1drotx = dynamics.fun.dJfemurdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,temp.angles.phi1,temp.angles.theta1);
dynamics.matrices.dJf1droty = dynamics.fun.dJfemurdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,temp.angles.phi1,temp.angles.theta1);
dynamics.matrices.dJf1drotz = dynamics.fun.dJfemurdrotz();

dynamics.matrices.dJt1dth = dynamics.fun.dJtibiadth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1);
dynamics.matrices.dJt1dphi = dynamics.fun.dJtibiadphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1);
dynamics.matrices.dJt1dpsi = dynamics.fun.dJtibiadpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1);
dynamics.matrices.dJt1dposx = dynamics.fun.dJtibiadposx();
dynamics.matrices.dJt1dposy = dynamics.fun.dJtibiadposy();
dynamics.matrices.dJt1dposz = dynamics.fun.dJtibiadposz();
dynamics.matrices.dJt1drotx = dynamics.fun.dJtibiadrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1);
dynamics.matrices.dJt1droty = dynamics.fun.dJtibiadroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1);
dynamics.matrices.dJt1drotz = dynamics.fun.dJtibiadrotz();

dynamics.matrices.dJjc1dth = dynamics.fun.dJjointcdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dJjc1dphi = dynamics.fun.dJjointcdphi();
dynamics.matrices.dJjc1dpsi = dynamics.fun.dJjointcdpsi();
dynamics.matrices.dJjc1dposx = dynamics.fun.dJjointcdposx();
dynamics.matrices.dJjc1dposy = dynamics.fun.dJjointcdposy();
dynamics.matrices.dJjc1dposz = dynamics.fun.dJjointcdposz();
dynamics.matrices.dJjc1drotx = dynamics.fun.dJjointcdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dJjc1droty = dynamics.fun.dJjointcdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dJjc1drotz = dynamics.fun.dJjointcdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);

dynamics.matrices.dJjf1dth = dynamics.fun.dJjointfdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,temp.angles.phi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dJjf1dphi = dynamics.fun.dJjointfdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,temp.angles.phi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dJjf1dpsi = dynamics.fun.dJjointfdpsi();
dynamics.matrices.dJjf1dposx = dynamics.fun.dJjointfdposx();
dynamics.matrices.dJjf1dposy = dynamics.fun.dJjointfdposy();
dynamics.matrices.dJjf1dposz = dynamics.fun.dJjointfdposz();
dynamics.matrices.dJjf1drotx = dynamics.fun.dJjointfdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,temp.angles.phi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dJjf1droty = dynamics.fun.dJjointfdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,temp.angles.phi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dJjf1drotz = dynamics.fun.dJjointfdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,temp.angles.phi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);

dynamics.matrices.dJjt1dth = dynamics.fun.dJjointtdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dJjt1dphi = dynamics.fun.dJjointtdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dJjt1dpsi = dynamics.fun.dJjointtdpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dJjt1dposx = dynamics.fun.dJjointtdposx();
dynamics.matrices.dJjt1dposy = dynamics.fun.dJjointtdposy();
dynamics.matrices.dJjt1dposz = dynamics.fun.dJjointtdposz();
dynamics.matrices.dJjt1drotx = dynamics.fun.dJjointtdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dJjt1droty = dynamics.fun.dJjointtdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);
dynamics.matrices.dJjt1drotz = dynamics.fun.dJjointtdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z);

%

dynamics.matrices.dJc2dth = dynamics.fun.dJcoxadth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,temp.angles.theta2);
dynamics.matrices.dJc2dphi = dynamics.fun.dJcoxadphi();
dynamics.matrices.dJc2dpsi = dynamics.fun.dJcoxadpsi();
dynamics.matrices.dJc2dposx = dynamics.fun.dJcoxadposx();
dynamics.matrices.dJc2dposy = dynamics.fun.dJcoxadposy();
dynamics.matrices.dJc2dposz = dynamics.fun.dJcoxadposz();
dynamics.matrices.dJc2drotx = dynamics.fun.dJcoxadrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,temp.angles.theta2);
dynamics.matrices.dJc2droty = dynamics.fun.dJcoxadroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,temp.angles.theta2);
dynamics.matrices.dJc2drotz = dynamics.fun.dJcoxadrotz();

dynamics.matrices.dJf2dth = dynamics.fun.dJfemurdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,temp.angles.phi2,temp.angles.theta2);
dynamics.matrices.dJf2dphi = dynamics.fun.dJfemurdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,temp.angles.phi2,temp.angles.theta2);
dynamics.matrices.dJf2dpsi = dynamics.fun.dJfemurdpsi();
dynamics.matrices.dJf2dposx = dynamics.fun.dJfemurdposx();
dynamics.matrices.dJf2dposy = dynamics.fun.dJfemurdposy();
dynamics.matrices.dJf2dposz = dynamics.fun.dJfemurdposz();
dynamics.matrices.dJf2drotx = dynamics.fun.dJfemurdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,temp.angles.phi2,temp.angles.theta2);
dynamics.matrices.dJf2droty = dynamics.fun.dJfemurdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,temp.angles.phi2,temp.angles.theta2);
dynamics.matrices.dJf2drotz = dynamics.fun.dJfemurdrotz();

dynamics.matrices.dJt2dth = dynamics.fun.dJtibiadth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2);
dynamics.matrices.dJt2dphi = dynamics.fun.dJtibiadphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2);
dynamics.matrices.dJt2dpsi = dynamics.fun.dJtibiadpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2);
dynamics.matrices.dJt2dposx = dynamics.fun.dJtibiadposx();
dynamics.matrices.dJt2dposy = dynamics.fun.dJtibiadposy();
dynamics.matrices.dJt2dposz = dynamics.fun.dJtibiadposz();
dynamics.matrices.dJt2drotx = dynamics.fun.dJtibiadrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2);
dynamics.matrices.dJt2droty = dynamics.fun.dJtibiadroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2);
dynamics.matrices.dJt2drotz = dynamics.fun.dJtibiadrotz();

dynamics.matrices.dJjc2dth = dynamics.fun.dJjointcdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.dJjc2dphi = dynamics.fun.dJjointcdphi();
dynamics.matrices.dJjc2dpsi = dynamics.fun.dJjointcdpsi();
dynamics.matrices.dJjc2dposx = dynamics.fun.dJjointcdposx();
dynamics.matrices.dJjc2dposy = dynamics.fun.dJjointcdposy();
dynamics.matrices.dJjc2dposz = dynamics.fun.dJjointcdposz();
dynamics.matrices.dJjc2drotx = dynamics.fun.dJjointcdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.dJjc2droty = dynamics.fun.dJjointcdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.dJjc2drotz = dynamics.fun.dJjointcdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);

dynamics.matrices.dJjf2dth = dynamics.fun.dJjointfdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,temp.angles.phi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.dJjf2dphi = dynamics.fun.dJjointfdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,temp.angles.phi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.dJjf2dpsi = dynamics.fun.dJjointfdpsi();
dynamics.matrices.dJjf2dposx = dynamics.fun.dJjointfdposx();
dynamics.matrices.dJjf2dposy = dynamics.fun.dJjointfdposy();
dynamics.matrices.dJjf2dposz = dynamics.fun.dJjointfdposz();
dynamics.matrices.dJjf2drotx = dynamics.fun.dJjointfdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,temp.angles.phi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.dJjf2droty = dynamics.fun.dJjointfdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,temp.angles.phi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.dJjf2drotz = dynamics.fun.dJjointfdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,temp.angles.phi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);

dynamics.matrices.dJjt2dth = dynamics.fun.dJjointtdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.dJjt2dphi = dynamics.fun.dJjointtdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.dJjt2dpsi = dynamics.fun.dJjointtdpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.dJjt2dposx = dynamics.fun.dJjointtdposx();
dynamics.matrices.dJjt2dposy = dynamics.fun.dJjointtdposy();
dynamics.matrices.dJjt2dposz = dynamics.fun.dJjointtdposz();
dynamics.matrices.dJjt2drotx = dynamics.fun.dJjointtdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.dJjt2droty = dynamics.fun.dJjointtdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);
dynamics.matrices.dJjt2drotz = dynamics.fun.dJjointtdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z);

%

dynamics.matrices.dJc3dth = dynamics.fun.dJcoxadth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,temp.angles.theta3);
dynamics.matrices.dJc3dphi = dynamics.fun.dJcoxadphi();
dynamics.matrices.dJc3dpsi = dynamics.fun.dJcoxadpsi();
dynamics.matrices.dJc3dposx = dynamics.fun.dJcoxadposx();
dynamics.matrices.dJc3dposy = dynamics.fun.dJcoxadposy();
dynamics.matrices.dJc3dposz = dynamics.fun.dJcoxadposz();
dynamics.matrices.dJc3drotx = dynamics.fun.dJcoxadrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,temp.angles.theta3);
dynamics.matrices.dJc3droty = dynamics.fun.dJcoxadroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,temp.angles.theta3);
dynamics.matrices.dJc3drotz = dynamics.fun.dJcoxadrotz();

dynamics.matrices.dJf3dth = dynamics.fun.dJfemurdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,temp.angles.phi3,temp.angles.theta3);
dynamics.matrices.dJf3dphi = dynamics.fun.dJfemurdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,temp.angles.phi3,temp.angles.theta3);
dynamics.matrices.dJf3dpsi = dynamics.fun.dJfemurdpsi();
dynamics.matrices.dJf3dposx = dynamics.fun.dJfemurdposx();
dynamics.matrices.dJf3dposy = dynamics.fun.dJfemurdposy();
dynamics.matrices.dJf3dposz = dynamics.fun.dJfemurdposz();
dynamics.matrices.dJf3drotx = dynamics.fun.dJfemurdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,temp.angles.phi3,temp.angles.theta3);
dynamics.matrices.dJf3droty = dynamics.fun.dJfemurdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,temp.angles.phi3,temp.angles.theta3);
dynamics.matrices.dJf3drotz = dynamics.fun.dJfemurdrotz();

dynamics.matrices.dJt3dth = dynamics.fun.dJtibiadth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3);
dynamics.matrices.dJt3dphi = dynamics.fun.dJtibiadphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3);
dynamics.matrices.dJt3dpsi = dynamics.fun.dJtibiadpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3);
dynamics.matrices.dJt3dposx = dynamics.fun.dJtibiadposx();
dynamics.matrices.dJt3dposy = dynamics.fun.dJtibiadposy();
dynamics.matrices.dJt3dposz = dynamics.fun.dJtibiadposz();
dynamics.matrices.dJt3drotx = dynamics.fun.dJtibiadrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3);
dynamics.matrices.dJt3droty = dynamics.fun.dJtibiadroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3);
dynamics.matrices.dJt3drotz = dynamics.fun.dJtibiadrotz();

dynamics.matrices.dJjc3dth = dynamics.fun.dJjointcdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.dJjc3dphi = dynamics.fun.dJjointcdphi();
dynamics.matrices.dJjc3dpsi = dynamics.fun.dJjointcdpsi();
dynamics.matrices.dJjc3dposx = dynamics.fun.dJjointcdposx();
dynamics.matrices.dJjc3dposy = dynamics.fun.dJjointcdposy();
dynamics.matrices.dJjc3dposz = dynamics.fun.dJjointcdposz();
dynamics.matrices.dJjc3drotx = dynamics.fun.dJjointcdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.dJjc3droty = dynamics.fun.dJjointcdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.dJjc3drotz = dynamics.fun.dJjointcdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);

dynamics.matrices.dJjf3dth = dynamics.fun.dJjointfdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,temp.angles.phi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.dJjf3dphi = dynamics.fun.dJjointfdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,temp.angles.phi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.dJjf3dpsi = dynamics.fun.dJjointfdpsi();
dynamics.matrices.dJjf3dposx = dynamics.fun.dJjointfdposx();
dynamics.matrices.dJjf3dposy = dynamics.fun.dJjointfdposy();
dynamics.matrices.dJjf3dposz = dynamics.fun.dJjointfdposz();
dynamics.matrices.dJjf3drotx = dynamics.fun.dJjointfdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,temp.angles.phi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.dJjf3droty = dynamics.fun.dJjointfdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,temp.angles.phi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.dJjf3drotz = dynamics.fun.dJjointfdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,temp.angles.phi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);

dynamics.matrices.dJjt3dth = dynamics.fun.dJjointtdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.dJjt3dphi = dynamics.fun.dJjointtdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.dJjt3dpsi = dynamics.fun.dJjointtdpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.dJjt3dposx = dynamics.fun.dJjointtdposx();
dynamics.matrices.dJjt3dposy = dynamics.fun.dJjointtdposy();
dynamics.matrices.dJjt3dposz = dynamics.fun.dJjointtdposz();
dynamics.matrices.dJjt3drotx = dynamics.fun.dJjointtdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.dJjt3droty = dynamics.fun.dJjointtdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);
dynamics.matrices.dJjt3drotz = dynamics.fun.dJjointtdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z);

%

dynamics.matrices.dJc4dth = dynamics.fun.dJcoxadth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,temp.angles.theta4);
dynamics.matrices.dJc4dphi = dynamics.fun.dJcoxadphi();
dynamics.matrices.dJc4dpsi = dynamics.fun.dJcoxadpsi();
dynamics.matrices.dJc4dposx = dynamics.fun.dJcoxadposx();
dynamics.matrices.dJc4dposy = dynamics.fun.dJcoxadposy();
dynamics.matrices.dJc4dposz = dynamics.fun.dJcoxadposz();
dynamics.matrices.dJc4drotx = dynamics.fun.dJcoxadrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,temp.angles.theta4);
dynamics.matrices.dJc4droty = dynamics.fun.dJcoxadroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,temp.angles.theta4);
dynamics.matrices.dJc4drotz = dynamics.fun.dJcoxadrotz();

dynamics.matrices.dJf4dth = dynamics.fun.dJfemurdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,temp.angles.phi4,temp.angles.theta4);
dynamics.matrices.dJf4dphi = dynamics.fun.dJfemurdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,temp.angles.phi4,temp.angles.theta4);
dynamics.matrices.dJf4dpsi = dynamics.fun.dJfemurdpsi();
dynamics.matrices.dJf4dposx = dynamics.fun.dJfemurdposx();
dynamics.matrices.dJf4dposy = dynamics.fun.dJfemurdposy();
dynamics.matrices.dJf4dposz = dynamics.fun.dJfemurdposz();
dynamics.matrices.dJf4drotx = dynamics.fun.dJfemurdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,temp.angles.phi4,temp.angles.theta4);
dynamics.matrices.dJf4droty = dynamics.fun.dJfemurdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,temp.angles.phi4,temp.angles.theta4);
dynamics.matrices.dJf4drotz = dynamics.fun.dJfemurdrotz();

dynamics.matrices.dJt4dth = dynamics.fun.dJtibiadth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4);
dynamics.matrices.dJt4dphi = dynamics.fun.dJtibiadphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4);
dynamics.matrices.dJt4dpsi = dynamics.fun.dJtibiadpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4);
dynamics.matrices.dJt4dposx = dynamics.fun.dJtibiadposx();
dynamics.matrices.dJt4dposy = dynamics.fun.dJtibiadposy();
dynamics.matrices.dJt4dposz = dynamics.fun.dJtibiadposz();
dynamics.matrices.dJt4drotx = dynamics.fun.dJtibiadrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4);
dynamics.matrices.dJt4droty = dynamics.fun.dJtibiadroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4);
dynamics.matrices.dJt4drotz = dynamics.fun.dJtibiadrotz();

dynamics.matrices.dJjc4dth = dynamics.fun.dJjointcdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.dJjc4dphi = dynamics.fun.dJjointcdphi();
dynamics.matrices.dJjc4dpsi = dynamics.fun.dJjointcdpsi();
dynamics.matrices.dJjc4dposx = dynamics.fun.dJjointcdposx();
dynamics.matrices.dJjc4dposy = dynamics.fun.dJjointcdposy();
dynamics.matrices.dJjc4dposz = dynamics.fun.dJjointcdposz();
dynamics.matrices.dJjc4drotx = dynamics.fun.dJjointcdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.dJjc4droty = dynamics.fun.dJjointcdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.dJjc4drotz = dynamics.fun.dJjointcdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);

dynamics.matrices.dJjf4dth = dynamics.fun.dJjointfdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,temp.angles.phi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.dJjf4dphi = dynamics.fun.dJjointfdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,temp.angles.phi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.dJjf4dpsi = dynamics.fun.dJjointfdpsi();
dynamics.matrices.dJjf4dposx = dynamics.fun.dJjointfdposx();
dynamics.matrices.dJjf4dposy = dynamics.fun.dJjointfdposy();
dynamics.matrices.dJjf4dposz = dynamics.fun.dJjointfdposz();
dynamics.matrices.dJjf4drotx = dynamics.fun.dJjointfdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,temp.angles.phi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.dJjf4droty = dynamics.fun.dJjointfdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,temp.angles.phi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.dJjf4drotz = dynamics.fun.dJjointfdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,temp.angles.phi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);

dynamics.matrices.dJjt4dth = dynamics.fun.dJjointtdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.dJjt4dphi = dynamics.fun.dJjointtdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.dJjt4dpsi = dynamics.fun.dJjointtdpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.dJjt4dposx = dynamics.fun.dJjointtdposx();
dynamics.matrices.dJjt4dposy = dynamics.fun.dJjointtdposy();
dynamics.matrices.dJjt4dposz = dynamics.fun.dJjointtdposz();
dynamics.matrices.dJjt4drotx = dynamics.fun.dJjointtdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.dJjt4droty = dynamics.fun.dJjointtdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);
dynamics.matrices.dJjt4drotz = dynamics.fun.dJjointtdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z);

%

dynamics.matrices.dJc5dth = dynamics.fun.dJcoxadth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,temp.angles.theta5);
dynamics.matrices.dJc5dphi = dynamics.fun.dJcoxadphi();
dynamics.matrices.dJc5dpsi = dynamics.fun.dJcoxadpsi();
dynamics.matrices.dJc5dposx = dynamics.fun.dJcoxadposx();
dynamics.matrices.dJc5dposy = dynamics.fun.dJcoxadposy();
dynamics.matrices.dJc5dposz = dynamics.fun.dJcoxadposz();
dynamics.matrices.dJc5drotx = dynamics.fun.dJcoxadrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,temp.angles.theta5);
dynamics.matrices.dJc5droty = dynamics.fun.dJcoxadroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,temp.angles.theta5);
dynamics.matrices.dJc5drotz = dynamics.fun.dJcoxadrotz();

dynamics.matrices.dJf5dth = dynamics.fun.dJfemurdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,temp.angles.phi5,temp.angles.theta5);
dynamics.matrices.dJf5dphi = dynamics.fun.dJfemurdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,temp.angles.phi5,temp.angles.theta5);
dynamics.matrices.dJf5dpsi = dynamics.fun.dJfemurdpsi();
dynamics.matrices.dJf5dposx = dynamics.fun.dJfemurdposx();
dynamics.matrices.dJf5dposy = dynamics.fun.dJfemurdposy();
dynamics.matrices.dJf5dposz = dynamics.fun.dJfemurdposz();
dynamics.matrices.dJf5drotx = dynamics.fun.dJfemurdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,temp.angles.phi5,temp.angles.theta5);
dynamics.matrices.dJf5droty = dynamics.fun.dJfemurdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,temp.angles.phi5,temp.angles.theta5);
dynamics.matrices.dJf5drotz = dynamics.fun.dJfemurdrotz();

dynamics.matrices.dJt5dth = dynamics.fun.dJtibiadth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5);
dynamics.matrices.dJt5dphi = dynamics.fun.dJtibiadphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5);
dynamics.matrices.dJt5dpsi = dynamics.fun.dJtibiadpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5);
dynamics.matrices.dJt5dposx = dynamics.fun.dJtibiadposx();
dynamics.matrices.dJt5dposy = dynamics.fun.dJtibiadposy();
dynamics.matrices.dJt5dposz = dynamics.fun.dJtibiadposz();
dynamics.matrices.dJt5drotx = dynamics.fun.dJtibiadrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5);
dynamics.matrices.dJt5droty = dynamics.fun.dJtibiadroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5);
dynamics.matrices.dJt5drotz = dynamics.fun.dJtibiadrotz();

dynamics.matrices.dJjc5dth = dynamics.fun.dJjointcdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.dJjc5dphi = dynamics.fun.dJjointcdphi();
dynamics.matrices.dJjc5dpsi = dynamics.fun.dJjointcdpsi();
dynamics.matrices.dJjc5dposx = dynamics.fun.dJjointcdposx();
dynamics.matrices.dJjc5dposy = dynamics.fun.dJjointcdposy();
dynamics.matrices.dJjc5dposz = dynamics.fun.dJjointcdposz();
dynamics.matrices.dJjc5drotx = dynamics.fun.dJjointcdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.dJjc5droty = dynamics.fun.dJjointcdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.dJjc5drotz = dynamics.fun.dJjointcdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);

dynamics.matrices.dJjf5dth = dynamics.fun.dJjointfdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,temp.angles.phi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.dJjf5dphi = dynamics.fun.dJjointfdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,temp.angles.phi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.dJjf5dpsi = dynamics.fun.dJjointfdpsi();
dynamics.matrices.dJjf5dposx = dynamics.fun.dJjointfdposx();
dynamics.matrices.dJjf5dposy = dynamics.fun.dJjointfdposy();
dynamics.matrices.dJjf5dposz = dynamics.fun.dJjointfdposz();
dynamics.matrices.dJjf5drotx = dynamics.fun.dJjointfdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,temp.angles.phi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.dJjf5droty = dynamics.fun.dJjointfdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,temp.angles.phi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.dJjf5drotz = dynamics.fun.dJjointfdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,temp.angles.phi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);

dynamics.matrices.dJjt5dth = dynamics.fun.dJjointtdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.dJjt5dphi = dynamics.fun.dJjointtdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.dJjt5dpsi = dynamics.fun.dJjointtdpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.dJjt5dposx = dynamics.fun.dJjointtdposx();
dynamics.matrices.dJjt5dposy = dynamics.fun.dJjointtdposy();
dynamics.matrices.dJjt5dposz = dynamics.fun.dJjointtdposz();
dynamics.matrices.dJjt5drotx = dynamics.fun.dJjointtdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.dJjt5droty = dynamics.fun.dJjointtdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);
dynamics.matrices.dJjt5drotz = dynamics.fun.dJjointtdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z);

%

dynamics.matrices.dJc6dth = dynamics.fun.dJcoxadth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,temp.angles.theta6);
dynamics.matrices.dJc6dphi = dynamics.fun.dJcoxadphi();
dynamics.matrices.dJc6dpsi = dynamics.fun.dJcoxadpsi();
dynamics.matrices.dJc6dposx = dynamics.fun.dJcoxadposx();
dynamics.matrices.dJc6dposy = dynamics.fun.dJcoxadposy();
dynamics.matrices.dJc6dposz = dynamics.fun.dJcoxadposz();
dynamics.matrices.dJc6drotx = dynamics.fun.dJcoxadrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,temp.angles.theta6);
dynamics.matrices.dJc6droty = dynamics.fun.dJcoxadroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,temp.angles.theta6);
dynamics.matrices.dJc6drotz = dynamics.fun.dJcoxadrotz();

dynamics.matrices.dJf6dth = dynamics.fun.dJfemurdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,temp.angles.phi6,temp.angles.theta6);
dynamics.matrices.dJf6dphi = dynamics.fun.dJfemurdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,temp.angles.phi6,temp.angles.theta6);
dynamics.matrices.dJf6dpsi = dynamics.fun.dJfemurdpsi();
dynamics.matrices.dJf6dposx = dynamics.fun.dJfemurdposx();
dynamics.matrices.dJf6dposy = dynamics.fun.dJfemurdposy();
dynamics.matrices.dJf6dposz = dynamics.fun.dJfemurdposz();
dynamics.matrices.dJf6drotx = dynamics.fun.dJfemurdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,temp.angles.phi6,temp.angles.theta6);
dynamics.matrices.dJf6droty = dynamics.fun.dJfemurdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,temp.angles.phi6,temp.angles.theta6);
dynamics.matrices.dJf6drotz = dynamics.fun.dJfemurdrotz();

dynamics.matrices.dJt6dth = dynamics.fun.dJtibiadth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6);
dynamics.matrices.dJt6dphi = dynamics.fun.dJtibiadphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6);
dynamics.matrices.dJt6dpsi = dynamics.fun.dJtibiadpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6);
dynamics.matrices.dJt6dposx = dynamics.fun.dJtibiadposx();
dynamics.matrices.dJt6dposy = dynamics.fun.dJtibiadposy();
dynamics.matrices.dJt6dposz = dynamics.fun.dJtibiadposz();
dynamics.matrices.dJt6drotx = dynamics.fun.dJtibiadrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6);
dynamics.matrices.dJt6droty = dynamics.fun.dJtibiadroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6);
dynamics.matrices.dJt6drotz = dynamics.fun.dJtibiadrotz();

dynamics.matrices.dJjc6dth = dynamics.fun.dJjointcdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.dJjc6dphi = dynamics.fun.dJjointcdphi();
dynamics.matrices.dJjc6dpsi = dynamics.fun.dJjointcdpsi();
dynamics.matrices.dJjc6dposx = dynamics.fun.dJjointcdposx();
dynamics.matrices.dJjc6dposy = dynamics.fun.dJjointcdposy();
dynamics.matrices.dJjc6dposz = dynamics.fun.dJjointcdposz();
dynamics.matrices.dJjc6drotx = dynamics.fun.dJjointcdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.dJjc6droty = dynamics.fun.dJjointcdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.dJjc6drotz = dynamics.fun.dJjointcdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);

dynamics.matrices.dJjf6dth = dynamics.fun.dJjointfdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,temp.angles.phi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.dJjf6dphi = dynamics.fun.dJjointfdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,temp.angles.phi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.dJjf6dpsi = dynamics.fun.dJjointfdpsi();
dynamics.matrices.dJjf6dposx = dynamics.fun.dJjointfdposx();
dynamics.matrices.dJjf6dposy = dynamics.fun.dJjointfdposy();
dynamics.matrices.dJjf6dposz = dynamics.fun.dJjointfdposz();
dynamics.matrices.dJjf6drotx = dynamics.fun.dJjointfdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,temp.angles.phi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.dJjf6droty = dynamics.fun.dJjointfdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,temp.angles.phi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.dJjf6drotz = dynamics.fun.dJjointfdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,temp.angles.phi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);

dynamics.matrices.dJjt6dth = dynamics.fun.dJjointtdth(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.dJjt6dphi = dynamics.fun.dJjointtdphi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.dJjt6dpsi = dynamics.fun.dJjointtdpsi(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.dJjt6dposx = dynamics.fun.dJjointtdposx();
dynamics.matrices.dJjt6dposy = dynamics.fun.dJjointtdposy();
dynamics.matrices.dJjt6dposz = dynamics.fun.dJjointtdposz();
dynamics.matrices.dJjt6drotx = dynamics.fun.dJjointtdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.dJjt6droty = dynamics.fun.dJjointtdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);
dynamics.matrices.dJjt6drotz = dynamics.fun.dJjointtdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z);

%

dynamics.matrices.dJpdposx = dynamics.fun.dJplatdposx();
dynamics.matrices.dJpdposy = dynamics.fun.dJplatdposy();
dynamics.matrices.dJpdposz = dynamics.fun.dJplatdposz();
dynamics.matrices.dJpdrotx = dynamics.fun.dJplatdrotx(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ);
dynamics.matrices.dJpdroty = dynamics.fun.dJplatdroty(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ);
dynamics.matrices.dJpdrotz = dynamics.fun.dJplatdrotz(temp.body.bodyRotX,temp.body.bodyRotY,temp.body.bodyRotZ);

%%

dynamics.matrices.dMcoxa_1dth = dynamics.fun.J_1(dynamics.matrices.dJc1dth,dynamics.matrices.dJjc1dth).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1) + dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.dJc1dth,dynamics.matrices.dJjc1dth);
dynamics.matrices.dMfemur_1dth = dynamics.fun.J_1(dynamics.matrices.dJf1dth,dynamics.matrices.dJjf1dth).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1) + dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.dJc1dth,dynamics.matrices.dJjc1dth);
dynamics.matrices.dMtibia_1dth = dynamics.fun.J_1(dynamics.matrices.dJt1dth,dynamics.matrices.dJjt1dth).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1) + dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.dJc1dth,dynamics.matrices.dJjc1dth);

dynamics.matrices.dM1dth = dynamics.matrices.dMcoxa_1dth + dynamics.matrices.dMfemur_1dth + dynamics.matrices.dMtibia_1dth;

dynamics.matrices.dMcoxa_1dphi = dynamics.fun.J_1(dynamics.matrices.dJc1dphi,dynamics.matrices.dJjc1dphi).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1) + dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.dJc1dphi,dynamics.matrices.dJjc1dphi);
dynamics.matrices.dMfemur_1dphi = dynamics.fun.J_1(dynamics.matrices.dJf1dphi,dynamics.matrices.dJjf1dphi).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1) + dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.dJc1dphi,dynamics.matrices.dJjc1dphi);
dynamics.matrices.dMtibia_1dphi = dynamics.fun.J_1(dynamics.matrices.dJt1dphi,dynamics.matrices.dJjt1dphi).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1) + dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.dJc1dphi,dynamics.matrices.dJjc1dphi);

dynamics.matrices.dM1dphi = dynamics.matrices.dMcoxa_1dphi + dynamics.matrices.dMfemur_1dphi + dynamics.matrices.dMtibia_1dphi;

dynamics.matrices.dMcoxa_1dpsi = dynamics.fun.J_1(dynamics.matrices.dJc1dpsi,dynamics.matrices.dJjc1dpsi).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1) + dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.dJc1dpsi,dynamics.matrices.dJjc1dpsi);
dynamics.matrices.dMfemur_1dpsi = dynamics.fun.J_1(dynamics.matrices.dJf1dpsi,dynamics.matrices.dJjf1dpsi).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1) + dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.dJc1dpsi,dynamics.matrices.dJjc1dpsi);
dynamics.matrices.dMtibia_1dpsi = dynamics.fun.J_1(dynamics.matrices.dJt1dpsi,dynamics.matrices.dJjt1dpsi).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1) + dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.dJc1dpsi,dynamics.matrices.dJjc1dpsi);

dynamics.matrices.dM1dpsi = dynamics.matrices.dMcoxa_1dpsi + dynamics.matrices.dMfemur_1dpsi + dynamics.matrices.dMtibia_1dpsi;

dynamics.matrices.dMcoxa_1dposx = dynamics.fun.J_1(dynamics.matrices.dJc1dposx,dynamics.matrices.dJjc1dposx).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1) + dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.dJc1dposx,dynamics.matrices.dJjc1dposx);
dynamics.matrices.dMfemur_1dposx = dynamics.fun.J_1(dynamics.matrices.dJf1dposx,dynamics.matrices.dJjf1dposx).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1) + dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.dJc1dposx,dynamics.matrices.dJjc1dposx);
dynamics.matrices.dMtibia_1dposx = dynamics.fun.J_1(dynamics.matrices.dJt1dposx,dynamics.matrices.dJjt1dposx).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1) + dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.dJc1dposx,dynamics.matrices.dJjc1dposx);

dynamics.matrices.dM1dposx = dynamics.matrices.dMcoxa_1dposx + dynamics.matrices.dMfemur_1dposx + dynamics.matrices.dMtibia_1dposx;

dynamics.matrices.dMcoxa_1dposy = dynamics.fun.J_1(dynamics.matrices.dJc1dposy,dynamics.matrices.dJjc1dposy).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1) + dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.dJc1dposy,dynamics.matrices.dJjc1dposy);
dynamics.matrices.dMfemur_1dposy = dynamics.fun.J_1(dynamics.matrices.dJf1dposy,dynamics.matrices.dJjf1dposy).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1) + dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.dJc1dposy,dynamics.matrices.dJjc1dposy);
dynamics.matrices.dMtibia_1dposy = dynamics.fun.J_1(dynamics.matrices.dJt1dposy,dynamics.matrices.dJjt1dposy).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1) + dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.dJc1dposy,dynamics.matrices.dJjc1dposy);

dynamics.matrices.dM1dposy = dynamics.matrices.dMcoxa_1dposy + dynamics.matrices.dMfemur_1dposy + dynamics.matrices.dMtibia_1dposy;

dynamics.matrices.dMcoxa_1dposz = dynamics.fun.J_1(dynamics.matrices.dJc1dposz,dynamics.matrices.dJjc1dposz).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1) + dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.dJc1dposz,dynamics.matrices.dJjc1dposz);
dynamics.matrices.dMfemur_1dposz = dynamics.fun.J_1(dynamics.matrices.dJf1dposz,dynamics.matrices.dJjf1dposz).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1) + dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.dJc1dposz,dynamics.matrices.dJjc1dposz);
dynamics.matrices.dMtibia_1dposz = dynamics.fun.J_1(dynamics.matrices.dJt1dposz,dynamics.matrices.dJjt1dposz).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1) + dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.dJc1dposz,dynamics.matrices.dJjc1dposz);

dynamics.matrices.dM1dposz = dynamics.matrices.dMcoxa_1dposz + dynamics.matrices.dMfemur_1dposz + dynamics.matrices.dMtibia_1dposz;

dynamics.matrices.dMcoxa_1drotx = dynamics.fun.J_1(dynamics.matrices.dJc1drotx,dynamics.matrices.dJjc1drotx).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1) + dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.dJc1drotx,dynamics.matrices.dJjc1drotx);
dynamics.matrices.dMfemur_1drotx = dynamics.fun.J_1(dynamics.matrices.dJf1drotx,dynamics.matrices.dJjf1drotx).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1) + dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.dJc1drotx,dynamics.matrices.dJjc1drotx);
dynamics.matrices.dMtibia_1drotx = dynamics.fun.J_1(dynamics.matrices.dJt1drotx,dynamics.matrices.dJjt1drotx).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1) + dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.dJc1drotx,dynamics.matrices.dJjc1drotx);

dynamics.matrices.dM1drotx = dynamics.matrices.dMcoxa_1drotx + dynamics.matrices.dMfemur_1drotx + dynamics.matrices.dMtibia_1drotx;

dynamics.matrices.dMcoxa_1droty = dynamics.fun.J_1(dynamics.matrices.dJc1droty,dynamics.matrices.dJjc1droty).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1) + dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.dJc1droty,dynamics.matrices.dJjc1droty);
dynamics.matrices.dMfemur_1droty = dynamics.fun.J_1(dynamics.matrices.dJf1droty,dynamics.matrices.dJjf1droty).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1) + dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.dJc1droty,dynamics.matrices.dJjc1droty);
dynamics.matrices.dMtibia_1droty = dynamics.fun.J_1(dynamics.matrices.dJt1droty,dynamics.matrices.dJjt1droty).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1) + dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.dJc1droty,dynamics.matrices.dJjc1droty);

dynamics.matrices.dM1droty = dynamics.matrices.dMcoxa_1droty + dynamics.matrices.dMfemur_1droty + dynamics.matrices.dMtibia_1droty;

dynamics.matrices.dMcoxa_1drotz = dynamics.fun.J_1(dynamics.matrices.dJc1drotz,dynamics.matrices.dJjc1drotz).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1) + dynamics.fun.J_1(dynamics.matrices.Jc1,dynamics.matrices.Jjc1).'*dynamics.matrices.M_coxa*dynamics.fun.J_1(dynamics.matrices.dJc1drotz,dynamics.matrices.dJjc1drotz);
dynamics.matrices.dMfemur_1drotz = dynamics.fun.J_1(dynamics.matrices.dJf1drotz,dynamics.matrices.dJjf1drotz).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1) + dynamics.fun.J_1(dynamics.matrices.Jf1,dynamics.matrices.Jjf1).'*dynamics.matrices.M_femur*dynamics.fun.J_1(dynamics.matrices.dJc1drotz,dynamics.matrices.dJjc1drotz);
dynamics.matrices.dMtibia_1drotz = dynamics.fun.J_1(dynamics.matrices.dJt1drotz,dynamics.matrices.dJjt1drotz).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1) + dynamics.fun.J_1(dynamics.matrices.Jt1,dynamics.matrices.Jjt1).'*dynamics.matrices.M_tibia*dynamics.fun.J_1(dynamics.matrices.dJc1drotz,dynamics.matrices.dJjc1drotz);

dynamics.matrices.dM1drotz = dynamics.matrices.dMcoxa_1drotz + dynamics.matrices.dMfemur_1drotz + dynamics.matrices.dMtibia_1drotz;

%

dynamics.matrices.dMcoxa_2dth = dynamics.fun.J_2(dynamics.matrices.dJc2dth,dynamics.matrices.dJjc2dth).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2) + dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.dJc2dth,dynamics.matrices.dJjc2dth);
dynamics.matrices.dMfemur_2dth = dynamics.fun.J_2(dynamics.matrices.dJf2dth,dynamics.matrices.dJjf2dth).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2) + dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.dJc2dth,dynamics.matrices.dJjc2dth);
dynamics.matrices.dMtibia_2dth = dynamics.fun.J_2(dynamics.matrices.dJt2dth,dynamics.matrices.dJjt2dth).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2) + dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.dJc2dth,dynamics.matrices.dJjc2dth);

dynamics.matrices.dM2dth = dynamics.matrices.dMcoxa_2dth + dynamics.matrices.dMfemur_2dth + dynamics.matrices.dMtibia_2dth;

dynamics.matrices.dMcoxa_2dphi = dynamics.fun.J_2(dynamics.matrices.dJc2dphi,dynamics.matrices.dJjc2dphi).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2) + dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.dJc2dphi,dynamics.matrices.dJjc2dphi);
dynamics.matrices.dMfemur_2dphi = dynamics.fun.J_2(dynamics.matrices.dJf2dphi,dynamics.matrices.dJjf2dphi).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2) + dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.dJc2dphi,dynamics.matrices.dJjc2dphi);
dynamics.matrices.dMtibia_2dphi = dynamics.fun.J_2(dynamics.matrices.dJt2dphi,dynamics.matrices.dJjt2dphi).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2) + dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.dJc2dphi,dynamics.matrices.dJjc2dphi);

dynamics.matrices.dM2dphi = dynamics.matrices.dMcoxa_2dphi + dynamics.matrices.dMfemur_2dphi + dynamics.matrices.dMtibia_2dphi;

dynamics.matrices.dMcoxa_2dpsi = dynamics.fun.J_2(dynamics.matrices.dJc2dpsi,dynamics.matrices.dJjc2dpsi).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2) + dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.dJc2dpsi,dynamics.matrices.dJjc2dpsi);
dynamics.matrices.dMfemur_2dpsi = dynamics.fun.J_2(dynamics.matrices.dJf2dpsi,dynamics.matrices.dJjf2dpsi).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2) + dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.dJc2dpsi,dynamics.matrices.dJjc2dpsi);
dynamics.matrices.dMtibia_2dpsi = dynamics.fun.J_2(dynamics.matrices.dJt2dpsi,dynamics.matrices.dJjt2dpsi).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2) + dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.dJc2dpsi,dynamics.matrices.dJjc2dpsi);

dynamics.matrices.dM2dpsi = dynamics.matrices.dMcoxa_2dpsi + dynamics.matrices.dMfemur_2dpsi + dynamics.matrices.dMtibia_2dpsi;

dynamics.matrices.dMcoxa_2dposx = dynamics.fun.J_2(dynamics.matrices.dJc2dposx,dynamics.matrices.dJjc2dposx).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2) + dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.dJc2dposx,dynamics.matrices.dJjc2dposx);
dynamics.matrices.dMfemur_2dposx = dynamics.fun.J_2(dynamics.matrices.dJf2dposx,dynamics.matrices.dJjf2dposx).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2) + dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.dJc2dposx,dynamics.matrices.dJjc2dposx);
dynamics.matrices.dMtibia_2dposx = dynamics.fun.J_2(dynamics.matrices.dJt2dposx,dynamics.matrices.dJjt2dposx).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2) + dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.dJc2dposx,dynamics.matrices.dJjc2dposx);

dynamics.matrices.dM2dposx = dynamics.matrices.dMcoxa_2dposx + dynamics.matrices.dMfemur_2dposx + dynamics.matrices.dMtibia_2dposx;

dynamics.matrices.dMcoxa_2dposy = dynamics.fun.J_2(dynamics.matrices.dJc2dposy,dynamics.matrices.dJjc2dposy).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2) + dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.dJc2dposy,dynamics.matrices.dJjc2dposy);
dynamics.matrices.dMfemur_2dposy = dynamics.fun.J_2(dynamics.matrices.dJf2dposy,dynamics.matrices.dJjf2dposy).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2) + dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.dJc2dposy,dynamics.matrices.dJjc2dposy);
dynamics.matrices.dMtibia_2dposy = dynamics.fun.J_2(dynamics.matrices.dJt2dposy,dynamics.matrices.dJjt2dposy).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2) + dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.dJc2dposy,dynamics.matrices.dJjc2dposy);

dynamics.matrices.dM2dposy = dynamics.matrices.dMcoxa_2dposy + dynamics.matrices.dMfemur_2dposy + dynamics.matrices.dMtibia_2dposy;

dynamics.matrices.dMcoxa_2dposz = dynamics.fun.J_2(dynamics.matrices.dJc2dposz,dynamics.matrices.dJjc2dposz).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2) + dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.dJc2dposz,dynamics.matrices.dJjc2dposz);
dynamics.matrices.dMfemur_2dposz = dynamics.fun.J_2(dynamics.matrices.dJf2dposz,dynamics.matrices.dJjf2dposz).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2) + dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.dJc2dposz,dynamics.matrices.dJjc2dposz);
dynamics.matrices.dMtibia_2dposz = dynamics.fun.J_2(dynamics.matrices.dJt2dposz,dynamics.matrices.dJjt2dposz).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2) + dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.dJc2dposz,dynamics.matrices.dJjc2dposz);

dynamics.matrices.dM2dposz = dynamics.matrices.dMcoxa_2dposz + dynamics.matrices.dMfemur_2dposz + dynamics.matrices.dMtibia_2dposz;

dynamics.matrices.dMcoxa_2drotx = dynamics.fun.J_2(dynamics.matrices.dJc2drotx,dynamics.matrices.dJjc2drotx).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2) + dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.dJc2drotx,dynamics.matrices.dJjc2drotx);
dynamics.matrices.dMfemur_2drotx = dynamics.fun.J_2(dynamics.matrices.dJf2drotx,dynamics.matrices.dJjf2drotx).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2) + dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.dJc2drotx,dynamics.matrices.dJjc2drotx);
dynamics.matrices.dMtibia_2drotx = dynamics.fun.J_2(dynamics.matrices.dJt2drotx,dynamics.matrices.dJjt2drotx).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2) + dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.dJc2drotx,dynamics.matrices.dJjc2drotx);

dynamics.matrices.dM2drotx = dynamics.matrices.dMcoxa_2drotx + dynamics.matrices.dMfemur_2drotx + dynamics.matrices.dMtibia_2drotx;

dynamics.matrices.dMcoxa_2droty = dynamics.fun.J_2(dynamics.matrices.dJc2droty,dynamics.matrices.dJjc2droty).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2) + dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.dJc2droty,dynamics.matrices.dJjc2droty);
dynamics.matrices.dMfemur_2droty = dynamics.fun.J_2(dynamics.matrices.dJf2droty,dynamics.matrices.dJjf2droty).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2) + dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.dJc2droty,dynamics.matrices.dJjc2droty);
dynamics.matrices.dMtibia_2droty = dynamics.fun.J_2(dynamics.matrices.dJt2droty,dynamics.matrices.dJjt2droty).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2) + dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.dJc2droty,dynamics.matrices.dJjc2droty);

dynamics.matrices.dM2droty = dynamics.matrices.dMcoxa_2droty + dynamics.matrices.dMfemur_2droty + dynamics.matrices.dMtibia_2droty;

dynamics.matrices.dMcoxa_2drotz = dynamics.fun.J_2(dynamics.matrices.dJc2drotz,dynamics.matrices.dJjc2drotz).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2) + dynamics.fun.J_2(dynamics.matrices.Jc2,dynamics.matrices.Jjc2).'*dynamics.matrices.M_coxa*dynamics.fun.J_2(dynamics.matrices.dJc2drotz,dynamics.matrices.dJjc2drotz);
dynamics.matrices.dMfemur_2drotz = dynamics.fun.J_2(dynamics.matrices.dJf2drotz,dynamics.matrices.dJjf2drotz).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2) + dynamics.fun.J_2(dynamics.matrices.Jf2,dynamics.matrices.Jjf2).'*dynamics.matrices.M_femur*dynamics.fun.J_2(dynamics.matrices.dJc2drotz,dynamics.matrices.dJjc2drotz);
dynamics.matrices.dMtibia_2drotz = dynamics.fun.J_2(dynamics.matrices.dJt2drotz,dynamics.matrices.dJjt2drotz).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2) + dynamics.fun.J_2(dynamics.matrices.Jt2,dynamics.matrices.Jjt2).'*dynamics.matrices.M_tibia*dynamics.fun.J_2(dynamics.matrices.dJc2drotz,dynamics.matrices.dJjc2drotz);

dynamics.matrices.dM2drotz = dynamics.matrices.dMcoxa_2drotz + dynamics.matrices.dMfemur_2drotz + dynamics.matrices.dMtibia_2drotz;

%

dynamics.matrices.dMcoxa_3dth = dynamics.fun.J_3(dynamics.matrices.dJc3dth,dynamics.matrices.dJjc3dth).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3) + dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.dJc3dth,dynamics.matrices.dJjc3dth);
dynamics.matrices.dMfemur_3dth = dynamics.fun.J_3(dynamics.matrices.dJf3dth,dynamics.matrices.dJjf3dth).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3) + dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.dJc3dth,dynamics.matrices.dJjc3dth);
dynamics.matrices.dMtibia_3dth = dynamics.fun.J_3(dynamics.matrices.dJt3dth,dynamics.matrices.dJjt3dth).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3) + dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.dJc3dth,dynamics.matrices.dJjc3dth);

dynamics.matrices.dM3dth = dynamics.matrices.dMcoxa_3dth + dynamics.matrices.dMfemur_3dth + dynamics.matrices.dMtibia_3dth;

dynamics.matrices.dMcoxa_3dphi = dynamics.fun.J_3(dynamics.matrices.dJc3dphi,dynamics.matrices.dJjc3dphi).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3) + dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.dJc3dphi,dynamics.matrices.dJjc3dphi);
dynamics.matrices.dMfemur_3dphi = dynamics.fun.J_3(dynamics.matrices.dJf3dphi,dynamics.matrices.dJjf3dphi).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3) + dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.dJc3dphi,dynamics.matrices.dJjc3dphi);
dynamics.matrices.dMtibia_3dphi = dynamics.fun.J_3(dynamics.matrices.dJt3dphi,dynamics.matrices.dJjt3dphi).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3) + dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.dJc3dphi,dynamics.matrices.dJjc3dphi);

dynamics.matrices.dM3dphi = dynamics.matrices.dMcoxa_3dphi + dynamics.matrices.dMfemur_3dphi + dynamics.matrices.dMtibia_3dphi;

dynamics.matrices.dMcoxa_3dpsi = dynamics.fun.J_3(dynamics.matrices.dJc3dpsi,dynamics.matrices.dJjc3dpsi).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3) + dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.dJc3dpsi,dynamics.matrices.dJjc3dpsi);
dynamics.matrices.dMfemur_3dpsi = dynamics.fun.J_3(dynamics.matrices.dJf3dpsi,dynamics.matrices.dJjf3dpsi).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3) + dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.dJc3dpsi,dynamics.matrices.dJjc3dpsi);
dynamics.matrices.dMtibia_3dpsi = dynamics.fun.J_3(dynamics.matrices.dJt3dpsi,dynamics.matrices.dJjt3dpsi).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3) + dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.dJc3dpsi,dynamics.matrices.dJjc3dpsi);

dynamics.matrices.dM3dpsi = dynamics.matrices.dMcoxa_3dpsi + dynamics.matrices.dMfemur_3dpsi + dynamics.matrices.dMtibia_3dpsi;

dynamics.matrices.dMcoxa_3dposx = dynamics.fun.J_3(dynamics.matrices.dJc3dposx,dynamics.matrices.dJjc3dposx).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3) + dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.dJc3dposx,dynamics.matrices.dJjc3dposx);
dynamics.matrices.dMfemur_3dposx = dynamics.fun.J_3(dynamics.matrices.dJf3dposx,dynamics.matrices.dJjf3dposx).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3) + dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.dJc3dposx,dynamics.matrices.dJjc3dposx);
dynamics.matrices.dMtibia_3dposx = dynamics.fun.J_3(dynamics.matrices.dJt3dposx,dynamics.matrices.dJjt3dposx).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3) + dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.dJc3dposx,dynamics.matrices.dJjc3dposx);

dynamics.matrices.dM3dposx = dynamics.matrices.dMcoxa_3dposx + dynamics.matrices.dMfemur_3dposx + dynamics.matrices.dMtibia_3dposx;

dynamics.matrices.dMcoxa_3dposy = dynamics.fun.J_3(dynamics.matrices.dJc3dposy,dynamics.matrices.dJjc3dposy).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3) + dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.dJc3dposy,dynamics.matrices.dJjc3dposy);
dynamics.matrices.dMfemur_3dposy = dynamics.fun.J_3(dynamics.matrices.dJf3dposy,dynamics.matrices.dJjf3dposy).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3) + dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.dJc3dposy,dynamics.matrices.dJjc3dposy);
dynamics.matrices.dMtibia_3dposy = dynamics.fun.J_3(dynamics.matrices.dJt3dposy,dynamics.matrices.dJjt3dposy).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3) + dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.dJc3dposy,dynamics.matrices.dJjc3dposy);

dynamics.matrices.dM3dposy = dynamics.matrices.dMcoxa_3dposy + dynamics.matrices.dMfemur_3dposy + dynamics.matrices.dMtibia_3dposy;

dynamics.matrices.dMcoxa_3dposz = dynamics.fun.J_3(dynamics.matrices.dJc3dposz,dynamics.matrices.dJjc3dposz).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3) + dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.dJc3dposz,dynamics.matrices.dJjc3dposz);
dynamics.matrices.dMfemur_3dposz = dynamics.fun.J_3(dynamics.matrices.dJf3dposz,dynamics.matrices.dJjf3dposz).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3) + dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.dJc3dposz,dynamics.matrices.dJjc3dposz);
dynamics.matrices.dMtibia_3dposz = dynamics.fun.J_3(dynamics.matrices.dJt3dposz,dynamics.matrices.dJjt3dposz).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3) + dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.dJc3dposz,dynamics.matrices.dJjc3dposz);

dynamics.matrices.dM3dposz = dynamics.matrices.dMcoxa_3dposz + dynamics.matrices.dMfemur_3dposz + dynamics.matrices.dMtibia_3dposz;

dynamics.matrices.dMcoxa_3drotx = dynamics.fun.J_3(dynamics.matrices.dJc3drotx,dynamics.matrices.dJjc3drotx).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3) + dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.dJc3drotx,dynamics.matrices.dJjc3drotx);
dynamics.matrices.dMfemur_3drotx = dynamics.fun.J_3(dynamics.matrices.dJf3drotx,dynamics.matrices.dJjf3drotx).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3) + dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.dJc3drotx,dynamics.matrices.dJjc3drotx);
dynamics.matrices.dMtibia_3drotx = dynamics.fun.J_3(dynamics.matrices.dJt3drotx,dynamics.matrices.dJjt3drotx).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3) + dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.dJc3drotx,dynamics.matrices.dJjc3drotx);

dynamics.matrices.dM3drotx = dynamics.matrices.dMcoxa_3drotx + dynamics.matrices.dMfemur_3drotx + dynamics.matrices.dMtibia_3drotx;

dynamics.matrices.dMcoxa_3droty = dynamics.fun.J_3(dynamics.matrices.dJc3droty,dynamics.matrices.dJjc3droty).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3) + dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.dJc3droty,dynamics.matrices.dJjc3droty);
dynamics.matrices.dMfemur_3droty = dynamics.fun.J_3(dynamics.matrices.dJf3droty,dynamics.matrices.dJjf3droty).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3) + dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.dJc3droty,dynamics.matrices.dJjc3droty);
dynamics.matrices.dMtibia_3droty = dynamics.fun.J_3(dynamics.matrices.dJt3droty,dynamics.matrices.dJjt3droty).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3) + dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.dJc3droty,dynamics.matrices.dJjc3droty);

dynamics.matrices.dM3droty = dynamics.matrices.dMcoxa_3droty + dynamics.matrices.dMfemur_3droty + dynamics.matrices.dMtibia_3droty;

dynamics.matrices.dMcoxa_3drotz = dynamics.fun.J_3(dynamics.matrices.dJc3drotz,dynamics.matrices.dJjc3drotz).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3) + dynamics.fun.J_3(dynamics.matrices.Jc3,dynamics.matrices.Jjc3).'*dynamics.matrices.M_coxa*dynamics.fun.J_3(dynamics.matrices.dJc3drotz,dynamics.matrices.dJjc3drotz);
dynamics.matrices.dMfemur_3drotz = dynamics.fun.J_3(dynamics.matrices.dJf3drotz,dynamics.matrices.dJjf3drotz).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3) + dynamics.fun.J_3(dynamics.matrices.Jf3,dynamics.matrices.Jjf3).'*dynamics.matrices.M_femur*dynamics.fun.J_3(dynamics.matrices.dJc3drotz,dynamics.matrices.dJjc3drotz);
dynamics.matrices.dMtibia_3drotz = dynamics.fun.J_3(dynamics.matrices.dJt3drotz,dynamics.matrices.dJjt3drotz).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3) + dynamics.fun.J_3(dynamics.matrices.Jt3,dynamics.matrices.Jjt3).'*dynamics.matrices.M_tibia*dynamics.fun.J_3(dynamics.matrices.dJc3drotz,dynamics.matrices.dJjc3drotz);

dynamics.matrices.dM3drotz = dynamics.matrices.dMcoxa_3drotz + dynamics.matrices.dMfemur_3drotz + dynamics.matrices.dMtibia_3drotz;

%

dynamics.matrices.dMcoxa_4dth = dynamics.fun.J_4(dynamics.matrices.dJc4dth,dynamics.matrices.dJjc4dth).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4) + dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.dJc4dth,dynamics.matrices.dJjc4dth);
dynamics.matrices.dMfemur_4dth = dynamics.fun.J_4(dynamics.matrices.dJf4dth,dynamics.matrices.dJjf4dth).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4) + dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.dJc4dth,dynamics.matrices.dJjc4dth);
dynamics.matrices.dMtibia_4dth = dynamics.fun.J_4(dynamics.matrices.dJt4dth,dynamics.matrices.dJjt4dth).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4) + dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.dJc4dth,dynamics.matrices.dJjc4dth);

dynamics.matrices.dM4dth = dynamics.matrices.dMcoxa_4dth + dynamics.matrices.dMfemur_4dth + dynamics.matrices.dMtibia_4dth;

dynamics.matrices.dMcoxa_4dphi = dynamics.fun.J_4(dynamics.matrices.dJc4dphi,dynamics.matrices.dJjc4dphi).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4) + dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.dJc4dphi,dynamics.matrices.dJjc4dphi);
dynamics.matrices.dMfemur_4dphi = dynamics.fun.J_4(dynamics.matrices.dJf4dphi,dynamics.matrices.dJjf4dphi).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4) + dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.dJc4dphi,dynamics.matrices.dJjc4dphi);
dynamics.matrices.dMtibia_4dphi = dynamics.fun.J_4(dynamics.matrices.dJt4dphi,dynamics.matrices.dJjt4dphi).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4) + dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.dJc4dphi,dynamics.matrices.dJjc4dphi);

dynamics.matrices.dM4dphi = dynamics.matrices.dMcoxa_4dphi + dynamics.matrices.dMfemur_4dphi + dynamics.matrices.dMtibia_4dphi;

dynamics.matrices.dMcoxa_4dpsi = dynamics.fun.J_4(dynamics.matrices.dJc4dpsi,dynamics.matrices.dJjc4dpsi).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4) + dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.dJc4dpsi,dynamics.matrices.dJjc4dpsi);
dynamics.matrices.dMfemur_4dpsi = dynamics.fun.J_4(dynamics.matrices.dJf4dpsi,dynamics.matrices.dJjf4dpsi).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4) + dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.dJc4dpsi,dynamics.matrices.dJjc4dpsi);
dynamics.matrices.dMtibia_4dpsi = dynamics.fun.J_4(dynamics.matrices.dJt4dpsi,dynamics.matrices.dJjt4dpsi).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4) + dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.dJc4dpsi,dynamics.matrices.dJjc4dpsi);

dynamics.matrices.dM4dpsi = dynamics.matrices.dMcoxa_4dpsi + dynamics.matrices.dMfemur_4dpsi + dynamics.matrices.dMtibia_4dpsi;

dynamics.matrices.dMcoxa_4dposx = dynamics.fun.J_4(dynamics.matrices.dJc4dposx,dynamics.matrices.dJjc4dposx).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4) + dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.dJc4dposx,dynamics.matrices.dJjc4dposx);
dynamics.matrices.dMfemur_4dposx = dynamics.fun.J_4(dynamics.matrices.dJf4dposx,dynamics.matrices.dJjf4dposx).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4) + dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.dJc4dposx,dynamics.matrices.dJjc4dposx);
dynamics.matrices.dMtibia_4dposx = dynamics.fun.J_4(dynamics.matrices.dJt4dposx,dynamics.matrices.dJjt4dposx).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4) + dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.dJc4dposx,dynamics.matrices.dJjc4dposx);

dynamics.matrices.dM4dposx = dynamics.matrices.dMcoxa_4dposx + dynamics.matrices.dMfemur_4dposx + dynamics.matrices.dMtibia_4dposx;

dynamics.matrices.dMcoxa_4dposy = dynamics.fun.J_4(dynamics.matrices.dJc4dposy,dynamics.matrices.dJjc4dposy).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4) + dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.dJc4dposy,dynamics.matrices.dJjc4dposy);
dynamics.matrices.dMfemur_4dposy = dynamics.fun.J_4(dynamics.matrices.dJf4dposy,dynamics.matrices.dJjf4dposy).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4) + dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.dJc4dposy,dynamics.matrices.dJjc4dposy);
dynamics.matrices.dMtibia_4dposy = dynamics.fun.J_4(dynamics.matrices.dJt4dposy,dynamics.matrices.dJjt4dposy).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4) + dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.dJc4dposy,dynamics.matrices.dJjc4dposy);

dynamics.matrices.dM4dposy = dynamics.matrices.dMcoxa_4dposy + dynamics.matrices.dMfemur_4dposy + dynamics.matrices.dMtibia_4dposy;

dynamics.matrices.dMcoxa_4dposz = dynamics.fun.J_4(dynamics.matrices.dJc4dposz,dynamics.matrices.dJjc4dposz).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4) + dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.dJc4dposz,dynamics.matrices.dJjc4dposz);
dynamics.matrices.dMfemur_4dposz = dynamics.fun.J_4(dynamics.matrices.dJf4dposz,dynamics.matrices.dJjf4dposz).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4) + dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.dJc4dposz,dynamics.matrices.dJjc4dposz);
dynamics.matrices.dMtibia_4dposz = dynamics.fun.J_4(dynamics.matrices.dJt4dposz,dynamics.matrices.dJjt4dposz).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4) + dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.dJc4dposz,dynamics.matrices.dJjc4dposz);

dynamics.matrices.dM4dposz = dynamics.matrices.dMcoxa_4dposz + dynamics.matrices.dMfemur_4dposz + dynamics.matrices.dMtibia_4dposz;

dynamics.matrices.dMcoxa_4drotx = dynamics.fun.J_4(dynamics.matrices.dJc4drotx,dynamics.matrices.dJjc4drotx).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4) + dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.dJc4drotx,dynamics.matrices.dJjc4drotx);
dynamics.matrices.dMfemur_4drotx = dynamics.fun.J_4(dynamics.matrices.dJf4drotx,dynamics.matrices.dJjf4drotx).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4) + dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.dJc4drotx,dynamics.matrices.dJjc4drotx);
dynamics.matrices.dMtibia_4drotx = dynamics.fun.J_4(dynamics.matrices.dJt4drotx,dynamics.matrices.dJjt4drotx).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4) + dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.dJc4drotx,dynamics.matrices.dJjc4drotx);

dynamics.matrices.dM4drotx = dynamics.matrices.dMcoxa_4drotx + dynamics.matrices.dMfemur_4drotx + dynamics.matrices.dMtibia_4drotx;

dynamics.matrices.dMcoxa_4droty = dynamics.fun.J_4(dynamics.matrices.dJc4droty,dynamics.matrices.dJjc4droty).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4) + dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.dJc4droty,dynamics.matrices.dJjc4droty);
dynamics.matrices.dMfemur_4droty = dynamics.fun.J_4(dynamics.matrices.dJf4droty,dynamics.matrices.dJjf4droty).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4) + dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.dJc4droty,dynamics.matrices.dJjc4droty);
dynamics.matrices.dMtibia_4droty = dynamics.fun.J_4(dynamics.matrices.dJt4droty,dynamics.matrices.dJjt4droty).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4) + dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.dJc4droty,dynamics.matrices.dJjc4droty);

dynamics.matrices.dM4droty = dynamics.matrices.dMcoxa_4droty + dynamics.matrices.dMfemur_4droty + dynamics.matrices.dMtibia_4droty;

dynamics.matrices.dMcoxa_4drotz = dynamics.fun.J_4(dynamics.matrices.dJc4drotz,dynamics.matrices.dJjc4drotz).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4) + dynamics.fun.J_4(dynamics.matrices.Jc4,dynamics.matrices.Jjc4).'*dynamics.matrices.M_coxa*dynamics.fun.J_4(dynamics.matrices.dJc4drotz,dynamics.matrices.dJjc4drotz);
dynamics.matrices.dMfemur_4drotz = dynamics.fun.J_4(dynamics.matrices.dJf4drotz,dynamics.matrices.dJjf4drotz).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4) + dynamics.fun.J_4(dynamics.matrices.Jf4,dynamics.matrices.Jjf4).'*dynamics.matrices.M_femur*dynamics.fun.J_4(dynamics.matrices.dJc4drotz,dynamics.matrices.dJjc4drotz);
dynamics.matrices.dMtibia_4drotz = dynamics.fun.J_4(dynamics.matrices.dJt4drotz,dynamics.matrices.dJjt4drotz).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4) + dynamics.fun.J_4(dynamics.matrices.Jt4,dynamics.matrices.Jjt4).'*dynamics.matrices.M_tibia*dynamics.fun.J_4(dynamics.matrices.dJc4drotz,dynamics.matrices.dJjc4drotz);

dynamics.matrices.dM4drotz = dynamics.matrices.dMcoxa_4drotz + dynamics.matrices.dMfemur_4drotz + dynamics.matrices.dMtibia_4drotz;

%

dynamics.matrices.dMcoxa_5dth = dynamics.fun.J_5(dynamics.matrices.dJc5dth,dynamics.matrices.dJjc5dth).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5) + dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.dJc5dth,dynamics.matrices.dJjc5dth);
dynamics.matrices.dMfemur_5dth = dynamics.fun.J_5(dynamics.matrices.dJf5dth,dynamics.matrices.dJjf5dth).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5) + dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.dJc5dth,dynamics.matrices.dJjc5dth);
dynamics.matrices.dMtibia_5dth = dynamics.fun.J_5(dynamics.matrices.dJt5dth,dynamics.matrices.dJjt5dth).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5) + dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.dJc5dth,dynamics.matrices.dJjc5dth);

dynamics.matrices.dM5dth = dynamics.matrices.dMcoxa_5dth + dynamics.matrices.dMfemur_5dth + dynamics.matrices.dMtibia_5dth;

dynamics.matrices.dMcoxa_5dphi = dynamics.fun.J_5(dynamics.matrices.dJc5dphi,dynamics.matrices.dJjc5dphi).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5) + dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.dJc5dphi,dynamics.matrices.dJjc5dphi);
dynamics.matrices.dMfemur_5dphi = dynamics.fun.J_5(dynamics.matrices.dJf5dphi,dynamics.matrices.dJjf5dphi).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5) + dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.dJc5dphi,dynamics.matrices.dJjc5dphi);
dynamics.matrices.dMtibia_5dphi = dynamics.fun.J_5(dynamics.matrices.dJt5dphi,dynamics.matrices.dJjt5dphi).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5) + dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.dJc5dphi,dynamics.matrices.dJjc5dphi);

dynamics.matrices.dM5dphi = dynamics.matrices.dMcoxa_5dphi + dynamics.matrices.dMfemur_5dphi + dynamics.matrices.dMtibia_5dphi;

dynamics.matrices.dMcoxa_5dpsi = dynamics.fun.J_5(dynamics.matrices.dJc5dpsi,dynamics.matrices.dJjc5dpsi).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5) + dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.dJc5dpsi,dynamics.matrices.dJjc5dpsi);
dynamics.matrices.dMfemur_5dpsi = dynamics.fun.J_5(dynamics.matrices.dJf5dpsi,dynamics.matrices.dJjf5dpsi).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5) + dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.dJc5dpsi,dynamics.matrices.dJjc5dpsi);
dynamics.matrices.dMtibia_5dpsi = dynamics.fun.J_5(dynamics.matrices.dJt5dpsi,dynamics.matrices.dJjt5dpsi).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5) + dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.dJc5dpsi,dynamics.matrices.dJjc5dpsi);

dynamics.matrices.dM5dpsi = dynamics.matrices.dMcoxa_5dpsi + dynamics.matrices.dMfemur_5dpsi + dynamics.matrices.dMtibia_5dpsi;

dynamics.matrices.dMcoxa_5dposx = dynamics.fun.J_5(dynamics.matrices.dJc5dposx,dynamics.matrices.dJjc5dposx).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5) + dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.dJc5dposx,dynamics.matrices.dJjc5dposx);
dynamics.matrices.dMfemur_5dposx = dynamics.fun.J_5(dynamics.matrices.dJf5dposx,dynamics.matrices.dJjf5dposx).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5) + dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.dJc5dposx,dynamics.matrices.dJjc5dposx);
dynamics.matrices.dMtibia_5dposx = dynamics.fun.J_5(dynamics.matrices.dJt5dposx,dynamics.matrices.dJjt5dposx).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5) + dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.dJc5dposx,dynamics.matrices.dJjc5dposx);

dynamics.matrices.dM5dposx = dynamics.matrices.dMcoxa_5dposx + dynamics.matrices.dMfemur_5dposx + dynamics.matrices.dMtibia_5dposx;

dynamics.matrices.dMcoxa_5dposy = dynamics.fun.J_5(dynamics.matrices.dJc5dposy,dynamics.matrices.dJjc5dposy).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5) + dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.dJc5dposy,dynamics.matrices.dJjc5dposy);
dynamics.matrices.dMfemur_5dposy = dynamics.fun.J_5(dynamics.matrices.dJf5dposy,dynamics.matrices.dJjf5dposy).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5) + dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.dJc5dposy,dynamics.matrices.dJjc5dposy);
dynamics.matrices.dMtibia_5dposy = dynamics.fun.J_5(dynamics.matrices.dJt5dposy,dynamics.matrices.dJjt5dposy).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5) + dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.dJc5dposy,dynamics.matrices.dJjc5dposy);

dynamics.matrices.dM5dposy = dynamics.matrices.dMcoxa_5dposy + dynamics.matrices.dMfemur_5dposy + dynamics.matrices.dMtibia_5dposy;

dynamics.matrices.dMcoxa_5dposz = dynamics.fun.J_5(dynamics.matrices.dJc5dposz,dynamics.matrices.dJjc5dposz).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5) + dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.dJc5dposz,dynamics.matrices.dJjc5dposz);
dynamics.matrices.dMfemur_5dposz = dynamics.fun.J_5(dynamics.matrices.dJf5dposz,dynamics.matrices.dJjf5dposz).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5) + dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.dJc5dposz,dynamics.matrices.dJjc5dposz);
dynamics.matrices.dMtibia_5dposz = dynamics.fun.J_5(dynamics.matrices.dJt5dposz,dynamics.matrices.dJjt5dposz).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5) + dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.dJc5dposz,dynamics.matrices.dJjc5dposz);

dynamics.matrices.dM5dposz = dynamics.matrices.dMcoxa_5dposz + dynamics.matrices.dMfemur_5dposz + dynamics.matrices.dMtibia_5dposz;

dynamics.matrices.dMcoxa_5drotx = dynamics.fun.J_5(dynamics.matrices.dJc5drotx,dynamics.matrices.dJjc5drotx).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5) + dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.dJc5drotx,dynamics.matrices.dJjc5drotx);
dynamics.matrices.dMfemur_5drotx = dynamics.fun.J_5(dynamics.matrices.dJf5drotx,dynamics.matrices.dJjf5drotx).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5) + dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.dJc5drotx,dynamics.matrices.dJjc5drotx);
dynamics.matrices.dMtibia_5drotx = dynamics.fun.J_5(dynamics.matrices.dJt5drotx,dynamics.matrices.dJjt5drotx).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5) + dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.dJc5drotx,dynamics.matrices.dJjc5drotx);

dynamics.matrices.dM5drotx = dynamics.matrices.dMcoxa_5drotx + dynamics.matrices.dMfemur_5drotx + dynamics.matrices.dMtibia_5drotx;

dynamics.matrices.dMcoxa_5droty = dynamics.fun.J_5(dynamics.matrices.dJc5droty,dynamics.matrices.dJjc5droty).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5) + dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.dJc5droty,dynamics.matrices.dJjc5droty);
dynamics.matrices.dMfemur_5droty = dynamics.fun.J_5(dynamics.matrices.dJf5droty,dynamics.matrices.dJjf5droty).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5) + dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.dJc5droty,dynamics.matrices.dJjc5droty);
dynamics.matrices.dMtibia_5droty = dynamics.fun.J_5(dynamics.matrices.dJt5droty,dynamics.matrices.dJjt5droty).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5) + dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.dJc5droty,dynamics.matrices.dJjc5droty);

dynamics.matrices.dM5droty = dynamics.matrices.dMcoxa_5droty + dynamics.matrices.dMfemur_5droty + dynamics.matrices.dMtibia_5droty;

dynamics.matrices.dMcoxa_5drotz = dynamics.fun.J_5(dynamics.matrices.dJc5drotz,dynamics.matrices.dJjc5drotz).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5) + dynamics.fun.J_5(dynamics.matrices.Jc5,dynamics.matrices.Jjc5).'*dynamics.matrices.M_coxa*dynamics.fun.J_5(dynamics.matrices.dJc5drotz,dynamics.matrices.dJjc5drotz);
dynamics.matrices.dMfemur_5drotz = dynamics.fun.J_5(dynamics.matrices.dJf5drotz,dynamics.matrices.dJjf5drotz).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5) + dynamics.fun.J_5(dynamics.matrices.Jf5,dynamics.matrices.Jjf5).'*dynamics.matrices.M_femur*dynamics.fun.J_5(dynamics.matrices.dJc5drotz,dynamics.matrices.dJjc5drotz);
dynamics.matrices.dMtibia_5drotz = dynamics.fun.J_5(dynamics.matrices.dJt5drotz,dynamics.matrices.dJjt5drotz).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5) + dynamics.fun.J_5(dynamics.matrices.Jt5,dynamics.matrices.Jjt5).'*dynamics.matrices.M_tibia*dynamics.fun.J_5(dynamics.matrices.dJc5drotz,dynamics.matrices.dJjc5drotz);

dynamics.matrices.dM5drotz = dynamics.matrices.dMcoxa_5drotz + dynamics.matrices.dMfemur_5drotz + dynamics.matrices.dMtibia_5drotz;

%

dynamics.matrices.dMcoxa_6dth = dynamics.fun.J_6(dynamics.matrices.dJc6dth,dynamics.matrices.dJjc6dth).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6) + dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.dJc6dth,dynamics.matrices.dJjc6dth);
dynamics.matrices.dMfemur_6dth = dynamics.fun.J_6(dynamics.matrices.dJf6dth,dynamics.matrices.dJjf6dth).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6) + dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.dJc6dth,dynamics.matrices.dJjc6dth);
dynamics.matrices.dMtibia_6dth = dynamics.fun.J_6(dynamics.matrices.dJt6dth,dynamics.matrices.dJjt6dth).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6) + dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.dJc6dth,dynamics.matrices.dJjc6dth);

dynamics.matrices.dM6dth = dynamics.matrices.dMcoxa_6dth + dynamics.matrices.dMfemur_6dth + dynamics.matrices.dMtibia_6dth;

dynamics.matrices.dMcoxa_6dphi = dynamics.fun.J_6(dynamics.matrices.dJc6dphi,dynamics.matrices.dJjc6dphi).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6) + dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.dJc6dphi,dynamics.matrices.dJjc6dphi);
dynamics.matrices.dMfemur_6dphi = dynamics.fun.J_6(dynamics.matrices.dJf6dphi,dynamics.matrices.dJjf6dphi).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6) + dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.dJc6dphi,dynamics.matrices.dJjc6dphi);
dynamics.matrices.dMtibia_6dphi = dynamics.fun.J_6(dynamics.matrices.dJt6dphi,dynamics.matrices.dJjt6dphi).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6) + dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.dJc6dphi,dynamics.matrices.dJjc6dphi);

dynamics.matrices.dM6dphi = dynamics.matrices.dMcoxa_6dphi + dynamics.matrices.dMfemur_6dphi + dynamics.matrices.dMtibia_6dphi;

dynamics.matrices.dMcoxa_6dpsi = dynamics.fun.J_6(dynamics.matrices.dJc6dpsi,dynamics.matrices.dJjc6dpsi).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6) + dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.dJc6dpsi,dynamics.matrices.dJjc6dpsi);
dynamics.matrices.dMfemur_6dpsi = dynamics.fun.J_6(dynamics.matrices.dJf6dpsi,dynamics.matrices.dJjf6dpsi).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6) + dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.dJc6dpsi,dynamics.matrices.dJjc6dpsi);
dynamics.matrices.dMtibia_6dpsi = dynamics.fun.J_6(dynamics.matrices.dJt6dpsi,dynamics.matrices.dJjt6dpsi).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6) + dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.dJc6dpsi,dynamics.matrices.dJjc6dpsi);

dynamics.matrices.dM6dpsi = dynamics.matrices.dMcoxa_6dpsi + dynamics.matrices.dMfemur_6dpsi + dynamics.matrices.dMtibia_6dpsi;

dynamics.matrices.dMcoxa_6dposx = dynamics.fun.J_6(dynamics.matrices.dJc6dposx,dynamics.matrices.dJjc6dposx).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6) + dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.dJc6dposx,dynamics.matrices.dJjc6dposx);
dynamics.matrices.dMfemur_6dposx = dynamics.fun.J_6(dynamics.matrices.dJf6dposx,dynamics.matrices.dJjf6dposx).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6) + dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.dJc6dposx,dynamics.matrices.dJjc6dposx);
dynamics.matrices.dMtibia_6dposx = dynamics.fun.J_6(dynamics.matrices.dJt6dposx,dynamics.matrices.dJjt6dposx).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6) + dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.dJc6dposx,dynamics.matrices.dJjc6dposx);

dynamics.matrices.dM6dposx = dynamics.matrices.dMcoxa_6dposx + dynamics.matrices.dMfemur_6dposx + dynamics.matrices.dMtibia_6dposx;

dynamics.matrices.dMcoxa_6dposy = dynamics.fun.J_6(dynamics.matrices.dJc6dposy,dynamics.matrices.dJjc6dposy).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6) + dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.dJc6dposy,dynamics.matrices.dJjc6dposy);
dynamics.matrices.dMfemur_6dposy = dynamics.fun.J_6(dynamics.matrices.dJf6dposy,dynamics.matrices.dJjf6dposy).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6) + dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.dJc6dposy,dynamics.matrices.dJjc6dposy);
dynamics.matrices.dMtibia_6dposy = dynamics.fun.J_6(dynamics.matrices.dJt6dposy,dynamics.matrices.dJjt6dposy).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6) + dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.dJc6dposy,dynamics.matrices.dJjc6dposy);

dynamics.matrices.dM6dposy = dynamics.matrices.dMcoxa_6dposy + dynamics.matrices.dMfemur_6dposy + dynamics.matrices.dMtibia_6dposy;

dynamics.matrices.dMcoxa_6dposz = dynamics.fun.J_6(dynamics.matrices.dJc6dposz,dynamics.matrices.dJjc6dposz).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6) + dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.dJc6dposz,dynamics.matrices.dJjc6dposz);
dynamics.matrices.dMfemur_6dposz = dynamics.fun.J_6(dynamics.matrices.dJf6dposz,dynamics.matrices.dJjf6dposz).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6) + dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.dJc6dposz,dynamics.matrices.dJjc6dposz);
dynamics.matrices.dMtibia_6dposz = dynamics.fun.J_6(dynamics.matrices.dJt6dposz,dynamics.matrices.dJjt6dposz).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6) + dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.dJc6dposz,dynamics.matrices.dJjc6dposz);

dynamics.matrices.dM6dposz = dynamics.matrices.dMcoxa_6dposz + dynamics.matrices.dMfemur_6dposz + dynamics.matrices.dMtibia_6dposz;

dynamics.matrices.dMcoxa_6drotx = dynamics.fun.J_6(dynamics.matrices.dJc6drotx,dynamics.matrices.dJjc6drotx).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6) + dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.dJc6drotx,dynamics.matrices.dJjc6drotx);
dynamics.matrices.dMfemur_6drotx = dynamics.fun.J_6(dynamics.matrices.dJf6drotx,dynamics.matrices.dJjf6drotx).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6) + dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.dJc6drotx,dynamics.matrices.dJjc6drotx);
dynamics.matrices.dMtibia_6drotx = dynamics.fun.J_6(dynamics.matrices.dJt6drotx,dynamics.matrices.dJjt6drotx).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6) + dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.dJc6drotx,dynamics.matrices.dJjc6drotx);

dynamics.matrices.dM6drotx = dynamics.matrices.dMcoxa_6drotx + dynamics.matrices.dMfemur_6drotx + dynamics.matrices.dMtibia_6drotx;

dynamics.matrices.dMcoxa_6droty = dynamics.fun.J_6(dynamics.matrices.dJc6droty,dynamics.matrices.dJjc6droty).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6) + dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.dJc6droty,dynamics.matrices.dJjc6droty);
dynamics.matrices.dMfemur_6droty = dynamics.fun.J_6(dynamics.matrices.dJf6droty,dynamics.matrices.dJjf6droty).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6) + dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.dJc6droty,dynamics.matrices.dJjc6droty);
dynamics.matrices.dMtibia_6droty = dynamics.fun.J_6(dynamics.matrices.dJt6droty,dynamics.matrices.dJjt6droty).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6) + dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.dJc6droty,dynamics.matrices.dJjc6droty);

dynamics.matrices.dM6droty = dynamics.matrices.dMcoxa_6droty + dynamics.matrices.dMfemur_6droty + dynamics.matrices.dMtibia_6droty;

dynamics.matrices.dMcoxa_6drotz = dynamics.fun.J_6(dynamics.matrices.dJc6drotz,dynamics.matrices.dJjc6drotz).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6) + dynamics.fun.J_6(dynamics.matrices.Jc6,dynamics.matrices.Jjc6).'*dynamics.matrices.M_coxa*dynamics.fun.J_6(dynamics.matrices.dJc6drotz,dynamics.matrices.dJjc6drotz);
dynamics.matrices.dMfemur_6drotz = dynamics.fun.J_6(dynamics.matrices.dJf6drotz,dynamics.matrices.dJjf6drotz).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6) + dynamics.fun.J_6(dynamics.matrices.Jf6,dynamics.matrices.Jjf6).'*dynamics.matrices.M_femur*dynamics.fun.J_6(dynamics.matrices.dJc6drotz,dynamics.matrices.dJjc6drotz);
dynamics.matrices.dMtibia_6drotz = dynamics.fun.J_6(dynamics.matrices.dJt6drotz,dynamics.matrices.dJjt6drotz).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6) + dynamics.fun.J_6(dynamics.matrices.Jt6,dynamics.matrices.Jjt6).'*dynamics.matrices.M_tibia*dynamics.fun.J_6(dynamics.matrices.dJc6drotz,dynamics.matrices.dJjc6drotz);

dynamics.matrices.dM6drotz = dynamics.matrices.dMcoxa_6drotz + dynamics.matrices.dMfemur_6drotz + dynamics.matrices.dMtibia_6drotz;

%

dynamics.matrices.dMplatdposx = dynamics.fun.Jplatform(dynamics.matrices.dJpdposx).'*dynamics.matrices.M_platform*dynamics.fun.Jplatform(dynamics.matrices.Jp) + dynamics.fun.Jplatform(dynamics.matrices.Jp).'*dynamics.matrices.M_platform*dynamics.fun.Jplatform(dynamics.matrices.dJpdposx);
dynamics.matrices.dMplatdposy = dynamics.fun.Jplatform(dynamics.matrices.dJpdposy).'*dynamics.matrices.M_platform*dynamics.fun.Jplatform(dynamics.matrices.Jp) + dynamics.fun.Jplatform(dynamics.matrices.Jp).'*dynamics.matrices.M_platform*dynamics.fun.Jplatform(dynamics.matrices.dJpdposy);
dynamics.matrices.dMplatdposz = dynamics.fun.Jplatform(dynamics.matrices.dJpdposz).'*dynamics.matrices.M_platform*dynamics.fun.Jplatform(dynamics.matrices.Jp) + dynamics.fun.Jplatform(dynamics.matrices.Jp).'*dynamics.matrices.M_platform*dynamics.fun.Jplatform(dynamics.matrices.dJpdposz);
dynamics.matrices.dMplatdrotx = dynamics.fun.Jplatform(dynamics.matrices.dJpdrotx).'*dynamics.matrices.M_platform*dynamics.fun.Jplatform(dynamics.matrices.Jp) + dynamics.fun.Jplatform(dynamics.matrices.Jp).'*dynamics.matrices.M_platform*dynamics.fun.Jplatform(dynamics.matrices.dJpdrotx);
dynamics.matrices.dMplatdroty = dynamics.fun.Jplatform(dynamics.matrices.dJpdroty).'*dynamics.matrices.M_platform*dynamics.fun.Jplatform(dynamics.matrices.Jp) + dynamics.fun.Jplatform(dynamics.matrices.Jp).'*dynamics.matrices.M_platform*dynamics.fun.Jplatform(dynamics.matrices.dJpdroty);
dynamics.matrices.dMplatdrotz = dynamics.fun.Jplatform(dynamics.matrices.dJpdrotz).'*dynamics.matrices.M_platform*dynamics.fun.Jplatform(dynamics.matrices.Jp) + dynamics.fun.Jplatform(dynamics.matrices.Jp).'*dynamics.matrices.M_platform*dynamics.fun.Jplatform(dynamics.matrices.dJpdrotz);

%%

dynamics.matrices.M = dynamics.matrices.M1 + dynamics.matrices.M2 + dynamics.matrices.M3 + dynamics.matrices.M4 + dynamics.matrices.M5 + dynamics.matrices.M6 + dynamics.matrices.Mplat;

dynamics.matrices.Ma = dynamics.matrices.M(1:18,1:24);
dynamics.matrices.Md = dynamics.matrices.M(19:24,1:24);

%

dynamics.matrices.dMadq = [dynamics.matrices.dM1dth(1:18,1:24) ; dynamics.matrices.dM1dphi(1:18,1:24) ; dynamics.matrices.dM1dpsi(1:18,1:24) ;
    dynamics.matrices.dM2dth(1:18,1:24) ; dynamics.matrices.dM2dphi(1:18,1:24) ; dynamics.matrices.dM2dpsi(1:18,1:24) ;
    dynamics.matrices.dM3dth(1:18,1:24) ; dynamics.matrices.dM3dphi(1:18,1:24) ; dynamics.matrices.dM3dpsi(1:18,1:24) ;
    dynamics.matrices.dM4dth(1:18,1:24) ; dynamics.matrices.dM4dphi(1:18,1:24) ; dynamics.matrices.dM4dpsi(1:18,1:24) ;
    dynamics.matrices.dM5dth(1:18,1:24) ; dynamics.matrices.dM5dphi(1:18,1:24) ; dynamics.matrices.dM5dpsi(1:18,1:24) ;
    dynamics.matrices.dM6dth(1:18,1:24) ; dynamics.matrices.dM6dphi(1:18,1:24) ; dynamics.matrices.dM6dpsi(1:18,1:24) ;
    dynamics.matrices.dM1dposx(1:18,1:24) + dynamics.matrices.dM2dposx(1:18,1:24) + dynamics.matrices.dM3dposx(1:18,1:24) + dynamics.matrices.dM4dposx(1:18,1:24) + dynamics.matrices.dM5dposx(1:18,1:24) + dynamics.matrices.dM6dposx(1:18,1:24) + dynamics.matrices.dMplatdposx(1:18,1:24) ;
    dynamics.matrices.dM1dposy(1:18,1:24) + dynamics.matrices.dM2dposy(1:18,1:24) + dynamics.matrices.dM3dposy(1:18,1:24) + dynamics.matrices.dM4dposy(1:18,1:24) + dynamics.matrices.dM5dposy(1:18,1:24) + dynamics.matrices.dM6dposy(1:18,1:24) + dynamics.matrices.dMplatdposy(1:18,1:24) ;
    dynamics.matrices.dM1dposz(1:18,1:24) + dynamics.matrices.dM2dposz(1:18,1:24) + dynamics.matrices.dM3dposz(1:18,1:24) + dynamics.matrices.dM4dposz(1:18,1:24) + dynamics.matrices.dM5dposz(1:18,1:24) + dynamics.matrices.dM6dposz(1:18,1:24) + dynamics.matrices.dMplatdposz(1:18,1:24) ;
    dynamics.matrices.dM1drotx(1:18,1:24) + dynamics.matrices.dM2drotx(1:18,1:24) + dynamics.matrices.dM3drotx(1:18,1:24) + dynamics.matrices.dM4drotx(1:18,1:24) + dynamics.matrices.dM5drotx(1:18,1:24) + dynamics.matrices.dM6drotx(1:18,1:24) + dynamics.matrices.dMplatdrotx(1:18,1:24) ;
    dynamics.matrices.dM1droty(1:18,1:24) + dynamics.matrices.dM2droty(1:18,1:24) + dynamics.matrices.dM3droty(1:18,1:24) + dynamics.matrices.dM4droty(1:18,1:24) + dynamics.matrices.dM5droty(1:18,1:24) + dynamics.matrices.dM6droty(1:18,1:24) + dynamics.matrices.dMplatdroty(1:18,1:24) ;
    dynamics.matrices.dM1drotz(1:18,1:24) + dynamics.matrices.dM2drotz(1:18,1:24) + dynamics.matrices.dM3drotz(1:18,1:24) + dynamics.matrices.dM4drotz(1:18,1:24) + dynamics.matrices.dM5drotz(1:18,1:24) + dynamics.matrices.dM6drotz(1:18,1:24) + dynamics.matrices.dMplatdrotz(1:18,1:24) ];

dynamics.matrices.dMddq = [dynamics.matrices.dM1dth(19:24,1:24) ; dynamics.matrices.dM1dphi(19:24,1:24) ; dynamics.matrices.dM1dpsi(19:24,1:24) ;
    dynamics.matrices.dM2dth(19:24,1:24) ; dynamics.matrices.dM2dphi(19:24,1:24) ; dynamics.matrices.dM2dpsi(19:24,1:24) ;
    dynamics.matrices.dM3dth(19:24,1:24) ; dynamics.matrices.dM3dphi(19:24,1:24) ; dynamics.matrices.dM3dpsi(19:24,1:24) ;
    dynamics.matrices.dM4dth(19:24,1:24) ; dynamics.matrices.dM4dphi(19:24,1:24) ; dynamics.matrices.dM4dpsi(19:24,1:24) ;
    dynamics.matrices.dM5dth(19:24,1:24) ; dynamics.matrices.dM5dphi(19:24,1:24) ; dynamics.matrices.dM5dpsi(19:24,1:24) ;
    dynamics.matrices.dM6dth(19:24,1:24) ; dynamics.matrices.dM6dphi(19:24,1:24) ; dynamics.matrices.dM6dpsi(19:24,1:24) ;
    dynamics.matrices.dM1dposx(19:24,1:24) + dynamics.matrices.dM2dposx(19:24,1:24) + dynamics.matrices.dM3dposx(19:24,1:24) + dynamics.matrices.dM4dposx(19:24,1:24) + dynamics.matrices.dM5dposx(19:24,1:24) + dynamics.matrices.dM6dposx(19:24,1:24) + dynamics.matrices.dMplatdposx(19:24,1:24) ;
    dynamics.matrices.dM1dposy(19:24,1:24) + dynamics.matrices.dM2dposy(19:24,1:24) + dynamics.matrices.dM3dposy(19:24,1:24) + dynamics.matrices.dM4dposy(19:24,1:24) + dynamics.matrices.dM5dposy(19:24,1:24) + dynamics.matrices.dM6dposy(19:24,1:24) + dynamics.matrices.dMplatdposy(19:24,1:24) ;
    dynamics.matrices.dM1dposz(19:24,1:24) + dynamics.matrices.dM2dposz(19:24,1:24) + dynamics.matrices.dM3dposz(19:24,1:24) + dynamics.matrices.dM4dposz(19:24,1:24) + dynamics.matrices.dM5dposz(19:24,1:24) + dynamics.matrices.dM6dposz(19:24,1:24) + dynamics.matrices.dMplatdposz(19:24,1:24) ;
    dynamics.matrices.dM1drotx(19:24,1:24) + dynamics.matrices.dM2drotx(19:24,1:24) + dynamics.matrices.dM3drotx(19:24,1:24) + dynamics.matrices.dM4drotx(19:24,1:24) + dynamics.matrices.dM5drotx(19:24,1:24) + dynamics.matrices.dM6drotx(19:24,1:24) + dynamics.matrices.dMplatdrotx(19:24,1:24) ;
    dynamics.matrices.dM1droty(19:24,1:24) + dynamics.matrices.dM2droty(19:24,1:24) + dynamics.matrices.dM3droty(19:24,1:24) + dynamics.matrices.dM4droty(19:24,1:24) + dynamics.matrices.dM5droty(19:24,1:24) + dynamics.matrices.dM6droty(19:24,1:24) + dynamics.matrices.dMplatdroty(19:24,1:24) ;
    dynamics.matrices.dM1drotz(19:24,1:24) + dynamics.matrices.dM2drotz(19:24,1:24) + dynamics.matrices.dM3drotz(19:24,1:24) + dynamics.matrices.dM4drotz(19:24,1:24) + dynamics.matrices.dM5drotz(19:24,1:24) + dynamics.matrices.dM6drotz(19:24,1:24) + dynamics.matrices.dMplatdrotz(19:24,1:24) ];

%

dynamics.matrices.dMdqa = [dynamics.matrices.dM1dth ; dynamics.matrices.dM1dphi ; dynamics.matrices.dM1dpsi ;
    dynamics.matrices.dM2dth ; dynamics.matrices.dM2dphi ; dynamics.matrices.dM2dpsi ;
    dynamics.matrices.dM3dth ; dynamics.matrices.dM3dphi ; dynamics.matrices.dM3dpsi ;
    dynamics.matrices.dM4dth ; dynamics.matrices.dM4dphi ; dynamics.matrices.dM4dpsi ;
    dynamics.matrices.dM5dth ; dynamics.matrices.dM5dphi ; dynamics.matrices.dM5dpsi ;
    dynamics.matrices.dM6dth ; dynamics.matrices.dM6dphi ; dynamics.matrices.dM6dpsi ];

dynamics.matrices.dMdqd = [dynamics.matrices.dM1dposx + dynamics.matrices.dM2dposx + dynamics.matrices.dM3dposx + dynamics.matrices.dM4dposx + dynamics.matrices.dM5dposx + dynamics.matrices.dM6dposx + dynamics.matrices.dMplatdposx ;
    dynamics.matrices.dM1dposy + dynamics.matrices.dM2dposy + dynamics.matrices.dM3dposy + dynamics.matrices.dM4dposy + dynamics.matrices.dM5dposy + dynamics.matrices.dM6dposy + dynamics.matrices.dMplatdposy ;
    dynamics.matrices.dM1dposz + dynamics.matrices.dM2dposz + dynamics.matrices.dM3dposz + dynamics.matrices.dM4dposz + dynamics.matrices.dM5dposz + dynamics.matrices.dM6dposz + dynamics.matrices.dMplatdposz ;
    dynamics.matrices.dM1drotx + dynamics.matrices.dM2drotx + dynamics.matrices.dM3drotx + dynamics.matrices.dM4drotx + dynamics.matrices.dM5drotx + dynamics.matrices.dM6drotx + dynamics.matrices.dMplatdrotx ;
    dynamics.matrices.dM1droty + dynamics.matrices.dM2droty + dynamics.matrices.dM3droty + dynamics.matrices.dM4droty + dynamics.matrices.dM5droty + dynamics.matrices.dM6droty + dynamics.matrices.dMplatdroty ;
    dynamics.matrices.dM1drotz + dynamics.matrices.dM2drotz + dynamics.matrices.dM3drotz + dynamics.matrices.dM4drotz + dynamics.matrices.dM5drotz + dynamics.matrices.dM6drotz + dynamics.matrices.dMplatdrotz ];

%%

dynamics.matrices.dGc1dqa = dynamics.fun.dGcoxadqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos1.epsilon,temp.angles.theta1)*dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa 1]';
dynamics.matrices.dGc2dqa = dynamics.fun.dGcoxadqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos2.epsilon,temp.angles.theta2)*dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa 1]';
dynamics.matrices.dGc3dqa = dynamics.fun.dGcoxadqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos3.epsilon,temp.angles.theta3)*dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa 1]';
dynamics.matrices.dGc4dqa = dynamics.fun.dGcoxadqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos4.epsilon,temp.angles.theta4)*dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa 1]';
dynamics.matrices.dGc5dqa = dynamics.fun.dGcoxadqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos5.epsilon,temp.angles.theta5)*dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa 1]';
dynamics.matrices.dGc6dqa = dynamics.fun.dGcoxadqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos6.epsilon,temp.angles.theta6)*dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa 1]';

dynamics.matrices.dGc1dqd = dynamics.fun.dGcoxadqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos1.epsilon,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z)*dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa 1]';
dynamics.matrices.dGc2dqd = dynamics.fun.dGcoxadqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos2.epsilon,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z)*dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa 1]';
dynamics.matrices.dGc3dqd = dynamics.fun.dGcoxadqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos3.epsilon,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z)*dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa 1]';
dynamics.matrices.dGc4dqd = dynamics.fun.dGcoxadqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos4.epsilon,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z)*dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa 1]';
dynamics.matrices.dGc5dqd = dynamics.fun.dGcoxadqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos5.epsilon,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z)*dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa 1]';
dynamics.matrices.dGc6dqd = dynamics.fun.dGcoxadqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos6.epsilon,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z)*dim.inertia.m_coxa*[dim.inertia.xg_coxa dim.inertia.yg_coxa dim.inertia.zg_coxa 1]';

dynamics.matrices.dGf1dqa = dynamics.fun.dGfemurdqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos1.epsilon,dim.lc,temp.angles.phi1,temp.angles.theta1)*dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur 1]';
dynamics.matrices.dGf2dqa = dynamics.fun.dGfemurdqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos2.epsilon,dim.lc,temp.angles.phi2,temp.angles.theta2)*dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur 1]';
dynamics.matrices.dGf3dqa = dynamics.fun.dGfemurdqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos3.epsilon,dim.lc,temp.angles.phi3,temp.angles.theta3)*dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur 1]';
dynamics.matrices.dGf4dqa = dynamics.fun.dGfemurdqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos4.epsilon,dim.lc,temp.angles.phi4,temp.angles.theta4)*dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur 1]';
dynamics.matrices.dGf5dqa = dynamics.fun.dGfemurdqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos5.epsilon,dim.lc,temp.angles.phi5,temp.angles.theta5)*dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur 1]';
dynamics.matrices.dGf6dqa = dynamics.fun.dGfemurdqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos6.epsilon,dim.lc,temp.angles.phi6,temp.angles.theta6)*dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur 1]';

dynamics.matrices.dGf1dqd = dynamics.fun.dGfemurdqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos1.epsilon,dim.lc,temp.angles.phi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z)*dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur 1]';
dynamics.matrices.dGf2dqd = dynamics.fun.dGfemurdqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos2.epsilon,dim.lc,temp.angles.phi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z)*dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur 1]';
dynamics.matrices.dGf3dqd = dynamics.fun.dGfemurdqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos3.epsilon,dim.lc,temp.angles.phi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z)*dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur 1]';
dynamics.matrices.dGf4dqd = dynamics.fun.dGfemurdqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos4.epsilon,dim.lc,temp.angles.phi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z)*dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur 1]';
dynamics.matrices.dGf5dqd = dynamics.fun.dGfemurdqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos5.epsilon,dim.lc,temp.angles.phi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z)*dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur 1]';
dynamics.matrices.dGf6dqd = dynamics.fun.dGfemurdqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos6.epsilon,dim.lc,temp.angles.phi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z)*dim.inertia.m_femur*[dim.inertia.xg_femur dim.inertia.yg_femur dim.inertia.zg_femur 1]';

dynamics.matrices.dGt1dqa = dynamics.fun.dGtibiadqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1)*dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia 1]';
dynamics.matrices.dGt2dqa = dynamics.fun.dGtibiadqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2)*dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia 1]';
dynamics.matrices.dGt3dqa = dynamics.fun.dGtibiadqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3)*dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia 1]';
dynamics.matrices.dGt4dqa = dynamics.fun.dGtibiadqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4)*dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia 1]';
dynamics.matrices.dGt5dqa = dynamics.fun.dGtibiadqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5)*dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia 1]';
dynamics.matrices.dGt6dqa = dynamics.fun.dGtibiadqa(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6)*dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia 1]';

dynamics.matrices.dGt1dqd = dynamics.fun.dGtibiadqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos1.epsilon,dim.lc,dim.lf,temp.angles.phi1,temp.angles.psi1,temp.angles.theta1,dim.posits.pos1.x,dim.posits.pos1.y,dim.posits.pos1.z)*dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia 1]';
dynamics.matrices.dGt2dqd = dynamics.fun.dGtibiadqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos2.epsilon,dim.lc,dim.lf,temp.angles.phi2,temp.angles.psi2,temp.angles.theta2,dim.posits.pos2.x,dim.posits.pos2.y,dim.posits.pos2.z)*dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia 1]';
dynamics.matrices.dGt3dqd = dynamics.fun.dGtibiadqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos3.epsilon,dim.lc,dim.lf,temp.angles.phi3,temp.angles.psi3,temp.angles.theta3,dim.posits.pos3.x,dim.posits.pos3.y,dim.posits.pos3.z)*dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia 1]';
dynamics.matrices.dGt4dqd = dynamics.fun.dGtibiadqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos4.epsilon,dim.lc,dim.lf,temp.angles.phi4,temp.angles.psi4,temp.angles.theta4,dim.posits.pos4.x,dim.posits.pos4.y,dim.posits.pos4.z)*dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia 1]';
dynamics.matrices.dGt5dqd = dynamics.fun.dGtibiadqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos5.epsilon,dim.lc,dim.lf,temp.angles.phi5,temp.angles.psi5,temp.angles.theta5,dim.posits.pos5.x,dim.posits.pos5.y,dim.posits.pos5.z)*dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia 1]';
dynamics.matrices.dGt6dqd = dynamics.fun.dGtibiadqd(temp.body.bodyRotX,temp.body.bodyRotY,dim.posits.pos6.epsilon,dim.lc,dim.lf,temp.angles.phi6,temp.angles.psi6,temp.angles.theta6,dim.posits.pos6.x,dim.posits.pos6.y,dim.posits.pos6.z)*dim.inertia.m_tibia*[dim.inertia.xg_tibia dim.inertia.yg_tibia dim.inertia.zg_tibia 1]';

dynamics.matrices.dGpdqd = dynamics.fun.dGplatdqd(temp.body.bodyRotX,temp.body.bodyRotY)*dim.inertia.m_platform*[dim.inertia.xg_platform dim.inertia.yg_platform dim.inertia.zg_platform 1]';

dynamics.matrices.dGcdqd = dynamics.matrices.dGc1dqd + dynamics.matrices.dGc2dqd + dynamics.matrices.dGc3dqd + dynamics.matrices.dGc4dqd + dynamics.matrices.dGc5dqd + dynamics.matrices.dGc6dqd;
dynamics.matrices.dGfdqd = dynamics.matrices.dGf1dqd + dynamics.matrices.dGf2dqd + dynamics.matrices.dGf3dqd + dynamics.matrices.dGf4dqd + dynamics.matrices.dGf5dqd + dynamics.matrices.dGf6dqd;
dynamics.matrices.dGtdqd = dynamics.matrices.dGt1dqd + dynamics.matrices.dGt2dqd + dynamics.matrices.dGt3dqd + dynamics.matrices.dGt4dqd + dynamics.matrices.dGt5dqd + dynamics.matrices.dGt6dqd;

%%

dynamics.matrices.dGdqa = [dynamics.matrices.dGc1dqa + dynamics.matrices.dGf1dqa + dynamics.matrices.dGt1dqa ;
    dynamics.matrices.dGc2dqa + dynamics.matrices.dGf2dqa + dynamics.matrices.dGt2dqa ;
    dynamics.matrices.dGc3dqa + dynamics.matrices.dGf3dqa + dynamics.matrices.dGt3dqa ;
    dynamics.matrices.dGc4dqa + dynamics.matrices.dGf4dqa + dynamics.matrices.dGt4dqa ;
    dynamics.matrices.dGc5dqa + dynamics.matrices.dGf5dqa + dynamics.matrices.dGt5dqa ;
    dynamics.matrices.dGc6dqa + dynamics.matrices.dGf6dqa + dynamics.matrices.dGt6dqa];

dynamics.matrices.dGdqd = dynamics.matrices.dGcdqd + dynamics.matrices.dGfdqd + dynamics.matrices.dGtdqd + dynamics.matrices.dGpdqd;
