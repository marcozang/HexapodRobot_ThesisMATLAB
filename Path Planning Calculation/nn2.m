% outvarsadj = outvars.pos16(1)

ext1 = 189;
ext2 = 190;
x = 1:(ext2-ext1+1);
v = outvars.pos16(ext1:ext2);

ext1aux = 591;
ext2aux = 601;
x1 = linspace(1,ext2-ext1+1,(ext2aux-ext1aux+1));

dum = interp1(x,v,x1)

outvarsadj = horzcat(outvarsadj,dum(2:end));