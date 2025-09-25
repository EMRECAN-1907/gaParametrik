function cross_over_pop=cross_over(crossover_rate,new_population_sum_distances_sorted,new_population_sorted , new_distance_sorted )
%UNTÝTLED2 Summary of this function goes here
%   Detailed explanation goes here

    crossover_rate;
    array_perm=randperm(length(new_distance_sorted));
    cross_over_pop=[];
    fprintf('****************** \n')
    for i=1:2:length(new_population_sum_distances_sorted)
        crossover_rate_for=rand();
        if crossover_rate_for<=crossover_rate
            fprintf('çaprazlama yapýlacak')
                v1=array_perm(i);
                v2=array_perm(i+1);
                parent1=new_population_sorted(v1,:);
                parent2=new_population_sorted(v2,:);
                cut_point=randi([2,length(parent1)-1],1);
                child1=[parent1(1:cut_point), parent2(cut_point+1:end)];
                child2=[parent2(1:cut_point), parent1(cut_point+1:end)];
                fprintf('****************** \n')
                cross_over_pop(i,:)=child1;
                cross_over_pop(i+1,:)=child2;
        else
            fprintf('çaprazlama yapýlmayacak!')
            v1=array_perm(i);
            v2=array_perm(i+1);
            new_population_sorted(v1,:);
            new_population_sorted(v2,:);
            cross_over_pop(i,:)=new_population_sorted(v1,:);
            cross_over_pop(i+1,:)=new_population_sorted(v2,:);
            fprintf('****************** \n')
        end
        fprintf('****************** \n')
    end 
    cross_over_pop
    
end

