// Minima Karambit. Layer 1 steel, 2 lit outline, 3 strikes. Formulas and numbers are the ones in the game's own materials and particle files.
float3 tosrgb(float3 c){return 1.055*pow(max(saturate(c),float3(.0001,.0001,.0001)),float3(.41667,.41667,.41667))-.055;}
// The game blends in linear light, this engine in sRGB: the pair of colour and cover that gives the same result over a dark (.01) and a bright (.25) scene. c is what the effect adds, keep what it leaves of the scene
float4 blend(float3 c,float keep,float dark){ // dark: 1 keeps the hue exact over the dark scene, 0 favours the bright one

 float3 k0=tosrgb(saturate(c+keep*float3(.01,.01,.01))); float3 k1=tosrgb(saturate(c+keep*float3(.25,.25,.25))); float3 sl=(k1-k0)/.43724; float kp=saturate((sl.x+sl.y+sl.z)*.33333); float3 lo=(k0-.09985)*1.11092; float cov=1.-kp; cov=lerp(cov,max(cov,max(lo.x,max(lo.y,lo.z))),dark); return float4(saturate((k0-(1.-cov)*.09985)/max(cov,.004)),cov);
}
static const float3 SHC[9]={float3(1.6002,1.3129,1.3778),float3(0.5552,0.4833,0.6201),float3(0.3932,0.1891,0.0387),float3(0.3632,0.2594,0.2127),float3(0.0630,0.0552,0.0524),float3(0.1295,0.0643,-0.0049),float3(0.1742,0.1458,0.1160),float3(0.1538,0.1723,0.2064),float3(0.0761,0.0471,0.0051)};
float3 irr(float3 n){ return max(SHC[0]*.282095+SHC[1]*.488603*n.y+SHC[2]*.488603*n.z+SHC[3]*.488603*n.x+SHC[4]*1.092548*n.x*n.y+SHC[5]*1.092548*n.y*n.z+SHC[6]*.315392*(3.*n.z*n.z-1.)+SHC[7]*1.092548*n.x*n.z+SHC[8]*.546274*(n.x*n.x-n.y*n.y),float3(.02,.02,.02)); }
float2 around(float3 r){ return float2(atan2(r.x,-r.z)*.1591549+.5,acos(clamp(r.y,-1.,1.))*.3183099); }
float3 metal(Pixel i,float4 base,float3 al,float4 mr,float3 n){
 float3 v=normalize(-i.p); float3 W=float3(.3,.55,.15); if(dot(n,v)<0.)n=-n; float3 t0=srgb(colorMap.Sample(materialSampler,i.uv).rgb);
 float k=clamp(dot(base.rgb,W)/max(dot(t0,W),.06),.35,1.2); float3 r=reflect(-v,n); float ndv=saturate(dot(n,v)); float2 e=around(r);
 float me=saturate(mr.b); float ro=clamp(mr.g,.12,1.);
 float s1=0.; s1=colorMap.SampleLevel(materialSampler,e,0).a;
 s1=s1*s1*6.; float3 soft=irr(r); float3 hue=soft/max(dot(soft,W),.02);
 float3 env=lerp(hue*s1,soft,saturate((ro-.3)/.4)); float4 c0=float4(-1.,-.0275,-.572,.022)*ro+float4(1.,.0425,1.04,-.04); float a4=min(c0.x*c0.x,exp2(-9.28*ndv))*c0.x+c0.y; float2 ab=float2(-1.04*a4+c0.z,1.04*a4+c0.w);
 float3 f0=al*me+float3(.16,.16,.16)*mr.a*(1.-me); float ao=lerp(.35,1.,mr.r);
 float3 c=(al*(1.-me)*irr(n)+env*(f0*ab.x+ab.y))*ao*1.05*(.55+.45*k); return tosrgb(c);
}
float li(float x){return x<=.04045?x*.0773994:pow((max(x,.0001)+.055)*.947867,2.4);}
float3 steel(Pixel i,float4 base){ // the faint pattern slides inside the steel: it bends the normal and drops metalness and roughness
 float3 N=normalize(i.n),X=normalize(i.t.xyz),Y=cross(N,X)*i.t.w,v=normalize(-i.p); float t=viewTime.x; float2 u=i.uv;
 float3 A=glowMap.Sample(materialSampler,u+float2(-.1,0.)-t*float2(.05,.05)).rgb;
 float3 P=glowMap.Sample(materialSampler,float2(dot(X,v),dot(Y,v))*-.0375+u*.7+float2(1.077394,1.78)).rgb;
 float3 C=glowMap.Sample(materialSampler,u+t*float2(.06,.06)).rgb;
 float4 mr=ormMap.Sample(materialSampler,u); float k=saturate((C.b*P.r+A.b*P.g)*glowMap.Sample(materialSampler,u).a)*.25;
 float3 n=normalize(lerp(sample_normal(i),X*.416208+Y*.365883+N*.848958,k)); float3 al=colorMap.Sample(materialSampler,u).rgb;
 return metal(i,base,al,float4(mr.r,mr.g*(1.-k),mr.b*(1.-k),mr.a),n);
}
float3 outline(Pixel i){ // two yellows across the strip, a soft view term and a slow pulse
 float3 N=normalize(i.n); float a=1.-max((-N.z+N.x+N.y)*-.57735,0.); float f=1.-saturate((pow(max(a,1e-5),2.)*.96+.04)*.5+.25);
 float g=2.*i.uv.x*(1.-i.uv.x); g=min(4.*g*g,1.); float3 c=f*(g*float3(.895833,.879903,.288954)+float3(.104167,.103841,.028754))*3.5;
 return c*(1.+2.*(sin(viewTime.x*1.884954)*.5+.5));
}
static const float3 CV[85]={float3(1,0.5,2),float3(1,0.5,1.931),float3(1,0.5,1.862),float3(1,0.5,1.794),float3(1,0.5,1.725),float3(1,0.5,1.656),float3(1,0.5,1.551),float3(1,0.5,1.428),float3(1,0.5,1.306),float3(1,0.5,1.183),float3(1,0.5,1.06),float3(1,0.5,0.917),float3(1,0.4988,0.7336),float3(1,0.4649,0.5502),float3(1,0.3125,0.3668),float3(1,0.1563,0.1834),float3(1,2.517e-05,0),float3(2,1,2),float3(2,0.9609,1.931),float3(2,0.9219,1.862),float3(2,0.8828,1.794),float3(2,0.8438,1.725),float3(2,0.8047,1.656),float3(2,0.7656,1.551),float3(2,0.7266,1.428),float3(2,0.6875,1.306),float3(2,0.6484,1.183),float3(2,0.6094,1.06),float3(2,0.5703,0.917),float3(2,0.5304,0.7336),float3(2,0.4659,0.5502),float3(2,0.3125,0.3668),float3(2,0.1563,0.1834),float3(2,2.517e-05,0),float3(3,1,-0.75),float3(3,1,-0.517),float3(3,1,-0.2922),float3(3,1,-0.1066),float3(3,1,0.06292),float3(3,1,0.2015),float3(3,1,0.3166),float3(3,1,0.4097),float3(3,1,0.4767),float3(3,1,0.5318),float3(3,1,0.5622),float3(3,1,0.5879),float3(3,1,0.5946),float3(3,1,0.6),float3(3,1,0.6),float3(3,1,0.6),float3(3,1,0.6),float3(1,0.4,2),float3(1,0.4078,1.931),float3(1,0.4156,1.862),float3(1,0.4234,1.794),float3(1,0.4312,1.725),float3(1,0.4391,1.656),float3(1,0.4469,1.551),float3(1,0.4547,1.428),float3(1,0.4625,1.306),float3(1,0.4703,1.183),float3(1,0.4781,1.06),float3(1,0.4859,0.917),float3(1,0.4925,0.7336),float3(1,0.4647,0.5502),float3(1,0.3125,0.3668),float3(1,0.1563,0.1834),float3(1,2.517e-05,0),float3(2.5,1,2),float3(2.5,0.9609,1.931),float3(2.5,0.9219,1.862),float3(2.5,0.8828,1.794),float3(2.5,0.8438,1.725),float3(2.5,0.8047,1.656),float3(2.5,0.7656,1.551),float3(2.5,0.7266,1.428),float3(2.5,0.6875,1.306),float3(2.5,0.6484,1.183),float3(2.5,0.6094,1.06),float3(2.5,0.5703,0.917),float3(2.5,0.5304,0.7336),float3(2.5,0.4659,0.5502),float3(2.5,0.3125,0.3668),float3(2.5,0.1563,0.1834),float3(2.5,2.517e-05,0)}; // light, cover, slide: 17 points for each of the five emitters
float3 curve(int e,float a){float x=saturate(a)*16.; int k=min((int)x,15); return lerp(CV[e*17+k],CV[e*17+k+1],x-(float)k);}
float2 edge(float2 u){return clamp(u,.002,.998);}
float4 swipe(float2 u,int e,float a,float wide){ // trail and bright edge
 float3 c=curve(e,a); float h=(e==1||e==4)?1.:0.; float4 t=colorMap.SampleLevel(clampedSampler,edge(float2(saturate(u.x*wide+c.z-1.),u.y)),0.); float4 m=colorMap.SampleLevel(clampedSampler,edge(u),0.);
 float s=max(lerp(t.r,t.g,h),0.)*lerp(1.,min(pow(max(li(m.b),1e-6),.2),1.),h); return float4(s*.844791*c.x*float3(1.,1.,1.),saturate(s*c.y));
}
float4 strike(Pixel i){
 float F=skinTimes.z; if(F<0.)return float4(0.,0.,0.,0.); float k=floor((i.uv.x+.5)*.5); float2 u=float2(i.uv.x-k*2.,i.uv.y);
 if(k>.5&&k<1.5){
  float a=(F-.17)/.13; if(a<0.||a>1.)return float4(0.,0.,0.,0.); float3 c=curve(2,a);
  float l=li(colorMap.SampleLevel(clampedSampler,float2(clamp(1.-u.x+c.z,.01,.99),clamp(1.-u.y,.01,.99)),0.).a); float m=ormMap.SampleLevel(clampedSampler,edge(float2(u.y,1.-u.x+c.z)),0.).r;
  float4 q=ormMap.SampleLevel(clampedSampler,float2(clamp(m,.055,.955),.5),0.); float3 r=float3(pow(max(li(q.g),1e-6),1.5)*.752942,pow(max(li(q.b),1e-6),1.5)*.938686,pow(max(li(q.a),1e-6),1.5))*c.x; float o=saturate(l*m*i.t.w*c.y); return blend(r*o,1.-o,0.);
 }
 int e=k<.5?0:3; float a=k<.5?(F-.15)/.15:(F-.17)/.1; if(a<0.||a>1.)return float4(0.,0.,0.,0.); float w=k<.5?1.:1.5; float4 p=swipe(u,e,a,w),h=swipe(u,e+1,a,w);
 return blend(p.rgb*p.a*(1.-h.a)+h.rgb*h.a,(1.-p.a)*(1.-h.a),0.);
}
float4 skinShade(Pixel i,float4 base){
 if(skinState.x>2.5)return strike(i); if(skinState.x>1.5)return float4(tosrgb(outline(i)),1.); return float4(steel(i,base),1.);
}
