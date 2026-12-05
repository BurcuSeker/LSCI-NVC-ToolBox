function M = average_epochs(y, epoch)

%%
nE = size(epoch,1);
M = nan(nE,1);
%%
for i=1:nE
    M(i) = median(y(epoch(i,1):epoch(i,1)));
end