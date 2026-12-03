extern vec3 iResolution;
extern number iTime;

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
    mainImage(fragColor, fragCoord);
    return fragColor * color;
}
