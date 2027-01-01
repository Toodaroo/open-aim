 // Every sheet, smoke and sprite of the knife lives for the time its particle file says, and grows by its own curve.
 float lay=skinState.x; bool hide=false;
 if(lay>1.5){
  static const float4 EA[9]={float4(0.15,0.15,1,0),float4(0.15,0.15,1,1),float4(0.08,0.2,5,2),float4(0.1,0.15,6,3),float4(0.17,0.1,1,4),float4(0.17,0.1,1,5),float4(0.1,0.2,5,2),float4(0.1,0.2,5,2),float4(0.15,0.15,6,3)}; // birth, life, kind, material
  static const float4 EK[9]={float4(0,0,1,0),float4(0,0,1,0),float4(0,0,1,0),float4(0,1,1,0),float4(0,0,1,0),float4(0,0,1,0),float4(0,0,1,0),float4(0,0,1,0),float4(0,1,1,0)}; // clock (0 attack, 1 draw, 2 always), 0 mesh 1 sprite 2 spark
  static const float4 EP[9]={float4(0,27,1,0),float4(0,27,1,0),float4(-9.18485e-16,5.6241e-32,15,0),float4(-8.46933e-16,5.18597e-32,13.8315,0),float4(30,20,0,0),float4(30,20,0,0),float4(-4.89859e-16,-1,7,0),float4(2,-1,7,0),float4(-1.28588e-15,-1,20,0)}; // centre
  static const float4 EM[8*9]={float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(0,0,1,0),float4(0.714286,0.714286,1,0),float4(1.42857,1.42857,1,0),float4(1.5,1.5,1,0),float4(1.5,1.5,1,0),float4(1.5,1.5,1,0),float4(1.5,1.5,1,0),float4(1.5,1.5,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(1,1,1,0),float4(0,0,1,0),float4(0.714286,0.714286,1,0),float4(1.42857,1.42857,1,0),float4(1.5,1.5,1,0),float4(1.5,1.5,1,0),float4(1.5,1.5,1,0),float4(1.5,1.5,1,0),float4(1.5,1.5,1,0)}; // size over the life
  int j=(int)floor(v.uv.x+.0002);
  if(j<0)hide=true;
  else {
   float4 k=EK[j]; float T=k.x<.5?skinTimes.z:(k.x<1.5?skinTimes.x:1000.); float age=T-EA[j].x; float a=k.x>1.5?0.:age/EA[j].y; hide=T<0.||a<0.||a>1.;
   if(!hide){
    float x=saturate(a)*7.; int q=min((int)x,6); float3 s=lerp(EM[8*j+q].xyz,EM[8*j+q+1].xyz,x-(float)q); float3x3 r=(float3x3)skin;
    if(k.y<.5)pos=EP[j].xyz+(v.p-EP[j].xyz)*s;
    else if(k.y<1.5){pos=v.p+mul(float3(v.n.x*s.x,v.n.y*s.y,v.tangent.x),r); v.n=float3(0.,0.,1.); v.tangent=float4(1.,0.,0.,0.);}
    else {float3 d=normalize(v.tangent.xyz); float3 w=mul(float3(0.,0.,1.),r); float3 c=normalize(cross(d,w)); pos=v.p+v.tangent.xyz*age+d*(v.n.x*max(s.y,0.))+c*(v.n.y*max(s.x,0.)); v.n=float3(0.,0.,1.); v.tangent=float4(1.,0.,0.,0.);}
   }
  }
 }
 if(hide){skin=(float4x4)0;pos=float3(0.,0.,0.);}
