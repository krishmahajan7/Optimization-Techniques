%input,plot,axis,constraints,
clc 
clear all
%Z=4x1​+3x2
%6x1+4x2<=24
% x1+2x2<=6
% x2<=2
% x1,x2>=0​
A=[6 4;1 2;0 1];
B=[24;6;2];
C=[4 3];

%plot the graph 
x1=0:1:max(B);
x21=(B(1)-A(1,1).*x1)./A(1,2);
x22=(B(2)-A(2,1).*x1)./A(2,2);
x23=(B(3)-A(3,1).*x1)./A(3,2);
x21=max(x21,0);
x22=max(x22,0);
x23=max(x23,0);
plot(x1,x21,'m',x1,x22,'b',x1,x23,'g')

%points of intersection with axis 
c1=find(x1==0);
cx1=find(x21==0);
Line1=[x1([cx1,c1]);x21([cx1,c1])]';
cx2=find(x22==0);
Line2=[x1([cx2,c1]);x22([cx2,c1])]';
cx3=find(x23==0);
Line3=[x1([cx3,c1]);x23([cx3,c1])]';
corpt=unique([Line1;Line2;Line3],'rows');

%point of intersection of constraints 
point=[0;0];
for i=1:size(A,1)
    for j=i+1:size(A,1)
        A1=A([i j],:);
        B1=B([i j]);
        x=inv(A1)*B1;
        point=[point x];
    end
end


ptt=point';
allpoints=[ptt;corpt];
points=unique(allpoints,'rows');

for i=1:size(points,1)
const1(i)=A(1,1)*points(i,1)+A(1,2)*points(i,2)-B(1);
const2(i)=A(2,1)*points(i,1)+A(2,2)*points(i,2)-B(2);
const3(i)=A(3,1)*points(i,1)+A(3,2)*points(i,2)-B(3);


s1=find(const1>0);
s2=find(const2>0);
s3=find(const3>0);

end

s=unique([s1 s2 s3]);
points(s,:)=[];

value=points*C';
table=[points value];
[obj,index]=max(value);
X1=points(index,1);
X2=points(index,2);
fprintf("value of the objective function is %f at (%f,%f):",obj,X1,X2)