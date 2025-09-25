function  mutation( cross_over_pop, mutation_rate,datas )
%UNTÝTLED3 Summary of this function goes here
%   Detailed explanation goes here
        N=length(datas);
        [chromosome, genes] = size(cross_over_pop);
        mutated_pop=cross_over_pop;
        for i =1:chromosome
            if rand<mutation_rate
                fprintf('***** %d **** \n',i)
                gene_idx=randi(genes);
                current_genes=cross_over_pop(i,:);
                disp(['Deðiþtirilecek gen: ', num2str(current_genes(gene_idx))])
                possible_genes=setdiff(1:N,current_genes);
            
                if ~isempty(possible_genes)
                    new_gene= possible_genes(randi(length(possible_genes)))
                    mutated_pop(i,:);
                    mutated_pop(i,gene_idx)=new_gene;
                    fprintf('!!!!!!!!!!!!! \n' )
                end
                    fprintf('***** %d **** \n',i)
            end
        end 
        cross_over_pop
        mutated_pop
        setdiff(mutated_pop,cross_over_pop)
%         mutated_pop-cross_over_pop
%         abc=mutated_pop(:);
%         max(abc)
%         min(abc)
end

