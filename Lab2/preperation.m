%% Preperation 4

s=tf('s');
G=8/(s*(s/10+1));
bodeplot(G);

% 2) Since M < 15% by reading from figure 5.11 the phase marign needs to be
% over 50 degrees

% 3) Rise time < 0.06s ?????????

%% 6) 
s=tf('s');
G=8/(s*(s/10+1));
Flead = (0.1*s+1)/(0.1*0.25*s+1);
Fk = 3.4;
Flag = (0.46*s+1)/(0.46*s+0.034);

%Calcualtion
[GM, PM, wcg, wcp] = margin(G*Fk*Flead*Flag)
%Plot
margin(G*Fk*Flead*Flag);


%% 7) 
G=8/(s*(s/10+1));
Flead = (0.1*s+1)/(0.1*sqrt(0.12)*s+1);
Fk = 3.4;
Flag = (0.46*s+1)/(0.46*s+0.034);
Gs=feedback(G*Flag*Fk*Flead,1);

F=Flead*Fk;

Gv=feedback(G,F);
step(Gv)
