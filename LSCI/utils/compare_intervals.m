function z = compare_intervals(x,y)

%% find the maximum index in x and y
maxIndex = max([x(:);y(:)]);

%% convert x into vector of logicals
idx1 = zeros(maxIndex, 1);
for i = 1:size(x,1)
    idx1(x(i,1):x(i,2)) = 1;
end
%% convert y into vector of logicals
idx2 = zeros(maxIndex, 1);
for i = 1:size(y,1)
    idx2(y(i,1):y(i,2)) = 1;
end
%% find segments in x, not in y
idx3 = idx1 & ~idx2;

%% 
[z,temp] = find_positive_vector_segments(idx3);
if ~isnan(z)
    z = [z,temp];
else
    z = NaN;
end

%% draw the resulting intervals
% figure;
% draw_rectangles(z,[0 1],'k',0.05)
% draw_rectangles(x,[1 2],'r',0.05)
% draw_rectangles(y,[0 1],'g',0.05)
