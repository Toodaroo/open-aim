// Gaia Karambit. Layers: 1 knife branch, 2 woven handle, 3 ring and roots, 4 crystal blade, 5 light around the blade.
float ss(float a,float b,float x){return smoothstep(a,b,x);}
float glow(){float F=skinTimes.z,E=skinTimes.x,g=0.; if(F>=0.)g=ss(.05,.2,F)*(1.-ss(.5,1.1,F)); if(E>=0.)g=max(g,1.-ss(.35,.95,E)); return g;}
// the blade breathes: slow and steady, stronger on a draw or a hit
float breath(){float t=viewTime.x; return .80+.13*sin(t*1.55)+.07*sin(t*2.7+1.3)+.55*glow();}
float4 woodShade(Pixel i,float4 base,float own){
 float3 n=sample_normal(i),v=normalize(-i.p); if(dot(n,v)<0.)n=-n;
 float3 W=float3(.3,.55,.15),tex=srgb(colorMap.Sample(materialSampler,i.uv).rgb); float4 mr=ormMap.Sample(materialSampler,i.uv),ae=glowMap.Sample(materialSampler,i.uv);
 float k=clamp(dot(base.rgb,W)/max(dot(tex,W),.05),.45,1.2),fr=pow(1.-saturate(dot(n,v)),3.5),gl=1.-mr.g,ao=lerp(.45,1.,mr.r),t=viewTime.x,g=glow(); float3 r=reflect(-v,n);
 float form=saturate(.50+.42*n.y+.18*n.x),key=pow(saturate(dot(r,normalize(float3(.4,.75,.5)))),10.),top=ss(.1,.9,r.y);
 float leaf=(own<.5?(skinState.x<1.5?step(.47,i.uv.x)*step(i.uv.x,.66)*step(i.uv.y,.115):step(.78,i.uv.x)*step(i.uv.y,.15)):0.);
 float3 c=tex*lerp(.42,1.18,form)*(.55+.45*k)*ao; c+=(tex*.8+float3(.10,.10,.11))*(key*.55+top*.16)*(.35+gl)*ao+float3(.12,.32,.16)*fr*.40*ao;
 c=lerp(c,tex*(.72+.45*form)+float3(.12,.05,.10)*fr,leaf);
 float near=ss(4.2,12.2,i.localPos.z)*ss(-3.,2.,i.localPos.x+.35*i.localPos.z); c+=float3(.16,1.,.52)*near*breath()*(.10+.55*dot(tex,W))*(.55+.45*form)*(.6+.4*ao)*.62; // crystal light on the branches
 float vein=ss(.22,.62,ae.g)*(1.-leaf); float pulse=.86+.14*sin(t*2.1-i.localPos.z*.55)+.35*g; float3 blue=lerp(float3(.06,.62,.36),float3(.34,.95,.64),ss(.30,.80,ae.g)); blue=lerp(blue,float3(.80,1.,.90),saturate(ss(.8,1.,ae.g)*.45+g*.35));
 c=lerp(c,blue*pulse,vein*.96); return float4(saturate(c),1.);
}
float4 crystalShade(Pixel i,float4 base){
 float3 n=normalize(i.n),v=normalize(-i.p); if(dot(n,v)<0.)n=-n;
 float3 T=normalize(i.t.xyz-n*dot(n,i.t.xyz)),Bt=cross(n,T); float2 par=float2(dot(v,T),dot(v,Bt)*-i.t.w)/max(dot(v,n),.45); float t=viewTime.x,g=glow();
 float3 nd=normalize(n+(sample_normal(i)-n)*.35); float3 tex=srgb(colorMap.Sample(materialSampler,i.uv).rgb); float4 fx=ormMap.Sample(materialSampler,i.uv),z=glowMap.Sample(materialSampler,i.uv);
 float ndv=saturate(dot(n,v)),fr=pow(1.-ndv,2.6); float3 r=reflect(-v,nd);
 float2 u1=i.uv-par*.012,u2=i.uv*1.31+.17-par*.030; float4 a=ormMap.Sample(materialSampler,u1),b=ormMap.Sample(materialSampler,u2); // two star fields at two depths
 float tw1=.55+.45*sin(t*(1.2+2.6*a.g)+a.g*40.),tw2=.55+.45*sin(t*(.9+2.2*b.g)+b.g*57.); float ne=ormMap.SampleLevel(materialSampler,i.uv*.8-par*.045+float2(t*.006,-t*.004),2.).b;
 float deep=z.g; float3 c=lerp(tex,lerp(float3(.01,.22,.14),float3(.07,.56,.32),ss(.35,.8,ne)),deep*.60);
 float facet=saturate(.5+.55*n.y+.30*n.x); c*=lerp(.72,1.18,facet); c+=float3(.18,.48,.30)*fr*.36;
 float key=pow(saturate(dot(r,normalize(float3(.35,.75,.55)))),14.),band=exp(-20.*pow(r.y-.25+.25*r.x,2.)); c+=float3(.76,1.,.86)*(key*.34+band*.09);
 float W=dot(base.rgb,float3(.3,.55,.15)),k=clamp(W/max(dot(tex,float3(.3,.55,.15)),.05),.5,1.15); c*=.72+.28*k;
 float br=breath(),core=ss(.05,.85,z.r); c+=lerp(c*1.15,float3(.16,1.,.52),.45)*(.10+.30*core*(.6+.5*ne))*br; // lit from inside
 c+=float3(.62,.96,.78)*fx.a*(.045+.12*g); c+=float3(.86,1.,.92)*(a.r*tw1*.95+b.r*tw2*.55*(.4+.6*deep))*ss(.02,.25,z.r); c+=float3(.08,.42,.24)*g*.26; return float4(saturate(c),1.);
}
float4 haloShade(Pixel i){ // light in the air around the blade: only the far side is drawn, so the blade cuts it out
 float3 n=normalize(i.n),v=normalize(-i.p),f=normalize(i.t.xyz); float d=dot(n,v); if(d>=0.)return float4(0.,0.,0.,0.);
 float s=sqrt(saturate(1.-d*d)); float3 u=n-v*d; u=u/max(length(u),.001); float ut=dot(u,f),k=saturate(i.uv.x)*sqrt(saturate(1.-ut*ut)); // how wide the flat blade looks from here
 float x=saturate((s-k)/max(1.-k,.05)),y=1.-x,t=viewTime.x,w=.92+.08*sin(i.localPos.z*.5-t*1.3+i.localPos.x*.3);
 float a=pow(y,3.)*.045+pow(y,9.)*.19; return float4(float3(.16,1.,.52),saturate(a*min(breath(),1.)*w*.9));
}
float4 skinShade(Pixel i,float4 base){int L=(int)(skinState.x+.5); if(L==5)return haloShade(i); if(L==4)return crystalShade(i,base); return woodShade(i,base,L==3?1.:0.);}
