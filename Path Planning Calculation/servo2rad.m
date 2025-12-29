function [out] = servo2rad(angle,nleg,type)

particularcase = 0;

switch type
    
    case 'coxa'
        
        angleadj = angle;
        
    case 'femur'
        
        if nleg == 1 || nleg == 3 || nleg == 5
            
        angleadj = angle;
        
        else
            
            particularcase = 1;
            angleadj = angle;
            
        end
        
    case 'tibia'
        
        if nleg == 1 || nleg == 3 || nleg == 5
            
        angleadj = angle + 162;
        
        else
            
            angleadj = 1023 - angle + 162;
            
        end
        
end

out = angleadj/(1023/(2*(5/6*pi))) - 5/6*pi;

if particularcase == 1
    
    out = -angleadj/(1023/(2*(5/6*pi))) + 5/6*pi;
    
end

end