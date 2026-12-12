%Eric J. Wyers
%wyers@tarleton.edu
%ELEN 2425
%lab4demo_student_demo.m
%lab4, demo matlab for mean, std, histogram, etc.

clc
format shorteng

%students using matlab will enter their measured values as a vector;
%using a row vector here, but column vector could also be used:
rmeas=[467.02e+003 462.60e+003 465.48e+003 462.31e+003 ...
   464.10e+003 465.66e+003 466.10e+003 464.48e+003 ...
   466.32e+003 464.30e+003 465.88e+003 463.62e+003];
rsamp=length(rmeas); %can have Matlab figure out the sample count ...
%rsamp=12; %... or you can hard code it; 12 samples used in this lab

figure(1)
%hist(rmeas) %produces histogram with default 10 bins -- see help hist
%update: matlab is recommending to use histogram now, instead of hist:
histogram(rmeas)
ylabel('# of occurences')
xlabel('resistance [ohms]')
title('measured resistances; lab4, part (a)')

meanR=mean(rmeas);
stdR=std(rmeas);
varR=var(rmeas);
minR=min(rmeas);
maxR=max(rmeas);
Rmin=meanR-3*stdR; %min in the 3-sigma sense
Rmax=meanR+3*stdR; %max in the 3-sigma sense

disp('the number of samples is:')
disp(rsamp)
disp('the sample mean is:')
disp(meanR)
disp('the sample standard deviation is:')
disp(stdR)
disp('the sample variance is:')
disp(varR)
disp('the sample minimum is:')
disp(minR)
disp('the sample maximum is:')
disp(maxR)
disp('the minimum resistance in the 3-sigma sense is:')
disp(Rmin)
disp('the maximum resistance in the 3-sigma sense is:')
disp(Rmax)

%two ways to dump the rmeas vector out to the matlab prompt/command line
disp(rmeas') %method #1; taking the transpose since rmeas is a row vector
%rmeas' %method #2; taking the transpose since rmeas is a row vector

% part (e) monte carlo verification of part (d) results:

rng('shuffle') %shuffle the random number generator
monte_carlo_runs=1000; %set the number of monte carlo iterations

%use different number for standard deviation so that I am not just
%giving the answers away! :-)
vs=678; %you should use 100 V, as given in the lab assignment!
meanR_demo=470e3; %you should use what you get above!
stdR_demo=20e3; %you should use the standard deviation you get above!

r1min=meanR_demo-3*stdR_demo;
r1max=meanR_demo+3*stdR_demo;
r2min=meanR_demo-3*stdR_demo;
r2max=meanR_demo+3*stdR_demo;

% see the following in help rand; this is used below in the for loop:
% r = a + (b-a).*rand(100,1); <-- a is the minimum value, b is the max

vout=zeros(1,monte_carlo_runs); %pre-allocate memory needed to store vout

for k=1:monte_carlo_runs
    r1=r1min+(r1max-r1min)*rand(1); %using uniform distribution, not normal, which is randn
    r2=r2min+(r2max-r2min)*rand(1); %using uniform distribution, not normal, which is randn
    vout(1,k)=(r2/(r1+r2))*vs;
end

voutmin=min(vout);
voutmax=max(vout);
disp('voutmin from monte carlo run is:')
disp(voutmin)
disp('voutmax from monte carlo run is:')
disp(voutmax)

kindexvec=1:1:monte_carlo_runs;
voutsort=sort(vout,'ascend');

figure(2)
plot(kindexvec, voutsort, 'k.')
xlabel('monte carlo index')
ylabel('sorted vout [V]')
figure(3)
histogram(voutsort)
ylabel('# of occurences')
xlabel('vout [V]')
title('monte carlo results for vout; lab4, part (e)')

format short %note that format shorteng was set up at the top of this script