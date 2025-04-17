[x,y,z]=sphere(32)

surf(x*3, y*3, z*3);

axis equal;
view(3);

set(gca,'position',[0,0,1,1] );
print "-S300,300" -dpdfcrop "build/Chapter09D_Octave02.pdf"