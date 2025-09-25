function  sonuc=toplama2( varargin)
%UNTÝTLED3 Summary of this function goes here
%   Detailed explanation goes here

sonuc=0;

for i =1:length(varargin)
    s=cell2mat(varargin(i));
    sonuc=sonuc+s;
end




end

