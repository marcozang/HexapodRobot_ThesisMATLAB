function [out] = SmoothGaitGen(nleg,step,ngait,mov,gaits,gaitData)

if(step == gaitData.gaitLegNo(nleg))
    % leg up, halfway to middle
    gaits.(['leg' num2str(nleg)]).x = gaits.(['leg' num2str(nleg)]).x/2;
    gaits.(['leg' num2str(nleg)]).y = gaits.(['leg' num2str(nleg)]).y/2;
    gaits.(['leg' num2str(nleg)]).z = -mov.liftHeight/2;
    gaits.(['leg' num2str(nleg)]).r = gaits.(['leg' num2str(nleg)]).r/2;
    gaits.(['leg' num2str(nleg)]).ispushing = 0;
    gaits.(['leg' num2str(nleg)]).islowering = 0;
else if((step == gaitData.gaitLegNo(nleg)+1) && (gaits.(['leg' num2str(nleg)]).z < 0))
        % leg up position
        gaits.(['leg' num2str(nleg)]).x = 0;
        gaits.(['leg' num2str(nleg)]).y = 0;
        gaits.(['leg' num2str(nleg)]).z = -mov.liftHeight;
        gaits.(['leg' num2str(nleg)]).r = 0;
        gaits.(['leg' num2str(nleg)]).ispushing = 0;
        gaits.(['leg' num2str(nleg)]).islowering = 0;
    else if((step == gaitData.gaitLegNo(nleg) + 2) && (gaits.(['leg' num2str(nleg)]).z < 0))
            % leg halfway down
            gaits.(['leg' num2str(nleg)]).x = (mov.Xspeed(ngait)*gaitData.cycleTime*gaitData.pushSteps)/(4*gaitData.stepsInCycle);
            gaits.(['leg' num2str(nleg)]).y = (mov.Yspeed(ngait)*gaitData.cycleTime*gaitData.pushSteps)/(4*gaitData.stepsInCycle);
            gaits.(['leg' num2str(nleg)]).z = -mov.liftHeight/2;
            gaits.(['leg' num2str(nleg)]).r = (mov.Rspeed(ngait)*gaitData.cycleTime*gaitData.pushSteps)/(4*gaitData.stepsInCycle);
            gaits.(['leg' num2str(nleg)]).ispushing = 0;
            gaits.(['leg' num2str(nleg)]).islowering = 1;
        else if((step == gaitData.gaitLegNo(nleg)+3) && (gaits.(['leg' num2str(nleg)]).z < 0))
                % leg down position  NOTE: dutyFactor = gaitData.pushSteps/gaitData.stepsInCycle
                gaits.(['leg' num2str(nleg)]).x = (mov.Xspeed(ngait)*gaitData.cycleTime*gaitData.pushSteps)/(2*gaitData.stepsInCycle);     % travel/Cycle = speed*gaitData.cycleTime
                gaits.(['leg' num2str(nleg)]).y = (mov.Yspeed(ngait)*gaitData.cycleTime*gaitData.pushSteps)/(2*gaitData.stepsInCycle);     % Stride = travel/Cycle * dutyFactor
                gaits.(['leg' num2str(nleg)]).z = 0;                                                                                       %   = speed*gaitData.cycleTime*gaitData.pushSteps/gaitData.stepsInCycle
                gaits.(['leg' num2str(nleg)]).r = (mov.Rspeed(ngait)*gaitData.cycleTime*gaitData.pushSteps)/(2*gaitData.stepsInCycle);     %   we move Stride/2 here
                gaits.(['leg' num2str(nleg)]).ispushing = 0;
                gaits.(['leg' num2str(nleg)]).islowering = 1;
            else
                % move body forward
                gaits.(['leg' num2str(nleg)]).x = (mov.Xspeed(ngait)*gaitData.cycleTime)/gaitData.stepsInCycle;    % note calculations for Stride above
                gaits.(['leg' num2str(nleg)]).y = (mov.Yspeed(ngait)*gaitData.cycleTime)/gaitData.stepsInCycle;    % we have to move Stride/gaitData.pushSteps here
                gaits.(['leg' num2str(nleg)]).z = 0;                                                                                                 %   = speed*gaitData.cycleTime*gaitData.pushSteps/gaitData.stepsInCycle*gaitData.pushSteps
                gaits.(['leg' num2str(nleg)]).r = (mov.Rspeed(ngait)*gaitData.cycleTime)/gaitData.stepsInCycle;    %   = speed*gaitData.cycleTime/gaitData.stepsInCycle
                gaits.(['leg' num2str(nleg)]).ispushing = 1;
                gaits.(['leg' num2str(nleg)]).islowering = 0;
            end
        end
    end
end

out = gaits;

end
