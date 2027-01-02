// The 3D view behind each design: 1 a perforated screen, 2 plate seams, 3 nothing (text on it is dark), 4 a plain soft bowl, 5 a thin star-chart grid, 6 wide dim rings on woven cloth. Calm in the middle.
// A theme cannot talk to a shader, but the shader sees the theme's text colour. Each theme nudges it by at most three
// steps out of 255: blue modulo 6 is the design, red and green modulo 4 are the colour set. Returns design * 16 + set.
fn code_of() -> i32 {
    let t = max(sc.text.rgb, vec3<f32>(0.0));
    let v = select(1.055 * pow(t, vec3<f32>(0.4166667)) - vec3<f32>(0.055), t * 12.92, t <= vec3<f32>(0.0031308));
    let n = vec3<i32>(round(v * 255.0));
    return ((n.b % 6) + 1) * 16 + (n.r % 4) * 4 + n.g % 4;
}
// Written by make.py: panel colour, light at rest, light on hover. x is design * 16 + set.
fn palette_of(x: i32) -> array<vec3<f32>, 2> {
    switch x {
        case 16: { return array<vec3<f32>, 2>(vec3<f32>(0.1686, 0.1686, 0.1804), vec3<f32>(192.0, 18.0, 0.0)); }
        case 17: { return array<vec3<f32>, 2>(vec3<f32>(0.1451, 0.1412, 0.0784), vec3<f32>(241.0, 124.0, 0.0)); }
        case 18: { return array<vec3<f32>, 2>(vec3<f32>(0.0745, 0.1333, 0.0980), vec3<f32>(190.0, 79.0, 0.0)); }
        case 19: { return array<vec3<f32>, 2>(vec3<f32>(0.0000, 0.1176, 0.1176), vec3<f32>(285.0, 40.0, 0.0)); }
        case 20: { return array<vec3<f32>, 2>(vec3<f32>(0.0039, 0.1294, 0.1686), vec3<f32>(352.0, 39.0, 0.0)); }
        case 21: { return array<vec3<f32>, 2>(vec3<f32>(0.0627, 0.1059, 0.1843), vec3<f32>(42.0, 167.0, 0.0)); }
        case 22: { return array<vec3<f32>, 2>(vec3<f32>(0.1412, 0.0941, 0.1647), vec3<f32>(95.0, 331.0, 0.0)); }
        case 23: { return array<vec3<f32>, 2>(vec3<f32>(0.1686, 0.0784, 0.1020), vec3<f32>(32.0, 309.0, 0.0)); }
        case 24: { return array<vec3<f32>, 2>(vec3<f32>(0.2235, 0.1216, 0.0902), vec3<f32>(152.0, 235.0, 0.0)); }
        case 25: { return array<vec3<f32>, 2>(vec3<f32>(0.1961, 0.1490, 0.0980), vec3<f32>(191.0, 237.0, 0.0)); }
        case 32: { return array<vec3<f32>, 2>(vec3<f32>(0.2471, 0.2431, 0.1843), vec3<f32>(36.0, 2.0, 0.0)); }
        case 33: { return array<vec3<f32>, 2>(vec3<f32>(0.1255, 0.2118, 0.3137), vec3<f32>(40.0, 255.0, 0.0)); }
        case 34: { return array<vec3<f32>, 2>(vec3<f32>(0.2510, 0.2235, 0.2863), vec3<f32>(344.0, 231.0, 0.0)); }
        case 35: { return array<vec3<f32>, 2>(vec3<f32>(0.3294, 0.2000, 0.2627), vec3<f32>(60.0, 196.0, 0.0)); }
        case 36: { return array<vec3<f32>, 2>(vec3<f32>(0.2706, 0.2039, 0.2196), vec3<f32>(138.0, 187.0, 0.0)); }
        case 37: { return array<vec3<f32>, 2>(vec3<f32>(0.2941, 0.2235, 0.1961), vec3<f32>(192.0, 278.0, 0.0)); }
        case 38: { return array<vec3<f32>, 2>(vec3<f32>(0.2588, 0.2275, 0.1451), vec3<f32>(224.0, 78.0, 0.0)); }
        case 39: { return array<vec3<f32>, 2>(vec3<f32>(0.1333, 0.2392, 0.1529), vec3<f32>(186.0, 68.0, 0.0)); }
        case 40: { return array<vec3<f32>, 2>(vec3<f32>(0.1647, 0.2431, 0.2353), vec3<f32>(274.0, 38.0, 0.0)); }
        case 41: { return array<vec3<f32>, 2>(vec3<f32>(0.0824, 0.2235, 0.2588), vec3<f32>(345.0, 36.0, 0.0)); }
        case 48: { return array<vec3<f32>, 2>(vec3<f32>(0.8275, 0.7922, 0.7059), vec3<f32>(24.0, 165.0, 0.0)); }
        case 49: { return array<vec3<f32>, 2>(vec3<f32>(0.7294, 0.8510, 0.9333), vec3<f32>(29.0, 235.0, 0.0)); }
        case 50: { return array<vec3<f32>, 2>(vec3<f32>(0.8471, 0.8235, 0.9294), vec3<f32>(336.0, 223.0, 0.0)); }
        case 51: { return array<vec3<f32>, 2>(vec3<f32>(0.9059, 0.8000, 0.9020), vec3<f32>(46.0, 185.0, 0.0)); }
        case 52: { return array<vec3<f32>, 2>(vec3<f32>(0.9294, 0.7922, 0.8314), vec3<f32>(133.0, 186.0, 0.0)); }
        case 53: { return array<vec3<f32>, 2>(vec3<f32>(0.9490, 0.8000, 0.7725), vec3<f32>(187.0, 263.0, 0.0)); }
        case 54: { return array<vec3<f32>, 2>(vec3<f32>(0.9137, 0.8235, 0.7490), vec3<f32>(203.0, 53.0, 0.0)); }
        case 55: { return array<vec3<f32>, 2>(vec3<f32>(0.8118, 0.8627, 0.7843), vec3<f32>(180.0, 56.0, 0.0)); }
        case 56: { return array<vec3<f32>, 2>(vec3<f32>(0.7373, 0.8706, 0.8275), vec3<f32>(255.0, 30.0, 0.0)); }
        case 57: { return array<vec3<f32>, 2>(vec3<f32>(0.7255, 0.8706, 0.8902), vec3<f32>(337.0, 32.0, 0.0)); }
        case 64: { return array<vec3<f32>, 2>(vec3<f32>(0.1490, 0.2078, 0.2392), vec3<f32>(188.0, 312.0, 0.0)); }
        case 65: { return array<vec3<f32>, 2>(vec3<f32>(0.0157, 0.2196, 0.2392), vec3<f32>(4.0, 205.0, 0.0)); }
        case 66: { return array<vec3<f32>, 2>(vec3<f32>(0.1098, 0.1686, 0.2392), vec3<f32>(278.0, 192.0, 0.0)); }
        case 67: { return array<vec3<f32>, 2>(vec3<f32>(0.1882, 0.1647, 0.2471), vec3<f32>(29.0, 172.0, 0.0)); }
        case 68: { return array<vec3<f32>, 2>(vec3<f32>(0.2000, 0.1333, 0.2353), vec3<f32>(55.0, 161.0, 0.0)); }
        case 69: { return array<vec3<f32>, 2>(vec3<f32>(0.2745, 0.1569, 0.2039), vec3<f32>(169.0, 222.0, 0.0)); }
        case 70: { return array<vec3<f32>, 2>(vec3<f32>(0.2510, 0.1686, 0.0941), vec3<f32>(204.0, 53.0, 0.0)); }
        case 71: { return array<vec3<f32>, 2>(vec3<f32>(0.2000, 0.1725, 0.0784), vec3<f32>(141.0, 34.0, 0.0)); }
        case 72: { return array<vec3<f32>, 2>(vec3<f32>(0.1059, 0.1922, 0.0941), vec3<f32>(219.0, 358.0, 0.0)); }
        case 73: { return array<vec3<f32>, 2>(vec3<f32>(0.1059, 0.2039, 0.1647), vec3<f32>(283.0, 352.0, 0.0)); }
        case 80: { return array<vec3<f32>, 2>(vec3<f32>(0.0941, 0.0941, 0.1176), vec3<f32>(232.0, 34.0, 0.0)); }
        case 81: { return array<vec3<f32>, 2>(vec3<f32>(0.0431, 0.1098, 0.1137), vec3<f32>(359.0, 200.0, 0.0)); }
        case 82: { return array<vec3<f32>, 2>(vec3<f32>(0.0588, 0.0941, 0.1255), vec3<f32>(274.0, 191.0, 0.0)); }
        case 83: { return array<vec3<f32>, 2>(vec3<f32>(0.0784, 0.0706, 0.1176), vec3<f32>(24.0, 168.0, 0.0)); }
        case 84: { return array<vec3<f32>, 2>(vec3<f32>(0.0980, 0.0627, 0.1137), vec3<f32>(57.0, 163.0, 0.0)); }
        case 85: { return array<vec3<f32>, 2>(vec3<f32>(0.1255, 0.0784, 0.1020), vec3<f32>(166.0, 218.0, 0.0)); }
        case 86: { return array<vec3<f32>, 2>(vec3<f32>(0.1216, 0.0627, 0.0549), vec3<f32>(186.0, 37.0, 0.0)); }
        case 87: { return array<vec3<f32>, 2>(vec3<f32>(0.0824, 0.0784, 0.0549), vec3<f32>(149.0, 36.0, 0.0)); }
        case 88: { return array<vec3<f32>, 2>(vec3<f32>(0.0941, 0.1098, 0.0745), vec3<f32>(208.0, 343.0, 0.0)); }
        case 89: { return array<vec3<f32>, 2>(vec3<f32>(0.0392, 0.0941, 0.0784), vec3<f32>(292.0, 359.0, 0.0)); }
        case 96: { return array<vec3<f32>, 2>(vec3<f32>(0.0902, 0.1255, 0.1686), vec3<f32>(26.0, 268.0, 0.0)); }
        case 97: { return array<vec3<f32>, 2>(vec3<f32>(0.1176, 0.1098, 0.1647), vec3<f32>(185.0, 290.0, 0.0)); }
        case 98: { return array<vec3<f32>, 2>(vec3<f32>(0.0549, 0.1333, 0.1412), vec3<f32>(75.0, 190.0, 0.0)); }
        case 99: { return array<vec3<f32>, 2>(vec3<f32>(0.0902, 0.1176, 0.1686), vec3<f32>(330.0, 228.0, 0.0)); }
        case 100: { return array<vec3<f32>, 2>(vec3<f32>(0.1490, 0.0980, 0.1373), vec3<f32>(46.0, 338.0, 0.0)); }
        case 101: { return array<vec3<f32>, 2>(vec3<f32>(0.0745, 0.1216, 0.1647), vec3<f32>(145.0, 250.0, 0.0)); }
        case 102: { return array<vec3<f32>, 2>(vec3<f32>(0.1608, 0.1020, 0.0824), vec3<f32>(352.0, 42.0, 0.0)); }
        case 103: { return array<vec3<f32>, 2>(vec3<f32>(0.0627, 0.1294, 0.1569), vec3<f32>(225.0, 330.0, 0.0)); }
        case 104: { return array<vec3<f32>, 2>(vec3<f32>(0.1608, 0.0980, 0.0980), vec3<f32>(272.0, 24.0, 0.0)); }
        case 105: { return array<vec3<f32>, 2>(vec3<f32>(0.0706, 0.1333, 0.1059), vec3<f32>(168.0, 56.0, 0.0)); }
        default: { return array<vec3<f32>, 2>(vec3<f32>(0.168, 0.168, 0.18), vec3<f32>(192.0, 18.0, 0.0)); }
    }
}
const FILL: f32 = 0.14902;
const FILL_DIALOG: f32 = 0.25098;
fn bar_of(look: i32) -> f32 {
    if look == 1 { return 0.46; }
    if look == 2 { return 0.55; }
    if look == 3 { return 0.95; }
    if look == 4 { return 0.8; }
    if look == 5 { return 2.6; }
    if look == 6 { return 0.72; }
    return 1.0;
}
fn background(px: ScPixel) -> vec4<f32> {
    let c = (px.uv - vec2<f32>(0.5)) * vec2<f32>(sc.size.x / max(sc.size.y, 1.0), 1.0);
    let edge = smoothstep(0.25, 0.95, length(c));
    let p = px.position / sc.scale;
    let look = code_of() / 16;
    var mark = 0.0;
    if look == 1 {
        let cell = (fract(vec2<f32>(p.x + 4.0 * step(0.5, fract(p.y / 16.0)), p.y) / 8.0) - vec2<f32>(0.5)) * 8.0;
        mark = 1.0 - smoothstep(1.0, 1.9, length(cell));
    }
    if look == 2 {
        let q = fract(p / vec2<f32>(168.0, 112.0)) * vec2<f32>(168.0, 112.0);
        let corner = min(q, vec2<f32>(168.0, 112.0) - q);
        mark = max(1.0 - smoothstep(0.8, 1.6, min(corner.x, corner.y)), 1.0 - smoothstep(1.6, 2.4, length(corner - vec2<f32>(9.0))));
    }
    if look == 5 {
        // Long thin lines with a dot at some crossings, in dim blue.
        let g = abs(fract(p / vec2<f32>(220.0, 150.0) + vec2<f32>(0.5)) - vec2<f32>(0.5)) * vec2<f32>(220.0, 150.0);
        let id = floor(p / vec2<f32>(220.0, 150.0) + vec2<f32>(0.5));
        let line = 1.0 - smoothstep(0.4, 1.1, min(g.x, g.y));
        let dot_ = (1.0 - smoothstep(2.6, 3.4, length(g))) * step(0.5, fract(sin(dot(id, vec2<f32>(12.9898, 78.233))) * 43758.547));
        return vec4<f32>(0.05, 0.08, 0.30, max(line * 0.55, dot_) * edge * min(sc.settings.x, 1.0));
    }
    if look == 6 {
        // The 3D view starts 33 points below the top of the window, hence 77.5 here for 110.5 there.
        // The wallpaper's rings, barely there, from the same source at the top right as on the panels.
        let hues = palette_of(code_of())[1];
        let g = px.position / sc.size;
        let t = smoothstep(0.0, 1.0, ((1.0 - g.x) * 0.8 + g.y * 0.5) / 1.2);
        let h = hues.x + smoothstep(0.22, 0.80, t) * (fract((hues.y - hues.x) / 360.0 + 0.5) * 360.0 - 180.0);
        let v = clamp(abs(fract(vec3<f32>(h / 360.0) + vec3<f32>(0.0, 0.6666667, 0.3333333)) * 6.0 - vec3<f32>(3.0)) - vec3<f32>(1.0), vec3<f32>(0.0), vec3<f32>(1.0));
        // One ring runs on from the panels: same centre, spacing and clock as in signal.wgsl.
        let r = length(p - vec2<f32>(sc.size.x / sc.scale - 207.0, 77.5));
        let e = (abs(fract(r / 140.0 - sc.time / 36.0) - 0.5) - 0.25) * 140.0;
        let band = 1.0 - smoothstep(-0.8, 0.8, e);
        let fine = 1.0 - smoothstep(0.4, 1.2, abs(e));
        let calm = mix(v, vec3<f32>(dot(v, vec3<f32>(0.3, 0.55, 0.15))), 0.25 + t * (1.0 - t));
        return vec4<f32>(calm * calm * 0.45, (band * 0.20 + fine * 0.22) * mix(edge, 1.0, 0.25) * mix(1.0, 0.8, t) * select(1.0, smoothstep(54.0, 74.0, r), sc.size.x / sc.scale > 1835.0) * min(sc.settings.x * 1.5, 1.0));
    }
    return vec4<f32>(0.0, 0.0, 0.0, clamp(edge * select(select(0.45, 0.28, look == 4), 0.0, look == 3) + mark * edge * 0.5 * sc.settings.x, 0.0, 1.0));
}
