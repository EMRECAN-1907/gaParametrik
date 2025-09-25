function selected_index_total=roulette_wheel( population_sum_distances_sorted,sum_distances,final_population )
%UNTÝTLED7 Summary of this function goes here
%   Detailed explanation goes here
        probs=sum_distances./sum(sum_distances);
        cumulative_probs=cumsum(probs);
        selected_index_total=[];
        for i = 1:length(population_sum_distances_sorted)
          a=rand();
          selected_index=find(a<=cumulative_probs,1);
          selected_index_total(i)=selected_index;
        end
        selected_index_total;
end

