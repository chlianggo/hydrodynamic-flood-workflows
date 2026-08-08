%% Tshaped
clear all
Nxc=20;%number of x cells
Nyc=120;% number of y cells
n=20; %number of staircases
m=Nyc/n;% number of y cells in each staircase
for i=1:Nxc
    for j=1:Nyc
        k=fix((j-0.1)/m); % judge which staircase
    bathy1(i,j)=0.21+0.21*k;
    end
end

%for j=1:Nyc
       % k=fix((j-0.1)/m); % judge which staircase
   % zc(j)=1.04-0.08*k;
  %  end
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
