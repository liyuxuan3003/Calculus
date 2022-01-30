[x,y,z]=meshgrid(-1:0.2:1,-1:1:1,-1:0.2:1);

fx=z;
fy=y-y;
fz=-x;

[cx,cy,cz,cav] = curl(x,y,z,fx,fy,fz)

figure
quiver3(x,y,z,fx,fy,fz,0.4);
axis equal
view(50,30)
xlabel('X')
ylabel('Y')
zlabel('Z')
hold off;

figure
q=quiver3(x,y,z,cx,cy,cz,0.2);
axis equal
view(50,30)
xlabel('X')
ylabel('Y')
zlabel('Z')
hold off;