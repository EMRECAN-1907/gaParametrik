close all; clc; clear all;
data
selected_centers = 4;
size_pop = 12;
max_iter = 500;
mutation_rate = 0.2;
crossover_rate = 0.8;

population = create_populaion(selected_centers, datas, size_pop);
[sum_distances, final_population, population_sum_distances_sorted] = fitness_calculation(datas, population);

best_individual = final_population(1, :);
best_distance = sum_distances(1);

figure; % Çizimi baþtan açalým
for iter = 1:max_iter
    selected_index_total = roulette_wheel(population_sum_distances_sorted, sum_distances, final_population);
    new_population = final_population(selected_index_total, :);
    new_distances = sum_distances(selected_index_total, :);

    [new_population_sum_distances_sorted, new_population_sorted, new_distance_sorted] = ...
        sorted_pop([new_population new_distances], new_population, new_distances);

    cross_over_pop = cross_over(crossover_rate, new_population_sum_distances_sorted, new_population_sorted, new_distance_sorted);
    mutated_pop = mutation2(cross_over_pop, mutation_rate, datas);
    [sum_distances, final_population, population_sum_distances_sorted] = fitness_calculation(datas, mutated_pop);

    if max(sum_distances) > best_distance
        best_distance = max(sum_distances);
        best_individual = final_population(sum_distances == best_distance, :);
    end

    fprintf('[%03d] En iyi toplam uzaklýk: %.4f\n', iter, best_distance);

    % --- Her iterasyonda çizim yap ---
    clf; % önce figürü temizle
    scatter(datas(:,1), datas(:,2), 20, [0.7 0.7 0.7], 'filled');
    hold on;
    
    current_coords = datas(best_individual(1,:), :);
    scatter(current_coords(:,1), current_coords(:,2), 100, 'r', 'filled');
    plot(current_coords([1:end 1],1), current_coords([1:end 1],2), 'r--', 'LineWidth', 1.5);

    for i = 1:selected_centers
        text(current_coords(i,1), current_coords(i,2), ...
            sprintf('  #%d', best_individual(1,i)), ...
            'FontSize', 10, 'Color', 'k', 'FontWeight', 'bold');
    end
    
    title(sprintf('Ýterasyon: %d | En iyi toplam uzaklýk: %.4f', iter, best_distance));
    xlabel('X');
    ylabel('Y');
    grid on;
    axis equal;
    drawnow; % çizimi anýnda yap
    pause(0.01); % 0.5 saniye bekle
end

fprintf('\nSeçilen indexler: %s\n', mat2str(best_individual(1,:)));
fprintf('Toplam uzaklýk: %.4f\n', best_distance);
