[x,y,z]=meshgrid(-1:0.2:1,-1:1:1,-1:0.2:1);

fx=z;
fy=y-y;
fz=-x;

quiver3(x,y,z,fx,fy,fz,0.4);
axis equal
view(50,30)
xlabel('X')
ylabel('Y')
zlabel('Z')

set(gca,'position',[0,0,1,1] );
print "-S300,300" -dpdfcrop "build/Chapter09E_Octave01.pdf"