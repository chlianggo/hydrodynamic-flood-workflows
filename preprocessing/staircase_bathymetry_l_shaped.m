%% L-shaped
clear all
Nxc=60;%number of x cells
Nyc=20;% number of y cells
n=10; %number of staircases
m=Nxc/n;% number of y cells in each staircase
for i=1:Nyc
    for j=1:Nxc
        k=fix((j-0.1)/m); % decide which staircase
    bathy1(j,i)=1.35-0.15*k;
    end
end

%for j=1:Nyc
       % k=fix((j-0.1)/m); % decide which staircase
   % zc(j)=1.04-0.08*k;
  %  end
%% L-shaped


%%
%for i=1:300
%b(i)=a(300-i+1);
%end
%%
%for i=1:40
%    for j=1:256
%    manning(i,j)=0.03;
%    end
%end
