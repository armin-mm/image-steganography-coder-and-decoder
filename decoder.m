

seed_entered= input ('input seed : ','s')
decode_seed=str2num(seed_entered);
% size_seed =size(seed)
%  a= num2str(seed)
  
% for i = 1 :size_seed(2)
%     disp(seed(i))
% end
   
% a =size(seed)
c_aks =  input ('enter the name of coded photo : ')  ;
size_dec = size(c_aks) ;
 c_aks_lsb = c_aks;
 [c_aks_lsb , size_dec] = photo_lsb (c_aks) ;
 
var_j =0;
var_k = 0;
var_i = 0;

var_matrix = variance(c_aks_lsb,size_dec,var_i,var_j,var_k );
[sorted_matrix,rgb_channnel] = dimension_merge(var_matrix,size_dec);

  [sorted_var,list_var] = sort( sorted_matrix(:));
    
  len_code = length(decode_seed)/ 8 ;
    
    t = size(sorted_matrix) ;

   for q = 1 : length(decode_seed(:)/8)

      [row,col] = ind2sub([t],list_var(q));
      deocoding_sub_matrix = c_aks(row*8-7:row*8  ,col*8-7:col*8,rgb_channnel(row,col));
      
          ramz(q)=mod(deocoding_sub_matrix(decode_seed(q)),2);
      
      
    
   end

  shape_ramz=reshape(ramz,8,[]).' ;
  a = num2str (shape_ramz());
 b = bin2dec(a);
 c = char (b);
final_ramz = convertCharsToStrings(c)
 clearvars -except  c_aks final_ramz;
 imshow (c_aks)
 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%FUNCTIONS%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [lsb_photo,size_asli] = photo_lsb (aks) 
  
size_asli = size(aks) ;
lsb_photo = aks ;
for i = 1 : size_asli (1)   ;
    for j = 1 : size_asli(2) ;
        for k = 1: 3;
            if mod(aks(i,j,k),2)==1 ;
               lsb_photo (i,j,k) =  aks(i,j,k) -1 ;

            
            end
        end
    end
end
end
function var_matrix = variance(aks_lsb,size_asli,var_i,var_j,var_k )    
for i = 1 : 8 : size_asli(1) - 7 ;
    var_j =0;
    
    var_i = var_i + 1;
  for j = 1 : 8 : size_asli(2) - 7 ;
      var_j =var_j + 1 ;
      var_k = 1;
     for k = 1: 3 
       
        var_matrix(var_i ,var_j,var_k)= var(double(aks_lsb(i:i+7,j:j+7,k)),0,'all') ;
         var_k =var_k + 1;
     end
     end 
end
end

 function  [sorted_matrix,rgb_channnel] = dimension_merge(var_matrix,size_asli);
     for var_i = 1: size_asli(1) /8  ;
      for var_j = 1: size_asli(2)/8  ;
   [sorted_matrix(var_i,var_j),rgb_channnel(var_i,var_j)] =min( var_matrix(var_i,var_j,:));
      end
end
 end