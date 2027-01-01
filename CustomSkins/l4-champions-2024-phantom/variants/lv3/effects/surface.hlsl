// Champions 2024 Phantom. Layers: 1 body, 2 top shell, 3 sight, 4 silencer, 5 lights, 6 outline, 7 glass, 8 laser, 9 aura.
static const float LEVEL=3.;
float ss(float a,float b,float x){return smoothstep(a,b,x);}
float4 liq(float2 u){return iridescenceMask.Sample(materialSampler,u);} // r folds, g bright veins, b drips, a cells
float kills(){return LEVEL<3.5?0.:skinEvent.x;}
// ramp of the liquid: deep violet, violet, magenta, coral, cream
// The liquid, from the game's own recipe: its gradient, its second set of coordinates (one scale and offset per piece), its scales and speeds.
static const float3 LQU[10]={float3(0.6780,0.0000,0.0141),float3(0.6785,0.0000,0.2952),float3(0.6785,0.0005,0.2748),float3(-0.6784,-0.0001,0.7337),float3(0.6792,0.0001,-0.0226),float3(0.6773,-0.0002,-0.0011),float3(0.3869,-0.0305,-0.0017),float3(0.3886,-0.0002,-0.1873),float3(0.3861,0.0380,-0.2890),float3(0.3893,0.0000,-0.2436)};
static const float3 LQV[10]={float3(0.0000,0.6779,0.0015),float3(0.0002,0.6777,-0.4968),float3(-0.0027,0.6772,-0.2048),float3(0.0000,-0.6780,0.7269),float3(0.0003,0.6781,0.2143),float3(0.0003,0.6781,-0.2844),float3(0.0318,0.3885,0.3142),float3(0.0001,0.3865,0.3299),float3(-0.0363,0.3880,0.3391),float3(-0.0002,0.3896,0.6090)};
static const float3 LUT[17]={float3(0.0137,0.0027,0.0409),float3(0.0252,0.0040,0.0823),float3(0.0331,0.0070,0.1441),float3(0.0630,0.0103,0.1500),float3(0.1274,0.0137,0.1095),float3(0.2195,0.0185,0.0762),float3(0.3372,0.0232,0.0497),float3(0.4910,0.0296,0.0284),float3(0.6172,0.0545,0.0252),float3(0.7084,0.0999,0.0284),float3(0.8148,0.1746,0.0331),float3(0.9301,0.2747,0.0382),float3(1.0000,0.4125,0.0666),float3(1.0000,0.6105,0.1529),float3(1.0000,0.8632,0.2789),float3(1.0000,1.0000,0.4508),float3(1.0000,1.0000,0.6795)};
float3 lut(float x){float q=saturate(x)*15.999; int k=(int)q; return lerp(LUT[k],LUT[k+1],q-(float)k);}
static const float3 LUA[33]={float3(0.0222,0.0060,0.2582),float3(0.0308,0.0072,0.2404),float3(0.0554,0.0091,0.2051),float3(0.0887,0.0113,0.1715),float3(0.1316,0.0141,0.1413),float3(0.1845,0.0172,0.1145),float3(0.2483,0.0208,0.0920),float3(0.3232,0.0247,0.0713),float3(0.4073,0.0290,0.0537),float3(0.5090,0.0337,0.0389),float3(0.5906,0.0490,0.0362),float3(0.6514,0.0823,0.0452),float3(0.7157,0.1275,0.0553),float3(0.7836,0.1829,0.0666),float3(0.8510,0.2523,0.0782),float3(0.9259,0.3349,0.0920),float3(0.9956,0.4260,0.1083),float3(1.0000,0.5000,0.1399),float3(1.0000,0.5809,0.1796),float3(1.0000,0.6655,0.2214),float3(1.0000,0.7568,0.2726),float3(1.0000,0.8591,0.3279),float3(1.0000,0.9691,0.3890),float3(1.0000,1.0000,0.4565),float3(1.0000,1.0000,0.5302),float3(1.0000,1.0000,0.6106),float3(1.0000,1.0000,0.6975),float3(1.0000,1.0000,0.7914),float3(1.0000,1.0000,0.8921),float3(1.0000,1.0000,0.9956),float3(1.0000,1.0000,1.0000),float3(1.0000,1.0000,1.0000),float3(1.0000,1.0000,1.0000)};
float3 luta(float x){float q=saturate(x)*31.999; int k=(int)q; return lerp(LUA[k],LUA[k+1],q-(float)k);} // LUT_Champions2024: laser, sparks, rays
static const float3 LUB[33]={float3(0.0232,0.0030,0.0666),float3(0.0262,0.0040,0.0782),float3(0.0301,0.0052,0.0920),float3(0.0337,0.0065,0.1070),float3(0.0382,0.0080,0.1248),float3(0.0430,0.0100,0.1427),float3(0.0474,0.0119,0.1620),float3(0.0529,0.0141,0.1845),float3(0.0587,0.0164,0.2069),float3(0.0639,0.0189,0.2308),float3(0.0694,0.0217,0.2582),float3(0.0772,0.0247,0.2853),float3(0.0965,0.0279,0.2747),float3(0.1329,0.0313,0.2308),float3(0.1780,0.0343,0.1895),float3(0.2308,0.0375,0.1545),float3(0.2918,0.0416,0.1235),float3(0.3614,0.0459,0.0953),float3(0.4369,0.0505,0.0713),float3(0.5241,0.0545,0.0521),float3(0.5906,0.0704,0.0489),float3(0.6410,0.1000,0.0545),float3(0.6939,0.1343,0.0604),float3(0.7454,0.1763,0.0676),float3(0.8070,0.2233,0.0752),float3(0.8632,0.2790,0.0833),float3(0.9258,0.3420,0.0920),float3(0.9911,0.4099,0.1011),float3(1.0000,0.5618,0.1669),float3(1.0000,0.7570,0.2687),float3(1.0000,0.9780,0.3996),float3(1.0000,1.0000,0.5554),float3(1.0000,1.0000,0.7231)};
float3 lutb(float x){float q=saturate(x)*31.999; int k=(int)q; return lerp(LUB[k],LUB[k+1],q-(float)k);} // LUT_Champions2024v2: aura
static const float3 LUG[33]={float3(0.1095,0.0037,0.0000),float3(0.5858,0.0828,0.0000),float3(0.8963,0.1575,0.0009),float3(0.8921,0.1845,0.0037),float3(0.8879,0.2087,0.0065),float3(0.8879,0.2289,0.0097),float3(0.8879,0.2482,0.0133),float3(0.8838,0.2684,0.0172),float3(0.8796,0.2853,0.0208),float3(0.8796,0.3028,0.0257),float3(0.8796,0.3208,0.0296),float3(0.8796,0.3372,0.0337),float3(0.8796,0.3540,0.0389),float3(0.8714,0.3687,0.0430),float3(0.8714,0.3839,0.0474),float3(0.8714,0.3994,0.0521),float3(0.8714,0.4152,0.0570),float3(0.8714,0.4287,0.0621),float3(0.8714,0.4424,0.0676),float3(0.8714,0.4564,0.0723),float3(0.8714,0.4707,0.0772),float3(0.8632,0.4851,0.0823),float3(0.8632,0.4969,0.0876),float3(0.8632,0.5119,0.0920),float3(0.8632,0.5241,0.0976),float3(0.8673,0.5426,0.1095),float3(0.8796,0.5776,0.1456),float3(0.8921,0.6105,0.1862),float3(0.9047,0.6479,0.2327),float3(0.9173,0.6831,0.2853),float3(0.9301,0.7194,0.3396),float3(0.9430,0.7567,0.3994),float3(0.9560,0.7835,0.4564)};
float3 lutg(float x){float q=saturate(x)*31.999; int k=(int)q; return lerp(LUG[k],LUG[k+1],q-(float)k);} // LUT_Champions2024GoldTransition
float3 tosrgb(float3 c){return 1.055*pow(max(saturate(c),float3(.0001,.0001,.0001)),float3(.41667,.41667,.41667))-.055;}
// The game blends in linear light, this engine in sRGB: the pair of colour and cover that gives the same result over a dark (.01) and a bright (.25) scene. c is what the effect adds, keep what it leaves of the scene
float4 blend(float3 c,float keep,float dark){ // dark: 1 keeps the hue exact over the dark scene, 0 favours the bright one

 float3 k0=tosrgb(saturate(c+keep*float3(.01,.01,.01))); float3 k1=tosrgb(saturate(c+keep*float3(.25,.25,.25))); float3 sl=(k1-k0)/.43724; float kp=saturate((sl.x+sl.y+sl.z)*.33333); float3 lo=(k0-.09985)*1.11092; float cov=1.-kp; cov=lerp(cov,max(cov,max(lo.x,max(lo.y,lo.z))),dark); return float4(saturate((k0-(1.-cov)*.09985)/max(cov,.004)),cov);
}
// Layer 8 only adds light in this engine: what the effect adds over a scene of brightness b
float4 blend8(float3 c,float keep,float b){ float3 d=max(tosrgb(saturate(c+keep*float3(b,b,b)))-tosrgb(float3(b,b,b)),float3(0.,0.,0.)); float a=max(d.x,max(d.y,d.z)); return float4(d/max(a,.002),a); }
// When the two rings of an elimination reach a place, from the material of the liquid: the first grows from the emblem (LogoPulsePos), measured in the first set of coordinates, and paints the stock,
// PulseTime 0, .133 at .4, .282 at .7, .461 at 1.046 s; the second closes on pulsePos (.448,-.21) and paints the barrel, one minus the distance, -.05 to 1 in ten seconds. Distances are measured in the second set of coordinates.
float arrivex(float x){ float R=x<0.?.06-.009*x:.06+.0118*x; return (sqrt(.04+R)-.2)*2.; }
float herm(float a,float b,float ta,float tb,float T){ float u=saturate(T/2.5); float u2=u*u; float u3=u2*u; return a*(2.*u3-3.*u2+1.)+ta*2.5*(u3-2.*u2+u)+b*(3.*u2-2.*u3)+tb*2.5*(u3-u2); }
float pulseI(float T){ return T<0.||T>2.5?1.:herm(2.,1.,-.077,-.994,T); } // pulseIntensity: 2 to 1 in 2.5 s
float logoI(float T){ return T<0.||T>2.5?1.:herm(2.,1.,-.591,0.,T); } // logoIntensity: 2 to 1 in 2.5 s
// The liquid, in the order of the script FXC_Carbine_Champions2024_WhileEquipped_1P_Smoke_LV4. Half a second into the draw, and at every elimination, Idle1 plays: pulseTime 0, .4611 at 1.046, 1.2795 at 2.441 s (cubic keys).
// At its end Idle2 plays from 8 to 10 s and then, after .01 s, from the start for as long as the gun is held: pulseTime -.05 to 1 in ten seconds (linear). The 24th elimination stops both at 2.5 s.
float sinceIdle(){ float E=skinTimes.x<0.?1000.:skinTimes.x-.5; float A=skinAction.z; if(E<0.)return -1.; if(skinEvent.x>.5&&A>=0.&&A<E){ if(A>=2.5&&skinEvent.x>23.5&&skinEvent.x<24.5)return -1.; return A; } return E; }
float idle2(float T){ return T<2.5?-1.:(T<4.51?min(8.+T-2.5,10.):min(fmod(T-4.51,10.01),10.)); } // the clock of Idle2
float pulseT(float T){ if(T<0.||T>2.45)return 2.; float u=T<1.046?T/1.046:(T-1.046)/1.395; float u2=u*u; float u3=u2*u; return T<1.046?.1977*(u3-2.*u2+u)+.4611*(3.*u2-2.*u3)+.5115*(u3-u2):.4611*(2.*u3-3.*u2+1.)+.6822*(u3-2.*u2+u)+1.2795*(3.*u2-2.*u3)+1.3294*(u3-u2); }
float2 pulseNow(){ float T=sinceIdle(); if(T<0.)return float2(2.,1.); float q=idle2(T); return q<0.?float2(pulseT(min(T,2.441)),pulseI(T)):float2(-.05+.105*q,1.); }
// x white of the ring, y cream of the ring, z what pulseIntensity adds to the stock behind it, w seconds since the ring went by. The width of the ring is not in the files.
float turning(){return LEVEL<3.5?0.:step(23.5,skinEvent.x)*step(skinEvent.x,24.5)*step(0.,skinAction.z)*step(skinAction.z,2.5);}
// When the band of Kill_TransitionSweep_MAT reaches x: the band sits where |v-.75| = maskOffset, maskOffset is -.2, .469, .868, 1 over 2.85 s, and v along the original mesh is .735-.0129 x
float4 pulse(float3 p,float go){
 float2 P=pulseNow(); float T=P.x<0.?-1.:(sqrt(.04+P.x)-.2)*2.; float a=T-go; if(a<0.)return float4(0.,0.,0.,-1.);
 return turning()>.5?float4(0.,0.,0.,a):float4(1.-ss(.02,.14,a),1.-ss(.06,.34,a),p.x<8.?P.y-1.:0.,a);
}
// Gold State, from the script: goldTransition goes 0 to 1 between .1 and .3 s of the 24th and the gold shows behind the wave; at 2.5 s goldState takes the whole gun; one more elimination and it is gold at once
float gold(float past){float A=skinAction.z; float tn=turning(); return LEVEL<3.5?0.:step(23.5,skinEvent.x)*lerp(1.,saturate((A-.1)/.2)*ss(.02,.16,past),tn);}
// Light of the gun: Ares_HDRI_FirstPerson, the picture the game keeps for the weapon in your hands. Nine terms for the soft light, two blurs for the reflections.
static const float3 SHC[9]={float3(1.6002,1.3129,1.3778),float3(0.5552,0.4833,0.6201),float3(0.3932,0.1891,0.0387),float3(0.3632,0.2594,0.2127),float3(0.0630,0.0552,0.0524),float3(0.1295,0.0643,-0.0049),float3(0.1742,0.1458,0.1160),float3(0.1538,0.1723,0.2064),float3(0.0761,0.0471,0.0051)};
float3 irr(float3 n){ return max(SHC[0]*.282095+SHC[1]*.488603*n.y+SHC[2]*.488603*n.z+SHC[3]*.488603*n.x+SHC[4]*1.092548*n.x*n.y+SHC[5]*1.092548*n.y*n.z+SHC[6]*.315392*(3.*n.z*n.z-1.)+SHC[7]*1.092548*n.x*n.z+SHC[8]*.546274*(n.x*n.x-n.y*n.y),float3(.02,.02,.02)); }
float2 around(float3 r){ return float2(atan2(r.x,-r.z)*.1591549+.5,acos(clamp(r.y,-1.,1.))*.3183099); }
float3 metal(Pixel i,float4 base,float3 tex,float3 mr,float3 n,float cf){
 int L=(int)(skinState.x+.5); float3 v=normalize(-i.p); float3 W=float3(.3,.55,.15); if(dot(n,v)<0.)n=-n; float3 t0=srgb(colorMap.Sample(materialSampler,i.uv).rgb);
 float lum=dot(tex,W); float k=clamp(dot(base.rgb,W)/max(dot(t0,W),.06),.35,1.2); float3 r=reflect(-v,n); float ndv=saturate(dot(n,v)); float2 e=around(r);
 float3 al=pow(tex,float3(2.2,2.2,2.2)); float me=saturate(mr.b); float ro=clamp(mr.g,.12,1.);
 float s1=0.; if(L==2){float4 q=glowMap.SampleLevel(materialSampler,float2(.502+.496*frac(e.x),.502+.496*e.y),0); s1=q.a;} else {s1=colorMap.SampleLevel(materialSampler,e,0).a;}
 s1=s1*s1*6.; float3 soft=irr(r); float3 hue=soft/max(dot(soft,W),.02); if(L==3)s1=dot(soft,W);
 float3 env=lerp(hue*s1,soft,saturate((ro-.3)/.4)); float4 c0=float4(-1.,-.0275,-.572,.022)*ro+float4(1.,.0425,1.04,-.04); float a4=min(c0.x*c0.x,exp2(-9.28*ndv))*c0.x+c0.y; float2 ab=float2(-1.04*a4+c0.z,1.04*a4+c0.w);
 float3 f0=lerp(float3(.04,.04,.04),al,me); float ao=lerp(.35,1.,mr.r);
 float3 c=(al*(1.-me)*irr(n)+env*(f0*ab.x+ab.y))*ao*1.0500*(.55+.45*k); return tosrgb(c);
}
// emblem: signed distance in x (.5 is the edge), place in the lighting order in y
float goldGo(){return turning()*saturate((skinAction.z-.1)/.2);} // goldTransition
float goldIs(){return LEVEL<3.5?0.:step(23.5,skinEvent.x)*(1.-turning());} // goldState
float4 shell(Pixel i,float4 base){
 float3 n=sample_normal(i); float3 mr=ormMap.Sample(materialSampler,i.uv).rgb; float3 tex=srgb(colorMap.Sample(materialSampler,i.uv).rgb); float3 p=i.localPos;
 if(LEVEL<3.5)return float4(saturate(metal(i,base,tex,mr,n,0.)),1.);
 // champions_jellyVFXtest_M with the values of champions_jellyTest_MI, the sum of the game's own pixel shader
 float t=goldIs()>.5?3.:viewTime.x; float3 v=normalize(-i.p); float id=floor(i.uv.x); float2 uv0=float2(i.uv.x-id,i.uv.y); int ik=(int)(id+.5); float2 U=float2(dot(LQU[ik],float3(uv0.x,uv0.y,1.)),dot(LQV[ik],float3(uv0.x,uv0.y,1.))); // U: second set of coordinates
 float2 P=pulseNow(); float PT=P.x; float logoR=length(U-float2(.09,.75)); float2 qa=clamp(uv0,.004,.996)*.5;
 float4 g0=glowMap.Sample(materialSampler,qa+float2(0.,.5)); float3 g1=srgb(g0.rgb); float edge=g1.g; float ao=mr.r; // AEM: blue the edges, red the occlusion
 // the liquid runs along Liquid_FM: two phases of Liquid02 (Flowmap Time .1, Linear Gradient Contrast .7, LiquidScale 6 x 3, Liquid Speed .02 .01, Y Power Amount 3)
 float2 fm=(saturate(U.x*2.16-.7)*(float2(g1.b,g0.a)*2.-1.2)-.3)*2.*saturate(U.y+.2)*float2(-.15,.15); float yp=max(U.y,0.); yp=yp*yp*yp; float2 uL=float2(.9*U.x*6.,yp*3.)+t*float2(.02,.01);
 float h1=frac(.1*t); float fA=iridescenceMask.Sample(materialSampler,uL+frac(.1*t-.5)*fm+float2(.5,.5)).g; float fB=iridescenceMask.Sample(materialSampler,uL+h1*fm).g; float f=(lerp(fA,fB,h1<.5?2.*h1:2.-2.*h1)-.5)*2.;
 float rip=max(sin(6.2831853*saturate((logoR-PT+.1)*4.)),0.)*max((logoR-.35)*-2.857143,0.)*.066; // ripple round the emblem
 float2 uN=float2(.9*U.x*3.,yp*1.5)+rip+f*saturate(edge*.2+.15); // NoiseScale 3 x 1.5, DistortionStrength .15, Edge .2
 float nz=saturate(iridescenceMask.Sample(materialSampler,uN+t*float2(-.025,-.01)).r*iridescenceMask.Sample(materialSampler,t*float2(-.011,-.0275)-float2(uN.y,uN.x)*.9+.1).r);
 float st=nz*12.; float x=(ceil(st)+.5*(1.+cos(6.2831853*max((frac(st)+.2)*.833333,.5))))*.083333; // Posterize Steps 12, Smoothness 1.2
 // emblem: VCT_Mask at LogoPos, pushed towards LogoPulsePos in the first .15 s of a wave
 float q0=1.-saturate(PT*6.666667); float lp=max(sin(6.2831853*(1.-q0*q0)),0.)*step(.0001,q0); float2 lq=saturate((U+float2(-.062,-.7175)+lp*float2(.00575,.0075))*(17.-3.*lp))-.5; lq=clamp(float2(.999297*lq.x-.037491*lq.y,.037491*lq.x+.999297*lq.y)+.5,.004,.996);
 float4 lk=iridescenceMask.Sample(materialSampler,lq); float4 M=float4(lk.b,lk.a,colorMap.Sample(materialSampler,lq).a,ormMap.Sample(materialSampler,lq).a); float lm=saturate((M.z-.9)*2.857143);
 float logo=saturate(M.x*.33+saturate((M.y-.945)*40.)+lm*.25+ceil(saturate(M.w+min(floor(kills()/3.+.01),8.)*.125-1.))*lm*1.5); // Kill Counter: one more piece every three eliminations
 float th=sin(4.146903*t); th=(frac(th)+th)*.1+1.; logo=saturate((max((logoR-.1)*-2.,0.)+max((logoR-.033)*-4.291846,0.))*1.5*th+logo);
 x=x*(1.-saturate((M.z-.94)*16.666668))*saturate(1.33-U.y)*1.25+edge*.35+logo; // Edge Mask Intensity .35
 // the ring of an elimination: it leaves pulsePos and runs over the whole shell; the gold comes right behind it
 float jit=2.*(nz-.5)*(PT*.2+.05); float R=length(U+jit-float2(.052,.71)); float in_=saturate((PT+.005-R)*200.); float c0=PT-.2; float w=saturate((c0>0.?-c0*c0:0.)+R)*in_; w=lerp(w,(PT+.2)*in_,saturate(1.-PT*5.)); w=w*w;
 float ww=.8-.2*saturate(PT); float gg=saturate((R-PT+.075)/ww)+saturate((R-PT+.02)/(.5*ww)); float G=saturate(max(1.-5.*gg,0.)*goldGo()+goldIs()); w=saturate((gg*in_+w)*(1.-PT)*6.);
 float PI_=(1.-logoR)*w*P.y; x=saturate((x+PI_)*.825-.05);
 float3 col=lut(x)*pow(saturate(ao),2.5); col=lerp(col,float3(1.,1.,1.)*dot(col,float3(.3,.59,.11)),.2); // AO Power 2.5
 float4 gt=glowMap.Sample(materialSampler,qa); float4 gq=glowMap.Sample(materialSampler,qa+float2(.5,0.)); float3 gm=srgb(gq.rgb); float cr=gm.r; float gr=gt.a; // gold MRS: red the cracks, green the roughness
 float k=saturate(PI_*cr); col=lerp(col,lut((x+k)*2.2),G); // Emission_GoldState Intensity 2.2
 float2 gn=(float2(gm.g,gq.a)*2.-1.)*G; float3 T=normalize(i.t.xyz-i.n*dot(i.t.xyz,i.n)); float3 nb=normalize(i.n); float3 Bt=cross(nb,T)*i.t.w; float gz=sqrt(max(1.-dot(gn,gn),.04)); float3 N=normalize(T*gn.x-Bt*gn.y+nb*gz); if(dot(N,v)<0.)N=-N; float ndv=saturate(dot(N,v)); float3 rf=reflect(-v,N); float2 e=around(rf);
 float hd=srgb(glowMap.SampleLevel(materialSampler,float2(.502+.496*frac(e.x+-0.3000),e.y*.496+.002),0).rgb).b; hd=hd*hd*1.2; // Ares_HDRI_FirstPerson_Glass2, Fake Roughness 4.75
 float3 em=col*2.2+float3(.173567,0.,.536458)*pow(max(hd,.0001),2.5); float3 pk=em*PI_*G*(1.+G*k); pk=lerp(pk,pk*cr,G)*4.; em=em+pk; // Emissive Strength 2.2, Glass Tint, brightness 2.5
 float3 gd=srgb(gt.rgb); gd=pow(gd,float3(2.2,2.2,2.2)); float3 al=saturate(lerp(col*.15,gd,G)*(2.-G)+pk); em=lerp(em,em*cr,G); // Darken .15
 float ro=lerp(.111,gr+.075,G); float4 e0=float4(-1.,-.0275,-.572,.022)*ro+float4(1.,.0425,1.04,-.04); float a4=min(e0.x*e0.x,exp2(-9.28*ndv))*e0.x+e0.y; float2 ab=float2(-1.04*a4+e0.z,1.04*a4+e0.w); // Metallic 1, Specular 0
 float s1=glowMap.SampleLevel(materialSampler,float2(.502+.496*frac(e.x),.502+.496*e.y),0).a; s1=s1*s1*6.; float3 soft=irr(rf); float3 env=lerp(soft/max(dot(soft,float3(.3,.55,.15)),.02)*s1,soft,saturate((ro-.3)/.4)); // the light is the one of the skin
 return float4(tosrgb(em+env*(al*ab.x+saturate(al.g*50.)*ab.y)*1.0500),1.);
}
static const float3 LUW[17]={float3(0.2510,0.0039,0.0000),float3(0.2510,0.0118,0.0000),float3(0.2510,0.0196,0.0000),float3(0.2510,0.0275,0.0000),float3(0.2510,0.0353,0.0000),float3(0.2510,0.0431,0.0000),float3(0.2510,0.0510,0.0000),float3(0.2510,0.0588,0.0000),float3(0.2510,0.0667,0.0000),float3(0.2510,0.0745,0.0000),float3(0.2667,0.0956,0.0000),float3(0.2914,0.1267,0.0000),float3(0.3147,0.1539,0.0000),float3(0.3380,0.1850,0.0000),float3(0.3647,0.2123,0.0000),float3(0.3885,0.2434,0.0000),float3(0.4118,0.2706,0.0000)};
float3 luw(float x){float q=saturate(x)*15.999; int k=(int)q; return lerp(LUW[k],LUW[k+1],q-(float)k);} // 0_LUT_Variant_Champions2024, not sRGB
float ares(float g){return pow((lerp(.149,.9255,saturate(g))+.055)/1.055,2.4);} // TX_AresGradient_Procedural
// colour and alpha of the two FakeGlow lights. Idle (3.5, .8 and .4); Equip from .4 s and MinLaserShoot from 1.3 s: 1, 4.959 at .2, 3.5; MinLaserRetract: 3.5 x .4, gone between .3 and 1 of .7 s
float2 redlight(float back){
 float E=skinTimes.x; float R=skinTimes.y*1.17333; float l=-1.; float2 o=float2(3.5,back>.5?.4:.8);
 if(E>=0.&&E<1.){l=(E-.4)/.6; if(l<0.)return float2(0.,0.);}
 if(skinTimes.y>=0.&&R<2.5){ if(R<.7){float f=1.-saturate((R/.7-.3)/.7); return float2(3.5,.4)*f;} l=(R-1.3)/1.2; if(l<0.)return float2(0.,0.); }
 if(l>=0.)o=float2(l<.2?lerp(1.,4.959,l/.2):lerp(4.959,3.5,(l-.2)/.8),back>.5?(l<.2?3.*l:lerp(.6,.4,saturate((l-.2)/.3))):(l<.2?9.96*l:lerp(1.992,1.,saturate((l-.2)/.3))));
 return o;
}
float lin1(float x){return x<=.04045?x/12.92:pow((x+.055)/1.055,2.4);}
float3 lights(float2 uv,float part,float3 p,float ndv,float3 env){
 if(part>.5){ // Champions24_Spark_MI_V1: one facet every three eliminations (KillsPerLine 3, Max Kill Count 8), Progressive Emission 20, 17 to .25 and back in the reload, Overall .15, Fresnel (.9635,0,.0161) x .25, exponent 5
  float fc=floor(saturate(uv.x)*7.999)+.5; float on=LEVEL<3.5?0.:step(fc,floor(kills()/3.+.01)); float R=skinTimes.y*1.17333; float em=20.; float A=skinAction.z;
  if(skinTimes.y>=0.&&R>=.5&&R<1.5)em=R<.65?lerp(17.,.25,(R-.5)/.15):(R<1.35?.25:lerp(.25,17.,(R-1.35)/.15));
  float kf=0.; if(LEVEL>3.5&&A>=0.&&A<1.)kf=A<.25?A/.25:1.-(A-.25)/.75; // SparkGlow, KillColor (1,.5333,0), KillEmissiveBoost 20, Overall .15. Adding it to the facet is our conversion
  float3 e=luw(ares(4.*uv.y*(1.-uv.y)))*.15*lerp(1.,em,on)+float3(1.,.5333,0.)*20.*.15*kf*on+float3(.9635,0.,.0161)*.25*pow(1.-ndv,5.); return tosrgb(e);}
 // 1P_Champions2024_Tritium_MI: the LUT over the width, 4u(1-u) through TX_AresGradient, KillColor (2,1,0) for 1 s in each elimination, EmissiveMultiplier 3.5, FresnelColor (3,2.58,0) x .25, exponent 10, fraction .004
 float tk=0.; if(LEVEL>3.5&&skinAction.z>=0.&&skinAction.z<1.)tk=skinAction.z<.25?skinAction.z*4.:1.-(skinAction.z-.25)/.75; // KillEffect of the script, same SparkGlow curve
 return tosrgb(luw(ares(saturate(4.*uv.x*(1.-uv.x))))*(3.5+env)+float3(2.,1.,0.)*tk+float3(3.,2.58,0.)*.25*lerp(.004,1.,pow(1.-ndv,10.)));
}
float4 skinShade(Pixel i,float4 base){
 int L=(int)(skinState.x+.5); float2 uv=i.uv; float part=floor(uv.x*.5+.0005); float t=viewTime.x; float3 v=normalize(-i.p);
 if(L==2)return shell(i,base);
 if(L==6){ // only the far side of the shell shows, so it reads as a line
  float3 n=normalize(i.n); if(part>.5){float4 w=pulse(i.localPos,arrivex(i.localPos.x)); return float4(lerp(float3(.02,.02,.025),lerp(gold(w.w)>.5?float3(.30,.20,.09):lerp(float3(.30,.12,.66),float3(1.,.45,.40),w.z),float3(1.,1.,.92),w.x),step(.5,uv.y)),1.);} // lining that shows through the seams
  if(dot(n,v)>-.02)clip(-1.); float3 l=i.localPos; if(skinState.y<0.&&l.x>28.&&l.x<51.&&l.z>14.55&&l.z<15.5&&abs(l.y)<1.6)clip(-1.); // the groove on the barrel is thinner than a pixel from the hip
  return float4(saturate(float3(25.,18.0627,4.294)),1.);
 }
 if(L==1||L==4||(L==3&&part<.5)){
  float3 tex=srgb(colorMap.Sample(materialSampler,uv).rgb); float3 mr=ormMap.Sample(materialSampler,uv).rgb; float3 n=sample_normal(i); float cf=0.;
  if(L!=3){float l=dot(tex,float3(.3,.55,.15)); float dark=(1.-ss(.14,.26,l))*(1.-ss(.55,.75,mr.b)); cf=dark*srgb(glowMap.Sample(materialSampler,float2(i.localPos.x*.17,(i.localPos.z+i.localPos.y*.6)*.17)).rgb).r;}
  if(L!=3)cf=0.; float3 c=metal(i,base,tex,mr,n,cf); if(L!=3){c=c*lerp(1.,.40,(1.-ss(.14,.30,dot(tex,float3(.3,.55,.15)))));
   float cm=ormMap.Sample(materialSampler,uv).a; if(cm>.02){ // Champions2024_CarbonFiber_M: weave 1.7 x 4 (.85 x 2 on the silencer), -.05 deep, spec .8 to .9, normal .3, light strips of its HDRI at .125
    float3 n0=n; if(dot(n0,v)<0.)n0=-n0; float3 r0=reflect(-v,n0); float4 wv=glowMap.Sample(materialSampler,uv*(L==4?float2(.85,2.):float2(1.7,4.))-float2(r0.x,r0.y)*.05); float s1=(wv.a-.50)*2.; float3 r1=reflect(-v,normalize(n0+float3(s1*.72,.12*s1,s1*.5)*.3));
    float2 e=float2(atan2(r1.x,-r1.z)*.1591549+.5,acos(clamp(r1.y,-1.,1.))*.3183099); float4 h=glowMap.SampleLevel(materialSampler,e,0); float li=lerp(h.b*h.b,h.g*h.g,.35+.45*wv.r)*1.6; float f=pow(1.-saturate(dot(n0,v)),4.);
    c=c+cm*tosrgb(float3(.86,.92,1.)*(li*.125*lerp(.8,1.6,wv.r)+(.0015+.022*f)*(.25+1.5*wv.r)))*.5;}}
  return float4(saturate(c),1.);
 }
 if(L==5)return float4(saturate(lights(float2(uv.x-2.*part,uv.y),part,i.localPos,saturate(abs(dot(normalize(i.n),v))),irr(reflect(-v,normalize(i.n))))),1.);
 if(L==3){
  if(part>2.5){ if(LEVEL<3.5||dot(normalize(i.n),v)>-.02)clip(-1.); return float4(saturate(float3(25.,18.0627,4.294)),1.); }
  if(part<1.5)return float4(saturate(lights(float2(uv.x-2.,uv.y),0.,float3(0.,0.,0.),saturate(abs(dot(normalize(i.n),v))),irr(reflect(-v,normalize(i.n))))),1.);
  // 1P_Champions2024_RedDotGlass_MI: Snowglobe_HDRI at 1.75, tint (.2,.298,1), ValorantSpark_Mask on the plane (-.5,0,1). Its size and centre on the face that looks at you, and its brightness, are ours
  float3 n=normalize(i.n); if(dot(n,v)<0.)n=-n; float3 r=reflect(-v,n); float h=colorMap.SampleLevel(materialSampler,float2(atan2(r.x,-r.z)*.1591549+.5,acos(clamp(r.y,-1.,1.))*.3183099),0).a; h=h*h*.6; float3 l=i.localPos; float2 q=float2(-l.y*0.8500,-((l.x+3.70)*.8944+(l.z-1.57)*.4472)*0.8500)+.5; float sp=0.; if(q.x>.01&&q.x<.99&&q.y>.01&&q.y<.99&&l.x<-2.95)sp=ormMap.SampleLevel(materialSampler,q,0).a;
  float fr=pow(1.-saturate(dot(n,v)),4.); return float4(tosrgb(float3(.2,.298,1.)*(h*1.75+sp*.75+.012+.10*fr)),1.);
 }
 if(L==8){ if(LEVEL<1.5)clip(-1.); // laser and turbine, with the values of the Idle (Min, Mid, Max: 0, 12 and 24 eliminations), Equip and Reload particle systems
  float k=kills(); float E=skinTimes.x; float R=skinTimes.y*1.17333; float A=skinAction.z; int st=k<11.5?0:(k<23.5?1:2);
  float gw=1.; float ls=1.; float gi=1.;
  if(E>=0.&&E<1.0){gw=E<.4?0.:lerp(0.,1.4,saturate((E-.4)/.16))*lerp(1.,.72,saturate((E-.56)/.44));}
  if(R>=.26&&R<2.4){gw=R<.5?1.:(R<.65?1.-(R-.5)/.15:(R<1.3?0.:(R<1.479?3.*(R-1.3)/.179:lerp(3.,1.,saturate((R-1.479)/.3)))));}
  float3 c; float a=0.;
  if(part<.5){
   // Champions2024_Carbine_Idle_Laser_MAT, the sum of the game's own pixel shader. x across the beam, y along it, 1 at the turbine
   float x=saturate(uv.y); float y=1.-saturate(uv.x); float rm=-1.5; float ex=1.; float sg=1.; ls=st==0?.5:(st==1?.75:1.); gi=st==0?3.:(st==1?2.:1.5); float T=t*(st==2?.8:.5); // revealMask, laserExpand, laserStrength, LUTstrength, GlowIntensity, scrollSpeed
   if(E>=0.&&E<1.){if(E<.3)clip(-1.); rm=1.-2.*(E-.3)/.7; ls=.75; gi=1.; T=t*.5;} // Equip_MinLaser: .7 s
   if(skinTimes.y>=0.&&R<2.4){ ls=.75; gi=1.; T=t*.5; if(R<1.2){if(R>.66)clip(-1.); rm=-1.+2.*saturate((R/.66-.4)*3.333);} else rm=1.-2.*(R-1.2)/1.2; } // Reload_MinLaserRetract .66 s, MinLaserShoot 1.2 s
   float Q=sinceIdle(); float Q2=idle2(Q); if(Q>=0.&&Q<.5){ex=-1.+2.*saturate(Q/.4); sg=Q<.05?lerp(1.,3.,Q/.05):lerp(3.,1.,(Q-.05)/.45);} // laserExpand and laserStrength of Idle1
   if(Q2>=0.&&Q2<.66){ex=-1.+2.*saturate(Q2/.55); sg=Q2<.1?lerp(1.,1.5,saturate((Q2-.025)/.075)):lerp(1.5,1.,(Q2-.1)/.56);} // and of Idle2
   float n1=liq(float2(x*.33-.05*T,y+T)).b; float2 q2=float2(.2*x+.02*T,y+.33*T); float n=n1*liq(float2(.2,.2)*(n1-.5)-q2).b-.5;
   float w=x*(1.-x); float p0=saturate(3.*w*(1.-abs(2.*y+2.*n+2.*ex))); float m=(1.-x+.3*n)*(x+.3*n); float k0=saturate((m-.085)*8.695652);
   a=saturate(saturate((y+.2*n-rm)*20.)*(saturate((m+.033+.75*p0-.08)*25.)+w)); c=luta((saturate(y*(k0+2.*w)+.4*k0+.1)+p0)*ls)*gi*sg; return blend8(c*a,1.-a,.01);
  }
  if(part<2.5){ // MFlash_FakeGlow_MAT, the sum of the game's own pixel shader: r from the centre (.5 the edge), colour x and alpha of the particle, additive
   float2 pc=redlight(part-1.); float r=length(float2(uv.x-2.*part-.5,uv.y-.5)); float x=max((.5-r)*.285714,0.); float y=max((.33-r)*.187617,0.); return blend8(luta(x*pc.x)*saturate((x+y)*pc.y*3.),1.,.05);
  }
  if(part<3.5){ // Equip_LensFlare_MAT and Idle_Godray_MAT, the sums of the game's own pixel shaders, additive
   bool eq=E>=.45&&E<1.05; float T=eq?E-.45:R-1.35; if(T<0.||T>.6)clip(-1.); float2 q=float2(uv.x-6.5,uv.y-.5)*30.; c=float3(0.,0.,0.);
   [unroll] for(int m=0;m<2;m++){ float l=T/(m==0?.6:.45); if(l<1.){ // 10 x 5 for .6 s, turned -.1 (Equip) or .05 (Reload), and 5 x 3 for .45 s
     float sx=l<.102?lerp(.5,2.99,l/.102):(l<.378?lerp(2.99,1.964,(l-.102)/.276):lerp(1.964,1.5,(l-.378)/.622)); float sy=l<.102?l/.102*.995:(l<.378?lerp(.995,.464,(l-.102)/.276):lerp(.464,0.,(l-.378)/.622)); float cr=l<.1?l/.1*1.981:lerp(1.981,1.,saturate((l-.1)/.23));
     float th=m==0?(eq?-.6283185:.3141593):0.; float cs=cos(th); float sn=sin(th); float2 l1=float2((q.x*cs+q.y*sn)/((m==0?10.:5.)*sx)+.5,(q.x*sn-q.y*cs)/max((m==0?5.:3.)*sy,.01)+.5);
     if(abs(l1.x-.5)<.498&&abs(l1.y-.5)<.498){float z=lin1(glowMap.SampleLevel(materialSampler,l1,0).r)*cr+lin1(ormMap.SampleLevel(materialSampler,l1,0).r)*(1.-l); c=c+luta(z)*saturate(z);}}}
   float T2=(T-.05)/.5; if(T2>0.&&T2<1.){ // twelve rays of 3 x 12 to 2 x 4, from the centre out, 0 to .7 of a turn, .5 s, alpha .5 to .25
    float gx=T2<.258?lerp(.8,1.,T2/.258):(T2<.516?lerp(1.,.984,(T2-.258)/.258):lerp(.984,.5,(T2-.516)/.484)); float gy=T2<.258?1.:(T2<.516?lerp(.987,.581,(T2-.258)/.258):lerp(.581,0.,(T2-.516)/.484));
    [unroll] for(int j=0;j<12;j++){ float h1=frac(sin(float(j)*12.9898+3.)*43758.5453); float h2=frac(sin(float(j)*7.233+1.)*24634.63); float h3=frac(sin(float(j)*39.425+2.)*13758.17);
     float th=6.2831853*(.7*h2+(h3-.5)*.05*T2*.5); float cs=cos(th); float sn=sin(th); float2 l1=float2((q.x*cs+q.y*sn)/(lerp(3.,2.,h1)*gx)+.5,(q.x*sn-q.y*cs)/max(lerp(12.,4.,h3)*gy,.01));
     if(abs(l1.x-.5)<.498&&abs(l1.y-.5)<.498){float z=lin1(glowMap.SampleLevel(materialSampler,l1,0).g)*lerp(.5,.25,T2); c=c+luta(z)*saturate(z);}}}
   return blend8(c,1.,.05);
  }
  if(part<4.5){ // MFlash_Specs_MAT, the sum of the game's own pixel shader: the drawing is the cover, x colour (1.5 to 0) in the LUT, twice as bright
   float f=floor(uv.y)/64.; float d=ormMap.SampleLevel(materialSampler,float2((uv.x-8.)/.499,frac(uv.y)/.98),0).b; return blend8(luta(d*lerp(1.5,0.,saturate((f-.1)*1.111)))*2.*d,1.-d,.05);
  }
  if(part>5.5&&part<6.5){ // MFlash_BarrelSmoke_MAT, the sum of the game's own pixel shader: .25 s, alpha 1 to 0 in the last quarter, Erosion .3 to .2, LUT Intensity .8 to .4
   float u=skinTimes.z/.25; if(u<0.||u>1.)clip(-1.); float2 q=float2(uv.x-12.,uv.y); float n=liq(float2(4.*q.x+.1*t,.25*q.y-t)).b*liq(float2(2.64*q.x-.1*t,.3*q.y-t)).b; float z=q.y-.8*(n-.5); float er=lerp(.3,.2,saturate((u-.2)*1.25));
   c=luta(saturate((1.-q.y)*.66+n+saturate((z-.5)*-.4)+saturate((q.y-.25)*-.8))*lerp(.8,.4,saturate((u-.1)*1.11))); a=saturate(saturate((er+.8-z)*1.25)*saturate(1.-(u-.75)*4.)); return blend8(c*a,1.-a,.25);
  }
  if(part>8.5){ // Kill_LogoGlow_MAT, the sum of the game's own pixel shader: 1.5 s, alpha 0 to .988 at a fifth and back, additive
   float l=A/1.5; if(l<0.||l>1.)clip(-1.); float al=l<.2?l/.2*.988:.988*saturate(1.-(l-.2)/.8); float g=uv.y*al; float n=ormMap.Sample(materialSampler,float2(uv.x-18.,.1*uv.y+.1*t)).g; return blend8(lutg(g*(g+n))*6.*saturate(g*g*g*n),1.,.05);
  }
  if(part>7.5){ // Kill_TransitionGlow_MAT, the sum of the game's own pixel shader: 2.5 s, maskOffset .8, .182, -.24, -.5, glowStrength 1.5 to 20, additive
   float l=A/2.5; if(l<0.||l>1.)clip(-1.); float2 q=float2(uv.x-16.,uv.y); float k=l*3.; float mo=k<1.?lerp(.8,.182,k):(k<2.?lerp(.182,-.24,k-1.):lerp(-.24,-.5,k-2.)); float n=.1*(ormMap.Sample(materialSampler,q*.66).a-.5);
   float z=abs(q.y+n-.2)+mo; z=z*saturate((z-.8)*-5.); float g=(1.-q.x-n)*(q.x+n)*z; g=g<=0.?0.:g*g; return blend8(lutg(4.*g)*lerp(1.5,20.,saturate((l-.2)*1.25))*min(saturate(50.*q.y)*saturate((q.y-1.)*-5.)*g,1.),1.,.05);
  }
  if(part>6.5){ // Idle_TurbineGlow_MAT, the sum of the game's own pixel shader: the shell round the blades in the draw and in the reload. uv.y keeps the paint of the mesh: blue up to .5, green from there on
   float T=E>=.4&&E<1.1?(E-.4)/.7:(R>=1.3&&R<2.5?(R-1.3)/1.2:-1.); float2 pc=T<0.?float2(.6,.8)*(1.-saturate((R/.7-.5)*2.)):(T<.26?float2(.996,1.987)*T/.26:lerp(float2(.996,1.987),float2(.6,.8),(T-.26)/.74));
   float u0=uv.x-14.; float g=max(u0*(1.-u0),0.); float x=(saturate((g-.2)*3.333333)+8.*g*g+.1)*(.9+.3*abs(sin(3.141593*t)*cos(2.513274*t)));
   return blend8(luta(saturate(x*saturate(uv.y*2.-1.)*pc.x))*saturate(x*saturate(uv.y*2.)*pc.y),1.,.05);
  }
  // Idle_TurbineFakeLight_MAT, the sum of the game's own pixel shader: Opacity 3, 3, 4, LUTintensity .7, 1, 1.25, GlowStrength 8, 4, 3. The Equip and Reload systems do not have it. Its fade near other surfaces needs the depth of the scene, which a skin does not get
  if((E>=0.&&E<1.)||(skinTimes.y>=0.&&R<2.4))clip(-1.);
  float m1=saturate(abs(dot(normalize(i.n),v)))*saturate((uv.y-1.)*-10.)*uv.y; float m2=m1*m1*(st==2?4.:3.); a=saturate(m2); return blend8(lut(m2*(st==0?.7:(st==1?1.:1.25)))*(st==0?8.:(st==1?4.:3.))*a,1.-a,.05);
 }
 if(L==7){
  float3 n=normalize(i.n); if(dot(n,v)<0.)n=-n; float ndv=saturate(dot(n,v)); float fr=pow(1.-ndv,2.6); float3 r=reflect(-v,n);
  if(part>.5){float2 q=float2(uv.x-2.,uv.y); float3 c=lerp(float3(.10,.13,.42),float3(.20,.24,.75),saturate(.5+.5*n.y))+float3(.7,.75,1.)*exp(-18.*pow(r.y-.46+.2*r.x,2.))*.35; return float4(saturate(c),.55);}
// Carbine_Champions2024_Glass_MI: Snowglobe_HDRI, tint (.2,.299,1), intensity 1.75
  float2 e=float2(atan2(r.x,-r.z)*.1591549+.5,acos(clamp(r.y,-1.,1.))*.3183099); float h=ormMap.SampleLevel(materialSampler,e,0).r; h=h*h*.6; float2 su=uv*1.65+float2(-5.385,13.28); float2 sd=float2(r.x,-r.y)*.067; float4 sp=ormMap.Sample(materialSampler,su+sd); float2 sn=(float2(sp.b,sp.a)*2.-1.)*.5; float3 c=float3(.2,.299,1.)*(h*1.75+sp.g*.15*(.35+.65*fr+.5*h)+saturate(dot(sn,float2(-.45,.6)))*.15)+float3(.05,.075,.25)*fr*.5; // ValorantSpark_Mask at .15 and ValorantSpark_NM at .5, scale 1.65, Inner Projection Distance -.067
  float a=saturate(max(c.z,max(c.x,c.y))); return float4(tosrgb(c/max(a,.02)),saturate(tosrgb(float3(a,a,a)).x*.8+.04));
 }
 // aura: flames that climb from the edges, coral at the root and violet at the tips
 if(LEVEL<3.5)return float4(0.,0.,0.,0.);
 if(part>1.5){ float A=skinAction.z;
  if(part<2.5){ // Kill_TransitionSweep_MAT, the sum of the game's own pixel shader: 2.85 s, maskOffset -.2, .469, .868, 1, alpha 1 to 0
   float l=A/2.85; if(l<0.||l>1.)clip(-1.); float k=l*2.03; float m=k<1.?lerp(-.2,.469,k):(k<2.?lerp(.469,.868,k-1.):lerp(.868,1.,k-2.)); float n=ormMap.Sample(materialSampler,float2(2.*(uv.x-4.),3.*uv.y*uv.y)).r-.5;
   float d=min(abs(uv.y-.75),1.); float a0=saturate((d-.024*n-m-.175)*-40.); float a1=saturate((d-m-.175)*-40.); float z=saturate((d+.2*n-m+.16)*4.)*a0; float x=a1*saturate((d-m+.15)*.740741)+.01*a0+z*z; float al=saturate(x*(1.-l)); return blend(lutg(x)*5.*al,1.-al,0.); }
  // Kill_TransitionEdge_MAT, the sum of the game's own pixel shader: 2.9 s, maskOffset 1 to -3.33 in seven steps, maskStart 1
  float l=A/2.9; if(l<0.||l>1.)clip(-1.); float k=l*7.; float mo=k<1.?lerp(1.,-.028,k):(k<2.?lerp(-.028,-.922,k-1.):(k<3.?lerp(-.922,-1.682,k-2.):(k<4.?lerp(-1.682,-2.304,k-3.):(k<5.?lerp(-2.304,-2.788,k-4.):(k<6.?lerp(-2.788,-3.13,k-5.):lerp(-3.13,-3.33,k-6.))))));
  float2 q=float2(uv.x-6.,uv.y); float v1=1.-q.y; float s0=ormMap.Sample(materialSampler,float2(.2*q.x+.1*t,5.*v1*v1-.033*t)).g; float n=s0-.5; float z=abs(1.-4.*q.y)+mo; float w=saturate(2.*((1.-z+.4*n)/max(1.-q.x,.001)-.5)); float y=q.x+.2*n;
  float x=min(saturate(s0*y)+saturate((y-.2)*.208333)+saturate((y-.8)*5.),1.)+.3*y; float al=saturate(saturate(z+.4*n)*w*saturate(q.x+.4*n)*x); return blend(lutg(x)*12.*al,1.-al,1.); }
// Champions2024_Aura_Glow_MAT, the sum of the game's own pixel shader: CausticsGS twice, eight soft steps, LUT_Champions2024v2, Glow Intensity 4
 float u0=(uv.x-2.*part)*(part<.5?2.:3.); float v0=uv.y; // UV Tiling 2 x 1 at the hip, 3 x 1 in the inspect
 float ca=glowMap.Sample(materialSampler,float2(u0+.015*t,v0*.15+.075*t)).a; float cb=glowMap.Sample(materialSampler,float2(1.33*u0-.015*t,v0*.2+.15*t)).a; float sq=sqrt(ca*cb);
 float st=sq*8.; float sc=ceil(st)+.5*(1.+cos(6.2831853*max(frac(st),.5))); // SmoothCeil
 float sh=saturate(.8*(sq-.5)+v0-.05)*saturate(i.t.w); float up=saturate((.1*(sq-.5)+v0-.75)*3.333333); // the green of the mesh fades the ends
 float3 hc=lutb((sc*.125+up)*sh+.2*v0+.15)*4.; float al=sh<=0.?0.:min(pow(sh,1.25),1.);
 al=al*(1.-ss(.15,.75,skinTimes.w)); // gone when aiming
 return blend(hc*al,1.-al,.5);
}
