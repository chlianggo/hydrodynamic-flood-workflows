clear all
%% output
cd(fullfile('data', 'staircase', 'output_t'))

d80=load('d000000080.asc');
v80=load('v000000080.asc');

%% info: T-shaped
nrows=300;
ncols=50;
length_step=6;
%%


for i=300:-1:1  %T all part n=1~300
    a(i*(-1)+301,1)=-7.30+(i*(-1)+301)*0.05; % y
    a(i*(-1)+301,2)=d80(25,i);  % h
    a(i*(-1)+301,3)=v80(25,i)*(-1); % velocity
    a(i*(-1)+301,4)=v80(25,i)^2*d80(25,i); % v2h
    a(i*(-1)+301,5)=v80(25,i)*(-1)/(9.806*d80(25,i))^0.5; % Fr
    a(i*(-1)+301,6)=v80(25,i)*(-1)*d80(25,i); % inflow
end


%a(146,:)=[]; %delete nrow=146 y=0m

n0=147; % n0=93/147
for i=n0:296 % y=0.05m~7.5m//-2.4~7.5m
    a0(i-n0+1,1)=a(i,1);
    a0(i-n0+1,2)=a(i,2);
    a0(i-n0+1,3)=a(i,3);
    a0(i-n0+1,4)=a(i,4);
    a0(i-n0+1,5)=a(i,5);
    a0(i-n0+1,6)=a(i,6);
end

nstep=length(a0)/length_step;
for i=1:nstep
    b(i,1)=a0(i*length_step,1); %y
    b(i,2)=a0(i*length_step,2); %h
    b(i,3)=a0(i*length_step,3); %v
    b(i,4)=a0(i*length_step,4); %v2h
    %b(i,5)=a0(i*length_step,5); %Fr
    %b(i,6)=a0(i*length_step,6); %inflow
end





%figure(2)
%X1 = linspace(min(x),max(x),600);           %将坐标均分成100份
%Y1 = linspace(min(y),max(y),300);
%[X,Y,F] = griddata(x,y,absv,X1',Y1,'v4');
