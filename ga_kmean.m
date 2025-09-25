function [best_coords, best_individual, best_distance, datas] = ga_kmean(N, value_range, selected_centers)
    % Açýklama:
    % N             : Toplam nokta sayýsý (veri kümesinde)
    % selected_centers: Seçilecek merkez sayýsý (K)

    clc; close all;

    % Rastgele veri oluþtur
    datas = randi(value_range, N, 2);

    % ?? GA parametreleri
    size_pop = 12;
    max_iter = 500;
    mutation_rate = 0.2;
    crossover_rate = 0.8;

    % ? GA baþlat
    population = create_populaion(selected_centers, datas, size_pop);
    [sum_distances, final_population, population_sum_distances_sorted] = fitness_calculation(datas, population);

    best_individual = final_population(1, :);
    best_distance = sum_distances(1);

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
    end

    best_coords = datas(best_individual(1,:), :);

    % ? Grafik çizimi
    figure;
    scatter(datas(:,1), datas(:,2), 20, [0.7 0.7 0.7], 'filled');
    hold on;
    scatter(best_coords(:,1), best_coords(:,2), 100, 'r', 'filled');
    plot(best_coords([1:end 1],1), best_coords([1:end 1],2), 'r--', 'LineWidth', 1.5);

    for i = 1:selected_centers
        text(best_coords(i,1), best_coords(i,2), ...
            sprintf('  #%d', best_individual(1,i)), ...
            'FontSize', 10, 'Color', 'k', 'FontWeight', 'bold');
    end

    title(sprintf('Seçilen En Uzak %d Nokta', selected_centers));
    xlabel('X');
    ylabel('Y');
    grid on;
    axis equal;

    % ? Sonuçlarý yazdýr
    fprintf('\n? Seçilen indexler: %s\n', mat2str(best_individual));
    fprintf('? En iyi toplam uzaklýk: %.4f\n', best_distance);
end
