clc
clear

% Put the normal stress values in this set. Maintain the same unit
% throughout the calculation
sxx =20000;
syy =13000;
szz =2000;

% Put the shear stresses on different planes
txy =5000;
tyz =11200;
tzx =12072;

% This part will determine thecoefficients required to solve the cubic
% equations
C2 = sxx + syy + szz;
C1 = sxx*syy +syy*szz + szz*sxx - txy^2 - tyz^2 - tzx^2;
C0 = sxx*syy*szz +2*txy*tyz*tzx - sxx*tyz^2 - syy*tzx^2 - szz*txy^2;

% Now comes the equations
syms x
eqn = x^3 - C2*x^2 + C1*x - C0 == 0;
S = solve(eqn);
sorted_S = sort(S); % This is an assending order sorting which will help us later

% There will be different stresses but we need only the max and the min
% value to calculate the maximum normal and shear stresses.
s1 = max(S); % Maximum normal stress
s3 = min(S); % Minimum normal stress
s2 = sorted_S(2); % To assign the middle value

fprintf('The principal normal stress is %f\n',s1)

% Now the calculation for the maximum shear stress or principal shear
% stress
t13 = abs(s1 - s3)/2;
fprintf('The principal shear stress is %f\n',t13)

% Although not required, but good to put the minimum value
fprintf('\nThe minimum normal stress is %f\n', s3)
fprintf('The middle value of normal stress %f\n', s2); % It can be suppresed if required

sVM = sqrt(s1^2 + s2^2 + s3^2 - s1*s2 - s2*s3 - s3*s1); % This is to determine the equivalent von-Misses stress

% This part can be avoided. This is just for clarity.
if s2 == 0
    fprintf('\nThis is a 2d Case\n')
else
    fprintf('\nThis is a 3D case\n')
end

fprintf('\nThe equivalent Von-Mises stress is %f\n', sVM)
