 float lay=skinState.x; bool hide=false; int bn=(int)v.joints.x;
 if(lay<2.5||(lay>3.5&&lay<6.5)){
  if((bn==15||bn==16)&&4.>3.5){ // levels I to III: the original mesh has no turbine bones, nothing turns. Level IV: turbine and its base spin against each other on the tilted axis of the original; every rate comes from the cosmetic animations
   float D=133.2*viewTime.x; float X=0.; float E=skinTimes.x; float R0=skinTimes.y; float I=skinState.y; float R=R0*1.17333;
   if(E>=0.&&E<1.65)X=-133.2*min(E,.46)+456.*clamp(E-.46,0.,.33); // Equip: still for .46 s, then 689 a second for a third of a second
   if(R0>=0.&&R<2.934){ // Reload: runs down, stops for a second, comes back and kicks when the magazine locks
    float A=R<.41?651.*R:(R<1.40?267.:(R<2.05?267.+375.*(R-1.40):(R<2.17?511.+2300.*(R-2.05):787.+347.*(R-2.17)))); X=A-133.2*R0;}
   if(I>=0.&&I<11.18)X=I<.65?415.4*I:270.+(bn==15?8.55:34.2)*(I-.65); // Inspect: 568 in the intro, then 137 the turbine and 171 the base
   // Every shot: Fire Rot Speed climbs one over .1 s, starts to fall .02 s later at one over .5 s, and the idle spin runs at 1 + 5.8 x Fire Rot Speed. The engine keeps the last four shots; the seam when the oldest one leaves is spread over the gap between shots (ours).
   float4 g4=skinShots; float2 lo=float2(min(g4.x,g4.y),min(g4.z,g4.w)); float2 hi=float2(max(g4.x,g4.y),max(g4.z,g4.w)); float m1=max(lo.x,lo.y); float m2=min(hi.x,hi.y); float4 ag=float4(max(hi.x,hi.y),max(m1,m2),min(m1,m2),min(lo.x,lo.y)); // oldest first
   float X4=0.; float X3=0.; float f4=0.; float f3=0.; [unroll] for(int si=0;si<4;si++){ float a0=si==0?ag.x:(si==1?ag.y:(si==2?ag.z:ag.w)); float a1=si==0?ag.y:(si==1?ag.z:(si==2?ag.w:0.)); if(a0>=0.){ float dd=max(a0-max(a1,0.),0.);
     [unroll] for(int k2=0;k2<2;k2++){ float f0=k2==0?f4:f3; if(k2==0||si>0){ float aa=min(dd,.02); float rr=min((1.-f0)*.1,aa); float gg=f0+10.*rr; float su=f0*rr+5.*rr*rr+gg*(aa-rr); float bb=max(dd-.02,0.); float up=gg>=.9999?0.:min(min(bb,.08),(1.-gg)*.125); su=su+gg*up+4.*up*up; gg=gg+8.*up; float cc=min(bb-up,gg*.5); su=su+gg*cc-cc*cc; gg=max(gg-2.*cc,0.); if(k2==0){f4=gg;X4=X4+su;}else{f3=gg;X3=X3+su;} } } } }
   float ex=X4*772.56; if(ag.w>=0.&&ag.x>=0.){ float dr=(X4-X3)*772.56; float qu=bn==15?90.:360.; ex=ex+(floor(dr/qu+.5)*qu-dr)*saturate(ag.w/(bn==15?.09:clamp(ag.z-ag.w,.05,.5))); } X=X+ex;
   float KA=skinAction.z; if(skinEvent.x>.5&&KA>=0.&&KA<1.){ float d1=KA<.452?.452:.548; float u1=KA<.452?KA/.452:(KA-.452)/.548; float u2=u1*u1; float u3=u2*u1; float cv=KA<.452?(u3-2.*u2+u1)*d1*3.23+(3.*u2-2.*u3)*.7736+(u3-u2)*d1*.826:(2.*u3-3.*u2+1.)*.7736+(u3-2.*u2+u1)*d1*.826+(3.*u2-2.*u3)+(u3-u2)*d1*.242; X=X+360.*cv; } // a whole turn for every elimination, Turbine Rotation Timeline
   float an=(D-floor(D/360.)*360.+X)*.01745329*(bn==15?1.:-1.); float sn=sin(an); float cs=cos(an); float3 ax=float3(-.9718,0.,.2358); float3 pv=bn==15?float3(17.892,0.,9.012):float3(19.781,0.,8.554);
   float3 a=pos-pv; float3 b=v.n; float3 d=float3(v.tangent.x,v.tangent.y,v.tangent.z); a=a*cs+cross(ax,a)*sn+ax*dot(ax,a)*(1.-cs); b=b*cs+cross(ax,b)*sn+ax*dot(ax,b)*(1.-cs); d=d*cs+cross(ax,d)*sn+ax*dot(ax,d)*(1.-cs);
   pos=a+pv; v.n=b; v.tangent=float4(d.x,d.y,d.z,v.tangent.w);
  }
 }
 if(lay>5.5&&lay<6.5&&v.uv.x<1.5){ // outline: a shell that keeps the same width on screen
  float3 w=mul((float3x3)skin,pos)+float3(skin[0][3],skin[1][3],skin[2][3]); float u=max(length(mul((float3x3)skin,float3(1.,0.,0.))),1e-9); float e=lerp(.033,.1,saturate(length(w)/u/80.)); // Outline Thickness Near, Far, Distance
  pos=pos+float3(v.tangent.x,v.tangent.y,v.tangent.z)*e; pos=pos+mul(w,(float3x3)skin)*(.015/(u*u)); // a hair further away, so it never shows through seams
 }
 if(lay>7.5&&lay<8.5&&v.uv.x<9.5){ // cards that turn to face the camera; places, sizes and speeds are the ones of the Idle, Equip and Reload particle systems
  float3x3 r=(float3x3)skin; float3 o=float3(skin[0][3],skin[1][3],skin[2][3]); float u=max(length(mul(r,float3(1.,0.,0.))),1e-9);
  float kl=skinEvent.x; float st=kl<11.5?0.:(kl<23.5?1.:2.); float E=skinTimes.x; float R=skinTimes.y*1.17333; float2 h=float2(v.n.x,v.n.y); float3 c; float pt=floor(v.uv.x*.5+.0005);
  if(pt<.5){ // Laser: ParticleCube, 2.62663 a side, x StartSize (.3, .4 or .5; 9): 23.64 long and up to 1.31 wide, pivot -.5 in mesh units: from 7.32 ahead of (14,.25,10) to 16.32 behind it, under the emblem, on edge (MeshRotation .25 .465 .25).
   float3 a=mul(r,float3(14.,.25,10.))+o; a=mul(r,float3(21.143,.25,8.404))+o; float3 b=mul(r,float3(-1.926,.25,13.560))+o; c=(h.x<0.?a:b)+mul(r,float3(.2181,0.,.9759))*h.y*(.15+.05*st)*2.62663;}
  else{
   float3 at=float3(15.,.4,9.8); float2 sz=float2(1.,1.); float off=4.;
   bool mv=(E>=0.&&E<1.)||(skinTimes.y>=0.&&R<2.5); // Equip and Reload have their own pair of lights
   if(pt<1.5){sz=sz*(st<.5&&!mv?2.75:3.25); off=mv?0.:(st<.5?4.:2.); if(mv)at=float3(13.75,.75,10.);} // FakeGlowTurbine 5.5, 6.5, 6.5
   else if(pt<2.5){at=float3(20.,.75,9.); sz=sz*(st<.5&&!mv?3.5:4.5); off=st<.5||mv?2.:.5;} // FakeGlowBack 7, 9, 9
   else if(pt<3.5){at=float3(14.,0.,10.); sz=sz*15.; float a=max(E>=.45&&E<1.05?1.:0.,R>=1.35&&R<1.95?1.:0.); hide=a<.5;} // LensFlare and Godrays
   else{ // Embers: 3 or 6 every second, 1 to 3 s, speed (-30..-20,0,3..4) with a drag of 3, .4 to .2 units
    float id=floor(v.n.z*128.+.5); float q1=frac(sin(id*12.9898)*43758.5453); float q2=frac(sin(id*78.233)*24634.634); float q3=frac(sin(id*39.425)*13758.17); float life=1.+2.*q1; hide=(st<1.5&&id>6.5)||id>12.5; if(id>20.5)hide=true;
    float w=viewTime.x/life+q2; float n=floor(w); float f=frac(w); float fast=1.; if(E>=.3&&E<.3+life){f=(E-.3)/life; fast=1.65; hide=false;} if(R>=1.2&&R<1.2+life){f=(R-1.2)/life; fast=1.65; hide=false;} float q4=frac(sin((id+n*7.)*17.13)*9173.7); float tr=(1.-exp(-3.*f*life))/3.;
    if(id>20.5){ // Kill_Transition, the instant the 24th falls: Embers (150 to 50 a second, .2 to .45 s, .66 to .33 units) run from the stock to the barrel, 15 more burst out of the emblem
     float A=skinAction.z; hide=!(kl>23.5&&kl<24.5&&A>=0.&&A<2.1); float T=A; bool lg=id>69.5; life=lg?.33+1.67*q1:.2+.25*q1; w=lg?T/life:T/life+q2; n=floor(w); f=frac(w); if(lg&&w>=1.)hide=true; if(!lg){float tb=T-f*life; float ra=tb<.665?1.:lerp(1.,.3333,(tb-.665)/.665); if(n<1.||tb>1.33||(id-21.)/49.>ra)hide=true;}
     q4=frac(sin((id+n*7.)*17.13)*9173.7); float z0=q3*2.-1.; float xy=sqrt(1.-z0*z0); float dg=lg?12.:5.; float sp=lg?15.:(10.+2.5*q1)*(1.+q2); float t1=f*life; float run=(1.-exp(-dg*t1))/dg; float3 d=float3(xy*cos(6.2831853*q4),xy*sin(6.2831853*q4),abs(z0));
     at=lg?float3(-3.,0.,14.)+d*(1.+sp*run)+float3(0.,0.,20.*run):float3(40.*saturate((T-t1)/1.33),0.,15.-1.5*saturate((T-t1)/1.33))+d*(1.5+sp*run); sz=float2(1.,1.)*(.66-.33*q3)*(f<.055?f/.055:1.-(f-.055)/.945); off=2.;
    }else{
    at=float3(20.,-.75+q4,10.+2.*q3)+float3(-(20.+10.*q3)*fast,0.,3.+q4)*tr; float an=6.2831853*(q2+q3*f*life); at=at+.7*q1*float3(0.,cos(an),sin(an)); sz=sz*(.4-.2*q3)*(1.-saturate(f*1.333-.333)); off=1.;
    }
    v.uv.y=floor(f*63.9)+(h.y+.5)*.98; v.uv.x=8.+(h.x+.5)*.499; v.tangent=float4(1.,0.,0.,1.); h=h*2.; 
   }
   float3 a=mul(r,at)+o; float3 f=normalize(a); float3 x=normalize(cross(f,float3(0.,1.,0.))); float3 y=cross(x,f); c=a+(x*h.x*sz.x+y*h.y*sz.y-f*off)*u;}
  pos=mul(c-o,r)/(u*u); v.n=float3(h.x,h.y,1.); v.tangent=float4(1.,0.,0.,1.);
 }
 if(lay>7.5&&lay<8.5&&v.uv.x>11.5&&v.uv.x<15.5){float R=skinTimes.y*1.17333; float E=skinTimes.x; bool ga=(E>=.4&&E<1.1)||(R>=0.&&R<.70&&skinTimes.y>=0.)||(R>=1.3&&R<2.5); bool sm=skinTimes.z>=0.&&skinTimes.z<.25; hide=v.uv.x<13.5?!sm:!ga;} // the smoke lives for a shot, the glow for the draw and the reload
 bool tr=skinEvent.x>23.5&&skinEvent.x<24.5&&skinAction.z>=0.; // Kill_Transition
 if(lay>7.5&&lay<8.5&&v.uv.x>15.5)hide=!(tr&&skinAction.z<(v.uv.x<17.5?2.5:1.5));
 if(lay>8.5&&v.uv.x>3.5){hide=!(tr&&skinAction.z<(v.uv.x<5.5?2.85:2.9)); float3 w=mul((float3x3)skin,pos)+float3(skin[0][3],skin[1][3],skin[2][3]); float u=max(length(mul((float3x3)skin,float3(1.,0.,0.))),1e-9); pos=pos-mul(w,(float3x3)skin)*(.0012/(u*u));} // a hair closer, over the shell
 else if(lay>8.5){float insp=skinState.y>=.35&&skinState.y<11.2?1.:0.; hide=abs(floor(v.uv.x*.5+.0005)-insp)>.5;} // one set of flames for the hip, another for the inspect
 if(hide){skin=(float4x4)0;pos=float3(0.,0.,0.);}
