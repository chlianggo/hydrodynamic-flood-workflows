clear all
%% output
cd(fullfile('data', 'staircase', 'output_y'))

d80=load('d000000080.asc');
u80=load('u000000080.asc');
v80=load('v000000080.asc');
absv=(u80.^2+v80.^2).^0.5;

%% info: Y-shaped
nrows=300;
ncols=150;
length_step=6;
%%
x = 1:1:300;
y = 1:1:150;
figure(1)
quiver(x,y,v80,u80);
set(gca,'YDir','reverse');        % y-axis reverse
%% L part

%2D pre
for i=300:-1:95  % L horizontal part n=1~206
    a(i*(-1)+301,2)=d80(25,i);  % h
    a(i*(-1)+301,3)=absv(25,i); % velocity
    %c(i*(-1)+301,2)=d80(25,i);  % h  //T horizontal part n=1~206
    %c(i*(-1)+301,3)=absv(25,i); % velocity
end

for j=36:129  % L vertical part n=206~300
    a(j+(207-36),2)=d80(j,90);
    a(j+(207-36),3)=absv(j,90);
end

for i=1:300 % L all y/v2h
    a(i,1)=-7.30+i*0.05; % y
    a(i,4)=a(i,3)^2*a(i,2); % v2h
    a(i,5)=a(i,3)/((9.806*a(i,2))^0.5); % Fr=u/(gh)^0.5
end

for i=147:296 % y=0.05m~7.5m
    a0(i-147+1,1)=a(i,1);
    a0(i-147+1,2)=a(i,2);
    a0(i-147+1,3)=a(i,3);
    a0(i-147+1,4)=a(i,4);
    a0(i-147+1,5)=a(i,5);
end

nstep=length(a0)/length_step;
for i=1:nstep
    b(i,1)=a0(i*length_step,1); %y
    b(i,2)=a0(i*length_step,2); %h
    b(i,3)=a0(i*length_step,3); %v
    b(i,4)=a0(i*length_step,4); %v2h
    b(i,5)=a0(i*length_step,5); %Fr
end
% for i=80:-1:1  % T rest part n=206~286 (300~220)
%     c(287-i,2)=d80(25,i);
%     c(287-i,3)=absv(25,i);
% end

% for i=1:286 % T all y/v2h
%     c(i,1)=-7.30+i*0.05; % y
%     c(i,4)=a(i,3)^2*a(i,2); % v2h
% end



%% T part

%2D pre
for i=[300:-1:1]  % T horizontal part n=1~80, 83~300

       c(301-i,1)=-7.30+(i*(-1)+301)*0.05; % y
       c(301-i,2)=d80(25,i);  % h
       c(301-i,3)=absv(25,i); % velocity
       c(301-i,4)=absv(25,i)^2*d80(25,i); % v2h
       c(301-i,5)=absv(25,i)/((9.806*d80(25,i))^0.5); % Fr
end
c(220,:)=[];c(219,:)=[]; %delete nrow=81,82

for i=1:298
    c(i,1)=-7.30+i*0.05; %update c(1,:) a(83,1)=c(81,1)
end

for i=147:296 % y=0.05m~7.5m
    c0(i-147+1,1)=c(i,1);
    c0(i-147+1,2)=c(i,2);
    c0(i-147+1,3)=c(i,3);
    c0(i-147+1,4)=c(i,4);
    c0(i-147+1,5)=c(i,5);
end

nstep=length(c0)/length_step;
for i=1:nstep
    d(i,1)=c0(i*length_step,1); %y
    d(i,2)=c0(i*length_step,2); %h
    d(i,3)=c0(i*length_step,3); %v
    d(i,4)=c0(i*length_step,4); %v2h
    d(i,5)=c0(i*length_step,5); %Fr
end


%% 3D fig depth
%bathy_j=load('bathy_staircase_j.asc');
%baty0=flipdim(bathy_j,2);
x = -7.25:0.05:7.70;
y = 0.05:0.05:150*0.05;
depth0=flipdim(d80,2); %d80 flipped
depth=depth0;
depth(:,[297:300,1:146]) = []; % y=0.05m~7.5m total depth
x(:,[297:300,1:146]) = []; % y=0.05m~7.5m total depth
nstep=length(c0)/length_step; %nstep=num of horizeontal steps of Y-shaped
depth_select=depth;

for i=nstep:-1:1
    depth_select([16:35],[i*6-5:i*6-1]) = nan;
end


nstep2=9; %nstep2=num of vertical steps of L-shaped
for j=nstep2:-1:1
    depth_select([35+j*6-5:35+j*6-1],[55:74]) = nan;
end
depth_inter1=depth_select;


%interpolation
for i=16:35
    depth_inter1(i,:)=fillmissing(depth_select(i,:),'linear','SamplePoints',x);
end
depth_inter2=depth_inter1;
depth_inter1(36,:)=depth(36,:);

for j=55:74
    depth_inter2(:,j)=fillmissing(depth_inter1(:,j),'linear','SamplePoints',y);
end


%eta0=depth0+bathy0;
figure(2)
surf(x,y,depth_inter2)


% L horizontal part


%% 3D velocity
x = -7.25:0.05:7.70;
y = 0.05:0.05:150*0.05;
velocity0=flipdim(absv,2); %d80 flipped
velocity=velocity0;
velocity(:,[297:300,1:146]) = []; % y=0.05m~7.5m total depth
x(:,[297:300,1:146]) = []; % y=0.05m~7.5m total depth
nstep=length(c0)/length_step; %nstep=num of horizeontal steps of Y-shaped
velocity_select=velocity;


for i=nstep:-1:1
    velocity_select([16:35],[i*6-5:i*6-1]) = nan;
end

nstep2=9; %nstep2=num of vertical steps of L-shaped
for j=nstep2:-1:1
    velocity_select([35+j*6-5:35+j*6-1],[55:74]) = nan;
end
velocity_inter1=velocity_select;


%interpolation
for i=16:35
    velocity_inter1(i,:)=fillmissing(velocity_select(i,:),'linear','SamplePoints',x);
end
velocity_inter2=velocity_inter1;
velocity_inter1(36,:)=velocity(36,:);

for j=55:74
    velocity_inter2(:,j)=fillmissing(velocity_inter1(:,j),'linear','SamplePoints',y);
end


%eta0=depth0+bathy0;
figure(3)
surf(x,y,velocity_inter2)





% u0=flipdim(u80,2); %u80 flipped
% u=u0;
% u(:,1:146) = [];
%
% v0=flipdim(v80,2); %v80 flipped
% v=v0;
% v(:,1:146) = [];
%
% x = 1:1:300;
% y = 1:1:150;
% figure(1)
% quiver(x,y,v80,u80);
% set(gca,'YDir','reverse');        % y-axis reverse
% % figure(2)
% % X1 = linspace(min(x),max(x),600);
% % Y1 = linspace(min(y),max(y),300);
% % [X,Y,F] = griddata(x,y,absv,X1',Y1,'v4');
