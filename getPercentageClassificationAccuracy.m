% SCE4101 - Computational Intelligence
% Department of Systems and Control Engineering
% Nathaniel Barbara

function percentAcc = getPercentageClassificationAccuracy(t,y)
    NaN_pointers = find(isnan(t(1,:)) == 1);
    t(:,NaN_pointers) = [];
    y(:,NaN_pointers) = [];
    
    
    tind = vec2ind(t);
    yind = vec2ind(y);
    percentAcc = 100*(sum(tind == yind)/numel(tind)); %All
    
    return
end