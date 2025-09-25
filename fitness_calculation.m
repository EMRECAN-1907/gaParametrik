function  [sum_distances,final_population,population_sum_distances_sorted]=fitness_calculation(datas, population )
%UNTÝTLED5 Summary of this function goes here
%   Detailed explanation goes here
    sum_distances=[];
    for i=1:size(population,1)
       population(i,:) 
       sub_datas=datas(population(i,:),:)
       pdist([sub_datas(:,1),sub_datas(:,2)])
       distances=sum(pdist([sub_datas(:,1),sub_datas(:,2)]))
%        fprintf('*-*-*-*-*-*-* \n')
       sum_distances(i,:)=distances
        
    end
    sum_distances;
    
    population_sum_distances=[population,sum_distances];
    [x, i ]=sort(population_sum_distances(:,end),'descend');
    population_sum_distances_sorted=population_sum_distances(i,:);
    final_population=population_sum_distances_sorted(:,1:end-1);
    sum_distances=sum_distances(i,:);
%     assignin('base', 'abc', population_sum_distances);

end

