[x,y,z]=meshgrid(-1:0.2:1,-1:1:1,-1:0.2:1);

fx=z;
fy=y-y;
fz=-x;

[cx,cy,cz,cav] = curl(x,y,z,fx,fy,fz)

q=quiver3(x,y,z,cx,cy,cz,0.2);
axis equal
view(50,30)
xlabel('X')
ylabel('Y')
zlabel('Z')

set(gca,'position',[0,0,1,1] );
print "-S300,300" -dpdfcrop "build/Chapter09E_Octave02.pdf"