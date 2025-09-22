

aks = input("enter photo file name  :") ;  
inputstring = input("Enter the code    :",'s');
lenghth_of_input = length(inputstring);

[aks_lsb,size_asli]= photo_lsb(aks);

 if lenghth_of_input >   size_asli(1)/8; 
     disp("digits of password out of range")
      
    return  
 end
  
var_i = 0; 
var_j = 0;
var_k =0; 
c_aks= aks ;    %     c_aks =  OUTPUT PHOTO
var_matrix = variance(aks_lsb,size_asli,var_i,var_j,var_k );

  
[sorted_matrix,rgb_channnel] = dimension_merge(var_matrix,size_asli);   
  
[sorted_var,list_var] = sort( sorted_matrix(:));



binstr1 =dec2bin(inputstring,8);  %% String to binary
binstr2= binstr1' ;               %%  Transpose 
binstr =  str2num(binstr2(:) );   %%  Cut dimension

length(binstr(:));
 seed = randi([1,64],[1 length(binstr(:))]);
t = size(sorted_matrix) ;

for q = 1: length(binstr(:));
 
   [row,col] = ind2sub([t],list_var(q));
   var_matrix(row,col,rgb_channnel(row,col)) ;
   sub_matrix = aks(row*8-7:row*8  ,col*8-7:col*8,rgb_channnel(row,col));
  
   
    if binstr(q)== 1 & mod(sub_matrix(seed(q)),2) == 0  ;
           sub_matrix(seed(q))=   sub_matrix(seed(q)) + 1;
                     
   elseif  binstr(q)== 0  & mod(sub_matrix(seed(q)),2) == 1;
          sub_matrix(seed(q))= sub_matrix(seed(q)) - 1 ;
      end     
c_aks(row*8-7:row*8  ,col*8-7:col*8,rgb_channnel(row,col)) =sub_matrix ;        
    

end
seed = num2str(seed)

imshow(c_aks)
imwrite(c_aks,'coded_photo.bmp')
clearvars -except  c_aks;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%Functions%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function [lsb_photo,size_asli] = photo_lsb (aks) 
% help
% funct  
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
%%%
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
%%%
 function  [sorted_matrix,rgb_channnel] = dimension_merge(var_matrix,size_asli);
     for var_i = 1: size_asli(1) /8  ;
      for var_j = 1: size_asli(2)/8  ;
   [sorted_matrix(var_i,var_j),rgb_channnel(var_i,var_j)] =min( var_matrix(var_i,var_j,:));
      end
end
 end


