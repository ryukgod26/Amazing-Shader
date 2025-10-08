vec3 palette( in float t )
{

    vec3 a = vec3(0.520, 0.608, 0.608);
    vec3 b = vec3(0.219, 0.478, 0.480);
    vec3 c = vec3(0.750, 0.539, -1.929);
    vec3 d = vec3(-1.372, -1.038, -0.705);


    return a + b*cos( 6.283185*(c*t+d));
}


void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = (2.0 * fragCoord.xy - iResolution.xy)/iResolution.y;
    vec3 col = vec3(0);
    
    /*square
    //uv = fract(uv * 2.0) - 0.5;
      //float left = step(0.1,uv.x);   // Similar to ( X greater than 0.1 )
  //  float bottom = step(0.1,uv.y); // Similar to ( Y greater than 0.1 )
   // vec3 col = 0.5 + 0.5*cos(iTime+uv.xyx+vec3(0,2,4));
   vec2 borders = step(vec2(0.1),uv);
   float pct = borders.x * borders.y;
  //    col = vec3( left * bottom );
  vec2 tr = step(vec2(0.1),1.0-uv);
  pct *= tr.x * tr.y;
    col = vec3(pct);
    
    */
    
    
    vec2 pos = vec2(0.5) - uv -0.5;
    float r = length(pos) * 2.0;
    float a = atan(pos.y,pos.x);
    float f = cos(a*3. + iTime*3.);
    
    col = palette(1.-smoothstep(f,f+.02,r));
    
    fragColor = vec4(col,1.0);
}
