% outvarsadj=outvars.pos4(1:2)
% ind2 = find(outvars.pos4>750)

ind1 = find(outvars.pos4>800);

for i = 1:length(ind1)-1
    
    ext1 = ind1(i);
    ext2 = ind1(i+1);
    x = 1:(ext2-ext1+1);
    v = outvars.pos4(ext1:ext2);
    
    ext1aux = ind2(i);
    ext2aux = ind2(i+1);
    x1 = linspace(1,ext2-ext1+1,(ext2aux-ext1aux+1));
    
    dum = interp1(x,v,x1)
    
    outvarsadj = horzcat(outvarsadj,dum(2:end));
    
end