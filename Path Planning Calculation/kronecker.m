function [C] = kronecker(A,B)

sizea = size(A);
sizeb = size(B);

ar = sizea(1);
ac = sizea(2);
br = sizeb(1);
bc = sizeb(2);

for i = 0:ar-1
    for j = 0:ac-1
        
        C((1+i*br):((i+1)*br),(1+j*bc):((j+1)*bc)) = A((1+i),(1+j))*B;
        
    end
end

end