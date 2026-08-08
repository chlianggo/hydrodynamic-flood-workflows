clear all
%% output
cd(fullfile('data', 'staircase', 'output_l'))

d80=load('d000000080.asc');
u80=load('u000000080.asc');
v80=load('v000000080.asc');
absv=(u80.^2+v80.^2).^0.5;

%% info: L-shaped
nrows=300;
ncols=150;
length_step=6;
%%
x = 1:1:300;
y = 1:1:150;
figure(1)
quiver(x,y,v80,u80);
set(gca,'YDir','reverse');        % y-axis reverse

for i=300:-1:95  %L horizontal part n=1~206
    a(i*(-1)+301,2)=d80(25,i);  % h
    a(i*(-1)+301,3)=absv(25,i); % velocity
end

for j=36:129  %L vertical part n=206~300
    a(j+(207-36),2)=d80(j,95);
    a(j+(207-36),3)=absv(j,95);
end

for i=1:300
    a(i,1)=-7.30+i*0.05; % y
    a(i,4)=a(i,3)^2*a(i,2); % v2h
end


for i=147:296 % y=0.05m~7.5m
    a0(i-147+1,1)=a(i,1);
    a0(i-147+1,2)=a(i,2);
    a0(i-147+1,3)=a(i,3);
    a0(i-147+1,4)=a(i,4);
end

nstep=length(a0)/length_step;
for i=1:nstep
    b(i,1)=a0(i*length_step,1); %y
    b(i,2)=a0(i*length_step,2); %h
    b(i,3)=a0(i*length_step,3); %v
    b(i,4)=a0(i*length_step,4); %v2h
end




%figure(2)
%X1 = linspace(min(x),max(x),600);           %将坐标均分成100份
%Y1 = linspace(min(y),max(y),300);
%[X,Y,F] = griddata(x,y,absv,X1',Y1,'v4');
