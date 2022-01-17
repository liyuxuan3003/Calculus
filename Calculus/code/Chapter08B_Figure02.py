#!/usr/bin/python3

for i in range (-10,11,2):
    for j in range(-10,11,2):
        x=i/10
        y=j/10
        color="{:.0f}".format((1-(x*x+y*y))*100)
        val="{:.2f}".format(1-(x*x+y*y))
        if 0<=x*x+y*y<=1:
            print(
                r"\addplot3[samples=2,mesh,color=red!"+color+
                r"!white,domain=0:"+val+
                r"] ({"+"{:.2f}".format(x)+r"},{"+"{:.2f}".format(y)+r"},{x});")