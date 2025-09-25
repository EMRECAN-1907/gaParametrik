function mutated_pop = mutation2(cross_over_pop, mutation_rate, datas)
   
   

    N = size(datas, 1);  
    [chromosome, genes] = size(cross_over_pop);
    mutated_pop = cross_over_pop;

    for i = 1:chromosome
        if rand < mutation_rate
            fprintf('***** Birey %d mutasyon geçiriyor *****\n', i);

            gene_idx = randi(genes); 
            current_genes = mutated_pop(i, :);

            fprintf('Deðiþtirilecek gen pozisyonu: %d (deðer: %d)\n', ...
                    gene_idx, current_genes(gene_idx));

   
            possible_genes = setdiff(1:N, current_genes);

            if ~isempty(possible_genes)
                new_gene = possible_genes(randi(length(possible_genes)));
                fprintf('Yeni gen olarak %d atanýyor\n', new_gene);
                mutated_pop(i, gene_idx) = new_gene;
            else
                fprintf('Uygun yeni gen bulunamadý (tüm genler zaten mevcut).\n');
            end

            fprintf('***** Birey %d güncellendi *****\n', i);
        end
    end


    fprintf('\nMutasyon sonrasý fark özetleri:\n');
    diff_mask = mutated_pop ~= cross_over_pop;
    total_changed_genes = sum(diff_mask(:));
    total_changed_individuals = sum(any(diff_mask, 2));
    fprintf('- Deðiþen gen sayýsý: %d\n', total_changed_genes);
    fprintf('- Deðiþen birey sayýsý: %d\n', total_changed_individuals);

 
%     assignin('base', 'mutated_pop', mutated_pop);
end
