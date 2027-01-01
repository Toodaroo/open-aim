// Champions 2024 muzzle flash. Pixels at 1080p, y up, the muzzle at the origin.
// Every number below is the one of the particle systems MFlash and MFlash_Smoke. GodRays and Embers need the spread of the shot, which the engine does not tell, so they are left out.
// image: upper half r = nova spikes, g = their soft edge, b = drip noise; lower half, the plain Phantom: BlastDirectional and SplatRadialBody (r alpha, b brightness), clouds in g
// auxiliary, four cells: logo sdf (r,g,b) | logo burst (r,g,b) / prismatic rays, layered god ray, noise | three streaks, ember, streak alpha
static const float FX=1.25; // the effects hang from the silencer and grow with it
static const float LV=1.;
static const float3 LUT[33]={float3(0.0222,0.0060,0.2582),float3(0.0308,0.0072,0.2404),float3(0.0554,0.0091,0.2051),float3(0.0887,0.0113,0.1715),float3(0.1316,0.0141,0.1413),float3(0.1845,0.0172,0.1145),float3(0.2483,0.0208,0.0920),float3(0.3232,0.0247,0.0713),float3(0.4073,0.0290,0.0537),float3(0.5090,0.0337,0.0389),float3(0.5906,0.0490,0.0362),float3(0.6514,0.0823,0.0452),float3(0.7157,0.1275,0.0553),float3(0.7836,0.1829,0.0666),float3(0.8510,0.2523,0.0782),float3(0.9259,0.3349,0.0920),float3(0.9956,0.4260,0.1083),float3(1.0000,0.5000,0.1399),float3(1.0000,0.5809,0.1796),float3(1.0000,0.6655,0.2214),float3(1.0000,0.7568,0.2726),float3(1.0000,0.8591,0.3279),float3(1.0000,0.9691,0.3890),float3(1.0000,1.0000,0.4565),float3(1.0000,1.0000,0.5302),float3(1.0000,1.0000,0.6106),float3(1.0000,1.0000,0.6975),float3(1.0000,1.0000,0.7914),float3(1.0000,1.0000,0.8921),float3(1.0000,1.0000,0.9956),float3(1.0000,1.0000,1.0000),float3(1.0000,1.0000,1.0000),float3(1.0000,1.0000,1.0000)};
static const float2 LOC[16]={float2(1.0000,1.3000),float2(0.9926,1.2556),float2(0.9221,1.2110),float2(0.6976,1.0959),float2(0.5974,0.9462),float2(0.4975,0.7960),float2(0.4478,0.7164),float2(0.3980,0.6368),float2(0.3483,0.5572),float2(0.2985,0.4776),float2(0.2488,0.3980),float2(0.1990,0.3184),float2(0.1493,0.2388),float2(0.0995,0.1592),float2(0.0498,0.0796),float2(0.0000,0.0000)}; // ColorOverLife of the logo
static const float NUV[16]={.9,1.072,1.326,1.65,2.028,2.449,2.898,3.362,3.828,4.282,4.71,5.1,5.437,5.709,5.901,6.}; // UVyDistortion of the nova
float3 lut(float x){float v=saturate(x)*31.999; int i=int(v); return lerp(LUT[i],LUT[i+1],v-float(i));}
float lin1(float x){return x<=.04045?x/12.92:pow((x+.055)/1.055,2.4);} // the pictures the game keeps in sRGB
float disp1(float x){x=saturate(x); return x<.0031308?x*12.92:1.055*pow(max(x,.00001),.41667)-.055;}
float3 disp(float3 c){return float3(disp1(c.x),disp1(c.y),disp1(c.z));}
float3 cell(float2 q,float cx,float cy){ // one cell of the atlas, black outside of it
 if(q.x<=.004||q.x>=.996||q.y<=.004||q.y>=.996)return float3(0.,0.,0.); return auxiliary.SampleLevel(imageSampler,(q+float2(cx,cy))*.5,0).rgb;}
float ss(float a,float b,float x){return smoothstep(a,b,x);}
float rnd(float x){return frac(sin(x*12.9898+4.137)*43758.5453);}
// the silencer, the rail and the front sight cover their share of the burst: distance to their edge, negative inside
float barrel(float2 p){return min(max(max(max(max(max(max(max(max(max(max(-0.000*p.x-1.000*p.y-53.30,-0.631*p.x-0.776*p.y-30.06),-0.899*p.x-0.438*p.y-30.35),-0.994*p.x-0.108*p.y-28.17),-0.985*p.x+0.175*p.y-28.61),-0.586*p.x+0.811*p.y-29.07),-0.151*p.x+0.989*p.y-29.76),0.344*p.x+0.939*p.y-27.04),0.671*p.x+0.742*p.y-46.05),0.998*p.x+0.064*p.y-69.38),0.881*p.x-0.472*p.y-73.63),min(max(max(max(max(max(-1.000*p.x-0.000*p.y+21.20,-0.919*p.x+0.394*p.y+12.72),-0.237*p.x+0.971*p.y-18.18),-0.022*p.x+1.000*p.y-34.24),1.000*p.x-0.000*p.y-160.80),-0.000*p.x-1.000*p.y-60.80),max(max(max(max(max(max(-0.997*p.x+0.077*p.y+23.59,-0.919*p.x+0.394*p.y+11.02),-0.832*p.x+0.555*p.y-0.80),-0.000*p.x+1.000*p.y-60.80),0.832*p.x+0.555*p.y-84.01),0.998*p.x+0.067*p.y-73.64),0.217*p.x-0.976*p.y+13.08)));}
void over(inout float3 e,inout float a,float3 c,float w){w=saturate(w);e=e*(1.-w)+c*w;a=a+(1.-a)*w;}
// light that adds to the picture: what it does over a scene of average brightness
void add(inout float3 e,float3 c){float3 b=float3(.1,.1,.1); e=e+(disp(b+max(c,float3(0.,0.,0.)))-disp(b));}
float2 turn(float2 p,float t){float c=cos(t); float s=sin(t); return float2(p.x*c+p.y*s,p.y*c-p.x*s);}
// Level I fires the plain silenced Phantom flash, MFlash_Carbine_1P_VFX_Silence_Base: grey ramp LUT_BaseWeaponsGrayscale, .1 s, three sprites.
float grey(float x){ x=saturate(x); return x<.84?x*.258:lerp(.217,1.,(x-.84)/.16); }
float3 film(float2 q,float n,float cols,float rows,float2 at,float2 sz){ // one drawing of a film strip in the lower half: r alpha, b brightness
 if(q.x<.02||q.x>.98||q.y<.01||q.y>.99)return float3(0.,0.,0.); float2 c=float2(n-cols*floor(n/cols),floor(n/cols)); return image.SampleLevel(imageSampler,at+(c+q)/float2(cols,rows)*sz,0).rgb; }
float4 classic(float2 p,float age,float ads,float pick,float2 tip,float2 fw,float U){
 float3 e=float3(0.,0.,0.); float a=0.; float t=age*0.3; float u=t/.1; if(u>=1.)return float4(0.,0.,0.,0.); float sd=floor(pick+.5)*3.71+1.; float s1=rnd(sd*1.7); float s2=rnd(sd*2.9); float s3=rnd(sd*4.3);
 // RadialSmoke_MAT: 40 to 50 units, half size at birth and whole from a tenth of its life, grey .38, alpha .1, clouds round a centre
 float2 c=p-tip; float R=lerp(20.,25.,s1)*U*lerp(.5,1.,saturate(u*10.)); float r=length(c)/R; float an=frac(atan2(c.y,c.x)*.1591549+s2); float m=image.SampleLevel(imageSampler,float2(.004+.49*frac(an*2.),.504+.24*saturate(r)),0).g; over(e,a,float3(.38,.38,.38),m*.1*ss(1.,.6,r)*ss(152.,60.,length(p)));
 // RadialSmoke_MI: SplatRadialBody, drawings 0 to 5, 20 to 25 units, 100 units a second forward, grey .224, alpha .6 to .1, LUT_Min .4
 float kd=1./(1.+100.*t/109.); float2 q=turn(p-tip-fw*100.*t*kd,6.2831853*s3)/(lerp(20.,25.,s1)*U*kd); q=float2(s2>.5?q.x:-q.x,q.y)+.5; float n=u*5.; float f0=floor(n); float3 A=film(q,f0,3.,2.,float2(.5,.5),float2(.5,.5)); float3 B=film(q,min(f0+1.,5.),3.,2.,float2(.5,.5),float2(.5,.5)); float3 S=lerp(A,B,frac(n)); float br=grey(lerp(.4,1.,S.b))*.224; over(e,a,disp(float3(br,br,br)),S.r*lerp(.6,.1,u));
 // FrontSmoke_MI: BlastDirectional, from 10 x 200 to 4 x 100 units along the barrel, twice as long at the end, drawings 0 to 5 from a fifth of its life, .609 to .24, alpha 1 to 0
 float2 sz=lerp(float2(10.,200.),float2(4.,100.),s1); float len=sz.y*lerp(1.,2.,saturate(u*2.-1.)); float x1=len*.9; float2 end_=fw*x1/(1.+x1/109.); float L=max(length(end_),14.); float2 d=ads>.5?float2(0.,1.):normalize(end_); float al=dot(c,d)/L; float ac=dot(c,float2(d.y,-d.x))/(sz.x*U*lerp(1.,.35,saturate(al)));
 q=float2((s2>.5?ac:-ac)+.5,1.-(al*.9+.1)); n=saturate((u-.2)*1.25)*5.; f0=floor(n); A=film(q,f0,6.,1.,float2(0.,.5),float2(.5,.5)); B=film(q,min(f0+1.,5.),6.,1.,float2(0.,.5),float2(.5,.5)); S=lerp(A,B,frac(n)); br=grey(S.b)*lerp(.609,.24,saturate(u*5.)); over(e,a,disp(float3(br,br,br)),S.r*(1.-u));
 return float4(e,a);
}
// MFlash_FakeGlow_MAT, the sum of the game's own pixel shader: r from the centre (.5 the edge), colour x, alpha
float3 fake(float r,float cx,float al){float x=max((.5-r)*.285714,0.); float y=max((.33-r)*.187617,0.); return lut(x*cx)*saturate((x+y)*al*3.);}
float4 skinFlash(float2 p){
 float age=saturate(params.x); float ads=params.y>.5?1.:0.; float pick=params.w;
 float t=age*0.3; float sd=floor(pick+.5)*3.71+1.; float3 e=float3(0.,0.,0.); float a=0.;
 float U=lerp(9.3,17.2,ads)*FX; float2 tip=lerp(float2(-4.63,3.20),float2(0.,6.28),ads); float2 fw=lerp(float2(-1.04,.715),float2(0.,1.40),ads)*FX; /* MuzzlePoint_Silencer: 25.479 x 1.25 (Carbine Scale) from the Barrel bone, on the axis */ // pixels per unit, end of the silencer, one unit forward
 if(LV<1.5){float4 k0=classic(p,age,ads,pick,tip,fw,U); e=float3(k0.x,k0.y,k0.z); a=k0.w;} else {
 // Everything here is the sum of the game's own pixel shaders, blended in linear light: C what the flash adds, K what it leaves of the scene
 float3 C=float3(0.,0.,0.); float K=1.; float2 c=p-tip; float D=lerp(114.,103.,ads)/FX; float tn=t+rnd(sd)*7.;
 // Smoke_PS FakeGlow: 13 x 13, .1 s, (5,0,0), alpha 1 to 0
 float u=t/.1; if(u<1.)C=fake(length(c)/(13.*U),5.,1.-u);
 // Smoke_PS, MFlash_Nova_MAT: 13.5, .25 s, x.8 to 1 and x1 to .75, 25 units/s forward, colour x 1.5 to 0, alpha 1.7 to 0, Erosion 0 to .4, Panning .05 to -.2
 u=t/.25; if(u<1.){
  float k1=D/(D+25.*t); float2 q=turn((c-float2(.5*U,0.)-fw*25.*t*k1)/(13.5*U*k1*lerp(.8,1.,u)*lerp(1.,.75,saturate((u-.1)*1.11))),6.2831853*rnd(sd*1.7)); float r=length(q);
  if(abs(q.x)<.5&&abs(q.y)<.5){
   float an=frac(atan2(-q.y,q.x)*.1591549+1.); float n=image.SampleLevel(imageSampler,float2(frac(an+.05*tn),.002+.496*frac(r*1.32-.2*tn+9.)),0).b;
   float l=clamp((u-.1)*16.67,0.,14.999); int i=int(l); float ud=lerp(NUV[i],NUV[i+1],l-float(i)); l=clamp((u-.333)*4.5,0.,3.); float ero=l<1.?.074*l:(l<2.?lerp(.074,.193,l-1.):lerp(.193,.4,l-2.));
   float2 s=image.SampleLevel(imageSampler,float2(frac(an*2.),.002+.496*saturate(pow(max(2.*r+lerp(.05,-.2,u),.00001),ud))),0).rg; float s1=lin1(s.x); float s2=lin1(s.y);
   float R2=min(2.*r,1.); float sq=.25*s1*(R2+.1); float h=saturate((sq-.3)*-3.333333); float y=(saturate((r-.5)*-4.)*(n+.1)*s2+.33*(1.-R2))*h; float cx=u<.258?lerp(1.5,.989,u/.258):lerp(.989,0.,(u-.258)/.742); float cw=lerp(1.7,0.,saturate((u-.1)*1.11));
   float al=saturate(2.*saturate(2.*(saturate(n+.33)*s2+saturate(cw-.2)*sq-ero))*cw); C=C*(1.-al)+lut(saturate(y*cx))*h*al; K=K*(1.-al);
  }}
 // MFlash_PS, the two FakeGlow 12 units forward, 50 and 48 units nearer to the camera: 4 x 4, .2 s, colour x 4, alpha .4 to 0; 6 x 5, .1 s, colour x 1, alpha 1 to 0
 float2 far_=fw*12.*D/(D+12.); u=t/.2; if(u<1.)C=C+fake(length(c-far_)/(4.*U*D/(D-38.)),4.,.4*(1.-u)); u=t/.1; if(u<1.)C=C+fake(length((c-far_)/float2(6.,5.))/(U*D/(D-36.)),1.,1.-u);
 // MFlash_PS, MFlash_VCTlogo_MAT: 10 units, .25 s, x.9 to 1.33, 4 units forward; Erosion 0 to .5, UVdistortion 0 to .2
 u=t/.25; if(u<1.){
  float k4=D/(D+4.); float2 q=(c-float2(.2*U,0.)-fw*4.*k4)/(10.*U*k4*lerp(.9,1.33,u)); q=float2(q.x+.5,.5-q.y); if(q.x>0.&&q.x<1.&&q.y>0.&&q.y<1.){
   float n=cell(frac(q*.75+rnd(sd*2.3))*.98+.01,0.,1.).b; float l=clamp((u-.33)*4.84,0.,3.); float ero=l<1.?.099*l:(l<2.?lerp(.099,.306,l-1.):lerp(.306,.5,l-2.)); q=q-2.*(n-.5)*.2*saturate((u-.3)*1.43); float3 s=cell(q,0.,0.); s=float3(lin1(s.x),lin1(s.y),lin1(s.z)); float r=length(q-.5);
   l=clamp(u*15.,0.,14.999); int i=int(l); float2 cc=lerp(LOC[i],LOC[i+1],l-float(i)); float ca=.1*saturate(u*3.-2.); float z=max((.33-r)*.75188,0.); float w=max((.48-r)*1.470588,0.); float L=saturate((s.x*saturate(n+.25)-ca)*1.428571);
   float m=saturate(((s.y*4.+s.z)*saturate(n-ero)+.5*s.y+L)*cc.x*.5); C=C+(lut(saturate(((w+.1)*(L+z)+.33*s.y)*cc.y))+z*saturate(cc.y-.25))*m;
  }}
 // MFlash_PS FakeGlow: 5 x 5, .15 s, colour x 10, alpha 2 to 0, 5 units forward and 5 nearer
 u=t/.15; if(u<1.)C=C+fake(length(c-fw*5.*D/(D+5.))/(5.*U),10.,2.*(1.-u));
 // MFlash_PS, MFlash_Laser_MAT: 4 x 45 to 3 x 35 along the barrel, .075 s, twice as long at the end, one of three drawings
 u=t/.075; if(u<1.){
  float s1=rnd(sd*3.3); float2 sz=lerp(float2(4.,45.),float2(3.,35.),s1); float x1=sz.y*lerp(1.,2.,u)*.9; float2 end_=fw*x1*D/(D+x1); float L=max(length(end_),14.); float2 d=ads>.5?float2(0.,1.):normalize(end_); float al=dot(c,d)/L; float ac=dot(c,float2(d.y,-d.x))/(sz.x*U*lerp(1.,.55,saturate(al)));
  float v=1.-(al*.9+.1); if(abs(ac)<.5&&v>0.&&v<1.){float3 s=cell(float2((ac+.5+floor(rnd(sd*5.1)*2.999))/3.,v),1.,1.); float f=ac+.5; float q=2.*v*f*(1.-f); float a1=saturate(s.z+q); C=C*(1.-a1)+lut(lin1(s.x)+q)*a1; K=K*(1.-a1);}}
 // this engine blends in sRGB: the pair that gives the same result over a dark (.01) and a bright (.25) scene
 float3 e0=disp(C+K*float3(.01,.01,.01)); float3 e1=disp(C+K*float3(.25,.25,.25)); float3 sl=(e1-e0)/.43724; float kp=saturate((sl.x+sl.y+sl.z)*.33333); a=1.-kp; e=max(e0-kp*.09985,float3(0.,0.,0.));
 }
 // BarrelSmoke_PS: on levels II and III, light over the last units of the silencer, gone in a quarter of .25 s
 float bd=barrel(p); float bs=0.; float keep=ss(-1.2,1.2,bd);
 if(ads>.5){float hw=p.y>114.?0.:p.y>72.?23.:p.y>50.?lerp(90.,23.,(p.y-50.)/22.):90.+max(-p.y,0.)*.28; float vis=ss(-1.5,1.5,abs(p.x)-hw); return float4(saturate(e)*vis,saturate(a)*vis);} // behind the gun and its front sight
 float kb=keep; keep=keep*ss(.95,1.06,length((p-float2(10.,-86.))/float2(41.,56.)))*ss(-1.,1.,max(-50.-p.y,p.y*.8+p.x*.9-0.)+0.*p.x+999.*step(p.x,14.)+999.*step(-34.,p.y)); // the hand is in front of it
 float rimx=dot(p-float2(12.5,-3.),float2(.958,-.287))/U; float3 rim=disp(lut(.8)*.8)*bs*.42*ss(9.,0.,rimx)*ss(0.,2.2,rimx)*ss(-16.,1.,bd);
 e=e*keep; a=a*keep; if(rimx>0.)e=max(e,rim*(1.-kb)*ss(-34.,-26.,p.y));
 return float4(saturate(e),saturate(a));
}
