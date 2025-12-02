s=tf('s');
G=33.8/(s*(0.27*s+1));
Flead = (0.29*s+1)/(0.29*0.15*s+1);
Fk = 0.25;
Flag = (1.13*s+1)/(1.13*s+0.0025);
margin(G*Fk*Flead*Flag);

%% ejifeiof
Gs=feedback(G*Flag*Fk*Flead,1);
stepinfo(Gs)