aminor = 1.; % Torus minor radius

Rmajor = 3.; % Torus major radius

theta = linspace(-pi, pi, 32) ; % Poloidal angle

phi = linspace(0., 2.*pi, 32) ; % Toroidal angle

[t, p] = meshgrid(phi, theta);

x = (Rmajor + aminor.*cos(p)) .* cos(t);

y = (Rmajor + aminor.*cos(p)) .* sin(t);

z = aminor.*sin(p);

surf(x, y, z);

axis equal;
view(3);

set(gca,'position',[0,0,1,1] );
print "-S300,300" -dpdfcrop "build/Chapter09D_Octave01.pdf"