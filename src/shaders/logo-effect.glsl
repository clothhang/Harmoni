extern vec3 iResolution;
extern number iTime;

float threshold(in float thr1, in float thr2 , in float val) {
  if (val < thr1) {return 0.0;}
  if (val > thr2) {return 1.0;}
  return val;
}

float avg_intensity(in vec4 pix) {
  return (pix.r + pix.g + pix.b)/3.;
}

vec4 get_pixel(in Image tex, in vec2 coords, in float dx, in float dy) {
  return texture2D(tex,coords + vec2(dx, dy));
}

// returns pixel color
float IsEdge(in Image tex, in vec2 coords){
  float dxtex = 1.0 / iResolution.x;
  float dytex = 1.0 / iResolution.y;
  for (int radius=1; radius<=8; radius++) {
    float pix[9];
    int k = -1;
    float delta;
    float sampleScale = float(radius);

    for (int i=-1; i<2; i++) {
      for(int j=-1; j<2; j++) {
        k++;
        pix[k] = avg_intensity(get_pixel(
          tex,
          coords,
          float(i)*dxtex*sampleScale,
          float(j)*dytex*sampleScale
        ));
      }
    }

    // Average color differences around neighboring pixels.
    delta = (abs(pix[1]-pix[7]) +
            abs(pix[5]-pix[3]) +
            abs(pix[0]-pix[8]) +
            abs(pix[2]-pix[6]))/4.;

    if (threshold(0.25,1.0,clamp(1.8*delta,0.0,1.0)) > 0.5) {
      return 1.0;
    }
  }

  return 0.0;
}

void mainImage(out vec4 fragColor, vec2 fragCoord) {
    vec2 uv = (fragCoord * 2.0 - iResolution.xy) / min(iResolution.x, iResolution.y) * 1.5;
    number t = iTime * 0.3;

    number a = 0.0;
    number b = 0.0;
    number c = 1.0;
    for(number i = 0.0; i < 4.0; ++i) {
        a = sin(-b*b - uv.x);
        b = cos(-a*a + c*c - uv.y - cos(t-a*b*c+uv.x));
        c = cos(a - b*b + c - t);
    }
    vec3 col = vec3(a, b, 0);
    col = sin(col * 1.6 + vec3(0.4, 0.6, 1.5));
    col *= sqrt(abs(col));
    col = cos(sqrt(sqrt(cos(col * 1.56))) * 1.4 - vec3(abs(col.r)*0.5, 0.5, 0.5));
    col = col * 2.0 / (1.0 + col);
    col.rg -= c*c * 0.1;

    fragColor = vec4(col, 1);
}

vec4 effect(vec4 color, Image texture, vec2 texture_coords, vec2 screen_coords) {
    vec2 fragCoord = screen_coords;
    fragCoord.y = love_ScreenSize.y - fragCoord.y;
    vec4 fragColor = vec4(0.0);
    vec4 pixel = Texel(texture, texture_coords);
    if (pixel.a < 0.1) {
        return pixel;
    }
    if (IsEdge(texture, texture_coords) > 0.5) {
        return vec4(0., 0., 0., 1.);
    }
    mainImage(fragColor, fragCoord);
    return fragColor * color;
}
