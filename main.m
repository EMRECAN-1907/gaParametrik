data

close all

% 
% X = datas(:,1);
% Y = datas(:,2);
% 
% % Grafik çizimi
% figure;
% scatter(X, Y, 'filled')
% title('X-Y Koordinat Noktalarý')
% xlabel('X')
% ylabel('Y')
% grid on
% axis equal
% f=@(x,y) x+y
% 
% f2=@(a,b) toplama(a,b)
% 
% f3 = @(varargin) toplama2(varargin{:})
% % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % % 

selected_centers=4; % verilen data setinden kaç adet merkez seçilmek isteniyor
size_pop=12; % kaç satýr populasyon oluþturacaksýn

population=create_populaion( selected_centers,datas,size_pop); % create population

[sum_distances,final_population,population_sum_distances_sorted]=fitness_calculation(datas, population );
iterasyon=0;
while iterasyon<500
iterasyon=iterasyon+1;
selected_index_total=roulette_wheel( population_sum_distances_sorted,sum_distances,final_population );
new_population=final_population(selected_index_total,:);
new_distances= sum_distances(selected_index_total,:);
new_population_sum_distances=population_sum_distances_sorted(selected_index_total,:);
[ new_population_sum_distances_sorted,new_population_sorted , new_distance_sorted]= sorted_pop( new_population_sum_distances,new_population , new_distances );
cross_over_pop=cross_over(0.8,new_population_sum_distances_sorted,new_population_sorted , new_distance_sorted );
mutated_pop = mutation2(cross_over_pop, 0.2, datas)
[sum_distances,final_population,population_sum_distances_sorted]=fitness_calculation(datas, mutated_pop )
end
% new_population= population_sum_distances_sorted(selected_index_total,:);