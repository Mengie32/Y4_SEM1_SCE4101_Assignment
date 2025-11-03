clear all;
close all;
clc;

[sine_clean_1k,sine_noisy_1k,time_1k] = genSineFunc(1,1,1000,0,1,0.01);
[sine_clean_20k,sine_noisy_20k,time_20k] = genSineFunc(1,1,20000,0,1,0.01);


save('Sine_Data.mat','time_1k','sine_clean_1k','sine_noisy_1k','time_20k','sine_clean_20k','sine_noisy_20k');

function [sine,noisy,t] = genSineFunc(f,A,Fs,t0,t1,A_n)
    %f = 1;
    %A = 1;
    
    %Fs = 1000;
    Ts = 1/Fs;
    
    t = t0:Ts:t1;
    
    sine = A*sin(2*pi*f*t);
    
    noise = sqrt(A_n)*randn(size(sine));
    
    noisy = sine+noise;
    
    figure;
    scatter(t,noisy,'.')
end