function population=create_populaion( selected_centers,datas,size_pop)
%UNTÝTLED4 Summary of this function goes here
%   Detailed explanation goes here
selected_centers;
size(datas,1);

population=randi([1,size(datas,1)],size_pop,selected_centers);


end

