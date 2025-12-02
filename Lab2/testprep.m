%% Test so that G(s) bode plot is drawn correcly
s=tf('s');
G=32/(s+8);
bodeplot(G);
