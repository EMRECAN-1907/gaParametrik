function [ new_population_sum_distances_sorted,new_population_sorted , new_distance_sorted]= sorted_pop(  new_population_sum_distances,new_population , new_distance )
%UNTÝTLED Summary of this function goes here
%   Detailed explanation goes here

    new_population_sum_distances;
    [a b] = sort(new_population_sum_distances(:,end),'descend');
    new_population_sum_distances_sorted=new_population_sum_distances(b,:);
    new_population_sorted=new_population(b,:);
    new_distance_sorted=new_distance(b,:);
    
end

