function draw_rectangles(X, Y, color, alpha)
% function draw_rectangles(X, Y, color, alpha)

hold on
% if ~isvector(X)
%     error('First input must be a vector')
% end
if iscolumn(X)
    X=X';
end
%---
if all(X(:)>0) && size(X,2)==2
    XX = X;
else
    X = find(X>0);
    XX = [X(1) X(find(diff(X)>1)+1); X(find(diff(X)>1)) X(end)]';
end
XX(:,1)=XX(:,1)-0.5;
XX(:,2)=XX(:,2)+0.5;
for i=1:size(XX,1)
    hp = fill(XX(i,[1 2 2 1]),Y([1 1 2 2]), color);
    hp.FaceAlpha = alpha;
    hp.EdgeAlpha = 0.1;
end
% rectangle