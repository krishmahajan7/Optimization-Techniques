clc
clear all 
% Max Z : 2x1 + 3x2 + 5x3, s.t.
% 6x1 - 7x2 + 9x3 <= -4
% x1 + x2 + 4x3 = 10
% x1>=0, x3>=0, x2 unrestrictsed

% -6x1 + 7x2' - 7x2'' - 9x3 - s1 = 4
% x1 + x2' - x2'' + 4x3 = 10
% x1, x2', x2'', x3, s1 >= 0

% Step 1 - Input the parameters
A=[6 7 -7 -9 -1; 1 1 -1 4 0];
B=[4; 10];
C=[2 3 -3 5 0];

% Step 2 - To find number of variables (n) and constraints (m)
n=size(A,2);
m=size(A,1);

% Step 3 - Number of basic solutions
if (n>=m)
    nCm=nchoosek(n,m);
    pair=nchoosek(1:n,m);
else
    error("nCm does not exist")
end

% Step 4 - To find basic solutions
sol=[];
for i=1:nCm
    y=zeros(n,1);
    A1=A(:,pair(i,:));
    x=A1\B; % x=inv(A1)*B

    % Step 5 - To check feasibility condition
    if all(x>0 & x~=inf & x~=-inf)
        y(pair(i,:))=x;
        sol=[sol,y];
    end
end

% Step 6 - To find optimal solution
z=C*sol;
[zmax, zindex]=max(z);
bfs=sol(:,zindex);

% Step 7 - To print all solutions
optimal_value=[bfs',zmax];
optimal_bfs=array2table(optimal_value);
optimal_bfs.Properties.VariableNames(1:size(optimal_bfs,2))={'x1','x2','x3','x4','s1','z'}

