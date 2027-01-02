// Six faceplate designs: 1 black stack (hi-fi slabs), 2 street armour (bolted plates over machinery),
// 3 soft machine (one moulded shell), 4 frosted glass (edge-lit),
// 5 scanner (screens in split colour frames, hand-held instruments), 6 uber (rings from one source cross every panel). Each has its own outline, surface, edge, ornament, meter and light.
// Lengths are in points.
//
// Content rules. A shader cannot see where text and icons sit, so it goes by the app's padding:
// 1. Text and icons may reach SAFE_SIDE from a panel's sides and SAFE_END from its top and bottom.
//    plate() keeps that zone, plus CLEAR around it, uncut whatever the sliders say.
// 2. Inner lines stop ART_DEPTH from the panel's edge.
// 3. Only Stack has title ridges, only on tool dialogs, after the longest usual title.
// 4. The ribbon's cuts and artwork need a ribbon wider than the longest command row.
// 5. Tooltips and menus have no cuts, bevels or ornaments at all.
// 6. Strips and lists keep their pattern dark and low in contrast under text.
const SAFE_SIDE: f32 = 9.0;
const SAFE_END: f32 = 8.0;
const CLEAR: f32 = 3.0;
const ART_DEPTH: f32 = 8.0;
const RIBBON_ROOM: f32 = 1720.0;
// Where the gap between the two armour plates starts, from the ribbon's right end.
const GAP: f32 = 440.0;
// How far above the glass colour its text areas may brighten; the same number as in make.py.
const GLASS_MOST: f32 = 1.5;
// Panels docked on the left keep their right side whole: their lists run right up to it. Set in panel().
var<private> side_cuts: bool = true;
fn rbox(p: vec2<f32>, lo: vec2<f32>, hi: vec2<f32>, r: f32) -> f32 {
    let c = clamp(r, 0.0, 0.5 * min(hi.x - lo.x, hi.y - lo.y));
    let q = abs(p - (lo + hi) * 0.5) - (hi - lo) * 0.5 + vec2<f32>(c);
    return min(max(q.x, q.y), 0.0) + length(max(q, vec2<f32>(0.0))) - c;
}
fn hash(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(12.9898, 78.233))) * 43758.547);
}
// A neon colour from a hue in degrees, in linear light. Dark hues such as blue get a lift.
fn neon_hue(degrees: f32) -> vec3<f32> {
    let k = fract(vec3<f32>(degrees / 360.0) + vec3<f32>(0.0, 0.6666667, 0.3333333)) * 6.0;
    let c = pow(clamp(abs(k - vec3<f32>(3.0)) - vec3<f32>(1.0), vec3<f32>(0.0), vec3<f32>(1.0)), vec3<f32>(2.2));
    let light = dot(c, vec3<f32>(0.2126, 0.7152, 0.0722));
    return c + vec3<f32>(0.03 + 0.24 * (1.0 - smoothstep(0.05, 0.40, light)));
}
fn lin(c: vec3<f32>) -> vec3<f32> { return pow(c, vec3<f32>(2.2)); }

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
const LIST: vec2<f32> = vec2<f32>(243.0, 278.0);
const LIST_TOP: f32 = 4.0;

// 1 ribbon, 2 history strip, 3 dialog, 4 docked panel, 5 small block, 6 title bar, 7 card in a dialog, 8 tooltip or menu
// Tooltips, menus and modal questions are "floating" and stay plain. A tool sheet undocked in the compact layout cannot be
// told from a docked panel or a card, so it may be plain too. Tool dialogs and windows have a corner one point rounder than docked panels
// (set by the themes); in the compact layout they are the only panels with some corners round and some square.
fn kind_of(px: ScPanel, s: vec2<f32>, look: i32) -> i32 {
    let at = (px.position - px.local) / sc.scale;
    let win = sc.size / sc.scale;
    if px.floating > 0.5 { return 8; }
    let small = s.y < 70.0 || s.x < 130.0;
    var corner = 4.0;
    if look == 2 { corner = 1.0; } else if look == 3 { corner = 14.0; } else if look == 4 { corner = 12.0; } else if look == 5 { corner = 9.0; } else if look == 6 { corner = 16.0; }
    let c = sc_panel.corners / sc.scale;
    let most = max(max(c.x, c.y), max(c.z, c.w));
    let least = min(min(c.x, c.y), min(c.z, c.w));
    if !small && (most > corner + 0.5 || (most > 0.5 && least < 0.5)) { return 3; }
    if s.x > win.x * 0.6 && at.y < 8.0 { return 6; }
    let inner = at.x > 24.0 && at.x + s.x < win.x - 24.0;
    if s.x > win.x * 0.6 && !inner { return select(2, 1, at.y < win.y * 0.4); }
    if small { return 5; }
    if s.y < 260.0 && inner { return 7; }
    return 4;
}

// Positive on the cut-away side of a slanted corner; r is how far the cut reaches along each edge.
fn slant(x: f32, y: f32, r: f32) -> f32 { return (r - x - y) * 0.70711; }

// A bite out of the plate: positive inside the box.
fn bite(p: vec2<f32>, lo: vec2<f32>, hi: vec2<f32>, r: f32) -> f32 { return -rbox(p, lo, hi, r); }
// Two square steps at a corner; x and y are the distances from it.
fn stairs(x: f32, y: f32, long: f32, short: f32) -> f32 {
    return max(min(long - x, short - y), min(short - x, long - y));
}
// The ribbon's cut must stay below the ribs and the badge.
fn ribbon_drop(s: vec2<f32>, n: f32) -> f32 { return clamp(44.0 * n, 0.0, max(s.y - select(44.0, 68.0, s.y > 100.0), 0.0)); }
fn safe_zone(p: vec2<f32>, s: vec2<f32>) -> f32 {
    // Rule 1. The plate sits up to 3 points inside its panel (5 below), hence the smaller offsets.
    return rbox(p, vec2<f32>(SAFE_SIDE - 2.0, SAFE_END - 1.0), s - vec2<f32>(SAFE_SIDE - 3.0, SAFE_END - 2.5), 0.0) - CLEAR;
}

// Design 2, armour: square steps, long shallow bites and teeth. No slants.
fn plate_armour(p: vec2<f32>, s: vec2<f32>, k: i32, n: f32) -> f32 {
    var d = rbox(p, vec2<f32>(0.0), s, 1.0);
    if k == 5 {
        let tall = s.y > 90.0;
        return max(d, stairs(s.x - p.x, s.y - p.y, select(5.0, 16.0, tall) * n, select(2.0, 5.0, tall) * n));
    }
    if k == 2 {
        // Add-on armour bricks along the top edge.
        d = max(d, stairs(p.x, p.y, 14.0 * n, 4.0 * n));
        let q = vec2<f32>((fract((p.x - 118.0) / 56.0) - 0.5) * 56.0, p.y);
        let run = min(p.x - 118.0, s.x - 76.0 - p.x);
        return max(d, min(bite(q, vec2<f32>(-9.0, -40.0), vec2<f32>(9.0, 4.0 * n), 1.0), run));
    }
    if k == 1 {
        if s.x > RIBBON_ROOM && s.y > 70.0 && n > 0.02 {
            // Two plates with a stepped gap between them from top to bottom. The right one hangs a little higher.
            let x = s.x - GAP;
            d = max(d, bite(p, vec2<f32>(x, -40.0), vec2<f32>(x + 32.0 * n, s.y * 0.52), 0.0));
            d = max(d, bite(p, vec2<f32>(x + 22.0 * n, s.y * 0.52 - 22.0 * n), vec2<f32>(x + 54.0 * n, s.y + 40.0), 0.0));
            d = max(d, bite(p, vec2<f32>(x + 22.0 * n, s.y - 5.0 * n), vec2<f32>(s.x + 40.0, s.y + 40.0), 0.0));
        }
        return d;
    }
    // One long step at two opposite corners and one bite with a single tooth.
    if side_cuts {
        d = max(d, stairs(s.x - p.x, p.y, min(s.x * 0.35, 110.0) * n, 2.5 * n));
        d = max(d, stairs(p.x, s.y - p.y, min(s.x * 0.35, 110.0) * n, 4.5 * n));
    }
    let q = vec2<f32>(p.x - s.x, abs(p.y - s.y * 0.5));
    if side_cuts { d = max(d, bite(q, vec2<f32>(-4.5 * n, 7.0), vec2<f32>(40.0, 38.0), 0.0)); }
    return min(d, safe_zone(p, s));
}

// Design 3, soft: big round corners, one scoop and a row of gills. No straight cuts.
fn plate_soft(p: vec2<f32>, s: vec2<f32>, k: i32, n: f32) -> f32 {
    if k == 5 { return rbox(p, vec2<f32>(0.0), s, 1.0 + select(6.0, 17.0, s.y > 90.0) * n); }
    if k == 2 {
        // The top edge sinks into one long shallow dip.
        var d = rbox(p, vec2<f32>(0.0), s, 1.0 + 13.0 * n);
        let dip = smoothstep(110.0, 230.0, p.x) * smoothstep(70.0, 190.0, s.x - p.x);
        return max(d, 4.5 * n * dip - p.y);
    }
    if k == 1 {
        var d = rbox(p, vec2<f32>(0.0), s, 1.0 + 13.0 * n);
        if s.x > RIBBON_ROOM {
            // One S-curve instead of a shoulder. Divided by the slope, so the edge keeps its width.
            let drop = ribbon_drop(s, n);
            let t = clamp((p.x - (s.x - 390.0)) / 130.0, 0.0, 1.0);
            let slope = drop * 6.0 * t * (1.0 - t) / 130.0;
            let under = (p.y - (s.y - drop * t * t * (3.0 - 2.0 * t))) / sqrt(1.0 + slope * slope);
            d = max(d, select(-30.0, under, p.x > s.x - 390.0));
        }
        return d;
    }
    var d = rbox(p, vec2<f32>(0.0), s, 1.0 + 15.0 * n);
    // Three smooth pill slots, the middle one the longest.
    let i = clamp(round((p.y - s.y * 0.5) / 26.0), -1.0, 1.0);
    let half = 10.0 - 3.0 * abs(i);
    let q = vec2<f32>(p.x - s.x, p.y - s.y * 0.5 - i * 26.0);
    if side_cuts { d = max(d, bite(q, vec2<f32>(-4.5 * n, -half), vec2<f32>(40.0, half), 4.5)); }
    if k == 3 {
        // A thumb scoop in the lower edge.
        let deep = max(3.0 * n, 0.01);
        let wide = clamp(s.x * 0.24, 50.0, 150.0);
        let big = (wide * wide + deep * deep) / (2.0 * deep);
        d = max(d, select(-30.0, big - length(p - vec2<f32>(s.x * 0.5, s.y + big - deep)), n > 0.05));
    }
    return min(d, safe_zone(p, s));
}

// Design 4, glass: a cut sheet. Even round corners, one large routed cut in the ribbon, drilled finger notches.
fn plate_glass(p: vec2<f32>, s: vec2<f32>, k: i32, n: f32) -> f32 {
    if k == 5 { return rbox(p, vec2<f32>(0.0), s, 1.0 + select(5.0, 11.0, s.y > 90.0) * n); }
    var d = rbox(p, vec2<f32>(0.0), s, 1.0 + 11.0 * n);
    if k == 2 || k == 1 { return d; }
    // One long finger notch, routed into the side.
    let q = vec2<f32>(p.x - s.x, p.y - s.y * 0.5);
    if side_cuts { d = max(d, bite(q, vec2<f32>(-4.5 * n, -34.0), vec2<f32>(40.0, 34.0), 4.5)); }
    if k == 3 { d = max(d, 40.0 - length(p - vec2<f32>(s.x * 0.5, s.y + 40.0 - 2.5 * n))); }
    return min(d, safe_zone(p, s));
}

// Design 5, scanner: one big round corner where the frame turns, small ones elsewhere. No bites.
// Rounds one corner; x and y are the distances from it.
fn turn_corner(x: f32, y: f32, r: f32) -> f32 {
    if x > r || y > r { return -1000.0; }
    return length(vec2<f32>(r - x, r - y)) - r;
}
fn cap_radius(s: vec2<f32>, n: f32) -> f32 { return 3.0 + clamp(60.0 * n, 0.0, max(s.y - 42.0, 0.0)); }
fn plate_scanner(p: vec2<f32>, s: vec2<f32>, k: i32, n: f32) -> f32 {
    var d = rbox(p, vec2<f32>(0.0), s, 3.0);
    if k == 5 {
        // The big workspace block is the rounded cap at the left end of the ribbon.
        if s.y < 90.0 { return d; }
        return max(d, max(turn_corner(p.x, p.y, 3.0 + 15.0 * n), turn_corner(p.x, s.y - p.y, 3.0 + 15.0 * n)));
    }
    if k == 2 { return max(d, turn_corner(s.x - p.x, p.y, 3.0 + 11.0 * n)); }
    if k == 1 {
        if s.x > RIBBON_ROOM { d = max(d, turn_corner(s.x - p.x, s.y - p.y, cap_radius(s, n))); }
        return d;
    }
    d = max(d, turn_corner(p.x, p.y, 3.0 + 12.0 * n));
    d = max(d, turn_corner(s.x - p.x, s.y - p.y, 3.0 + 9.0 * n));
    return min(d, safe_zone(p, s));
}

// Design 1, slab: slanted corners, grips and a latch.
// The plate's outline: a slab with bites taken out of it. Negative inside.
// Rule 7. The bottom strip's icons start 9 points below its top edge. Its cuts end 3.5 down, and its bevel is thin.
fn plate(p: vec2<f32>, s: vec2<f32>, k: i32, n: f32, look: i32) -> f32 {
    let d = outline(p, s, k, n, look);
    if k != 2 { return d; }
    return min(d, rbox(p, vec2<f32>(5.0, 2.5), s - vec2<f32>(5.0, 1.0), 12.0));
}
fn outline(p: vec2<f32>, s: vec2<f32>, k: i32, n: f32, look: i32) -> f32 {
    let far = vec2<f32>(4000.0);
    var d = rbox(p, vec2<f32>(0.0), s, 3.0);
    if k == 6 { return -20.0; }
    if k == 7 { return d; }
    // Text runs close to the edges of tooltips and menus, so they are never cut.
    if k == 8 {
        var round = 3.0;
        if look == 2 { round = 0.5; } else if look == 3 { round = 11.0; } else if look == 4 { round = 9.0; } else if look == 5 { round = 4.0; } else if look == 6 { round = 10.0; }
        return rbox(p, vec2<f32>(0.0), s, round);
    }
    if look == 2 { return plate_armour(p, s, k, n); }
    if look == 3 { return plate_soft(p, s, k, n); }
    if look == 4 { return plate_glass(p, s, k, n); }
    if look == 5 { return plate_scanner(p, s, k, n); }
    if look == 6 { return plate_signal(p, s, k, n); }
    if k == 5 {
        // Tooltips and value boxes hug their text, so they only lose the tip of the corner.
        return max(d, slant(s.x - p.x, s.y - p.y, select(5.0, 13.0, s.y > 90.0) * n));
    }
    if k == 2 {
        // Tape-deck strip: the top edge steps down between two ears; slanted outer corners.
        d = max(d, -rbox(p, vec2<f32>(118.0, -40.0), vec2<f32>(s.x - 76.0, 4.0 * n), 3.0));
        d = max(d, slant(p.x, p.y, 14.0 * n));
        return d;
    }
    if k == 1 {
        if s.x > RIBBON_ROOM {
            // Wide ribbon: the lower right is cut away with one slanted shoulder.
            let y = s.y - ribbon_drop(s, n);
            let x = s.x - 360.0;
            let slope = x + (s.y - p.y) * 0.8;
            d = max(d, min((p.x - slope) * 0.78, p.y - y));
        }
        return d;
    }
    // Dialogs and docked panels: slanted at two opposite corners, grips on the right and a latch below.
    d = max(d, slant(s.x - p.x, p.y, 8.0 * n));
    d = max(d, slant(p.x, s.y - p.y, 8.0 * n));
    if k == 3 { d = max(d, -rbox(p, vec2<f32>(s.x - 112.0, s.y - 2.5 * n), vec2<f32>(s.x - 28.0, s.y + 40.0), 3.0)); }
    // One long vent on the right with slanted ends.
    let q = vec2<f32>(s.x - p.x, abs(p.y - s.y * 0.5));
    if side_cuts { d = max(d, min(4.5 * n - q.x, (30.0 - q.y - q.x) * 0.70711)); }
    return min(d, safe_zone(p, s));
}

// The middle of what is left of the bottom strip once its top edge is cut. The meters sit on it.
fn strip_middle(a: Art) -> f32 { return (clamp(4.0 * min(a.detail, 1.5), 0.0, 2.5) + a.s.y) * 0.5; }
fn spot(x: f32, w: f32) -> f32 { return 1.0 - smoothstep(w - 0.5, w + 0.5, x); }
fn bolt(c: vec3<f32>, q: vec2<f32>, base: vec3<f32>) -> vec3<f32> {
    let ring = length(q);
    var o = mix(c, base * (1.75 - q.y * 0.3 - q.x * 0.15), spot(ring, 2.0));
    o = mix(o, base * 0.3, spot(abs(ring - 2.7), 0.5));
    return mix(o, base * 0.4, spot(abs(q.y - q.x * 0.6), 0.45) * spot(ring, 1.5));
}
struct Art { p: vec2<f32>, s: vec2<f32>, d: f32, k: i32, light: f32, glow: f32, detail: f32, depth: f32, right_side: bool, wide: bool, title: f32, floating: bool }

// ---- 1 Black stack: brushed graphite, ribs, grille holes, ridged titles, hard bevel with a groove ----
fn face_stack(a: Art, plate_colour: vec3<f32>, gold: vec3<f32>) -> vec3<f32> {
    let p = a.p; let s = a.s; let k = a.k; let strength = a.detail; let glow = a.glow; let d = a.d;
    var v = 1.0;
    if k == 6 { v = 0.46; }
    if k == 2 || k == 7 { v = 0.45; }
    let row = floor(p.y * sc.scale);
    v += (hash(vec2<f32>(floor(p.x / 46.0 + hash(vec2<f32>(row, 3.0)) * 9.0), row)) - 0.5) * 0.095 * strength;
    v += (0.5 - p.y / max(s.y, 1.0)) * 0.18;
    var c = plate_colour * v;
    let unit = plate_colour / 0.17;
    if k == 1 && a.wide {
        let x = s.x - p.x;
        let zone = smoothstep(430.0, 340.0, x) * step(35.0, p.y) * step(p.y, 66.0) * step(16.0, x);
        let block = step(74.0, x) * step(x, 232.0);
        let rib = fract(p.x / 6.0);
        let cut = select(0.0, 1.0, rib < 0.5);
        let lip = select(0.0, 1.0, rib >= 0.5 && rib < 0.67);
        c = mix(c, c + unit * (-0.085 * cut + 0.075 * lip) * strength, zone * (1.0 - block));
        let mark = rbox(p, vec2<f32>(s.x - 124.0, 50.0), vec2<f32>(s.x - 100.0, 54.0), 1.0);
        c = mix(c, mix(vec3<f32>(0.64, 0.227, 0.173), vec3<f32>(1.0, 0.36, 0.26), glow), spot(mark, 0.0));
        c += vec3<f32>(0.5, 0.08, 0.04) * exp(-max(mark, 0.0) * 0.28) * glow * 0.6;
        let b = (p - vec2<f32>(s.x - 222.0, 46.0)) / vec2<f32>(88.0, 12.0);
        if all(b > vec2<f32>(0.0)) && all(b < vec2<f32>(1.0)) { c = mix(c, gold * mix(0.95, 1.3, glow), textureSampleLevel(badge, sc_clamp, b, 0.0).r); }
    }
    if k == 2 {
        c *= 1.0 - 0.22 * strength * step(0.5, fract(p.y * sc.scale / max(round(3.0 * sc.scale), 2.0)));
        // Level meter: half see-through and slow, a touch of life and no more.
        let m = vec2<f32>(p.x - (s.x - 820.0), strip_middle(a) + 13.0 - p.y);
        if s.x > 1000.0 && s.y < 60.0 && m.x > 0.0 && m.x < 240.0 && m.y > 0.0 && m.y < 27.0 {
            let bar = floor(m.x / 8.0);
            let seg = floor(m.y / 3.0);
            let on = step(1.0, fract(m.x / 8.0) * 8.0) * step(1.0, fract(m.y / 3.0) * 3.0);
            let level = 2.0 + 7.0 * pow(0.5 + 0.5 * sin(bar * 1.7 + sc.time * (0.25 + hash(vec2<f32>(bar, 1.0)) * 0.45)), 1.5) * (1.0 - bar / 45.0);
            var led = vec3<f32>(0.373, 0.831, 0.478);
            if seg > 4.0 { led = vec3<f32>(0.914, 0.71, 0.165); }
            if seg > 6.0 { led = vec3<f32>(0.9, 0.28, 0.2); }
            c = mix(c, led * mix(0.2, 1.0, step(seg, level)) * mix(0.75, 1.0, glow), on * 0.5);
        }
    }
    if k == 3 || k == 4 {
        let cell = (fract(vec2<f32>(p.x + 3.5 * step(0.5, fract(p.y / 14.0)), p.y) / 7.0) - vec2<f32>(0.5)) * 7.0;
        let hole = 1.0 - smoothstep(0.9, 1.7, length(cell));
        let fade = smoothstep(40.0, 70.0, p.y) * mix(0.55, 1.0, p.y / s.y) * smoothstep(-6.0, -10.0, d);
        c -= unit * 0.055 * hole * fade * strength;
        let top = a.title - 6.5;
        if k == 3 && a.right_side && s.x < 420.0 && p.x > 140.0 && p.x < s.x - 36.0 && p.y > top && p.y < top + 15.0 {
            let r = fract((p.y - top) / 5.0) * 5.0;
            if r < 1.0 { c = mix(unit * 0.40, gold * 1.1, max(glow, 0.45)); } else if r < 2.0 { c = unit * 0.05; }
        }
    }
    if k == 6 { return c; }
    let w = select(3.2, 1.8, k == 5 || k == 7 || k == 2);
    let face = select(unit * 0.03, unit * 0.54, a.light * select(1.0, -1.0, k == 7) > 0.0);
    let chip = 0.5 + 0.22 * sin(p.x * 0.071 + p.y * 0.09) + 0.18 * sin(p.x * 0.023 - p.y * 0.031 + 2.0) + 0.12 * sin(p.x * 0.31 + p.y * 0.27);
    c = mix(c, mix(c, face, abs(a.light) * 0.9 * mix(0.55, 1.0, smoothstep(0.2, 0.6, chip))), smoothstep(-w - 0.4, -w + 0.4, d));
    if k != 5 && k != 7 && k != 2 { c = mix(c, unit * 0.05, (1.0 - smoothstep(0.3, 0.9, abs(d + 4.4))) * (1.0 - smoothstep(ART_DEPTH - 1.0, ART_DEPTH, a.depth)) * 0.7); }
    return mix(c, vec3<f32>(0.0), smoothstep(-1.1, -0.6, d));
}

// ---- 2 Street armour: worn paint over plate steel, brick seams, bolts, stencils, bare-metal edges ----
fn face_armour(a: Art, paint: vec3<f32>, trim: vec3<f32>) -> vec3<f32> {
    let p = a.p; let s = a.s; let k = a.k; let d = a.d;
    let steel = mix(vec3<f32>(0.60, 0.61, 0.60), paint, 0.25);
    let stencil = vec3<f32>(0.80, 0.78, 0.71);
    var v = 1.0;
    if k == 6 || k == 2 { v = 0.55; }
    if k == 7 { v = 0.7; }
    // Uneven paint.
    let blotch = sin(p.x * 0.031 + sin(p.y * 0.043) * 1.7) * sin(p.y * 0.027 + sin(p.x * 0.019) * 2.1);
    v += (blotch * 0.05 + (hash(floor(p * sc.scale)) - 0.5) * 0.05) * a.detail;
    var c = paint * v;
    if k == 3 || k == 4 {
        // The head of a panel is its own darker plate.
        let head = 39.0;
        c *= mix(0.74, 1.0, smoothstep(28.0, head, p.y));
        // Add-on armour bricks: seams only, low in contrast.
        let row = floor((p.y - head) / 38.0);
        let q = vec2<f32>(fract(p.x / 76.0 + 0.5 * (row - 2.0 * floor(row / 2.0))) * 76.0, fract((p.y - head) / 38.0) * 38.0);
        let seam = max(spot(q.x, 0.9), spot(q.y, 0.9)) * step(head, p.y);
        let lip = max(spot(abs(q.x - 1.9), 0.4), spot(abs(q.y - 1.9), 0.4)) * step(head, p.y);
        c *= 1.0 - (0.15 * seam - 0.05 * lip) * a.detail;
        // Bolts at the two corners that are not stepped.
        c = bolt(c, p - vec2<f32>(4.8, 4.8), paint);
        if k == 4 { c = bolt(c, p - s + vec2<f32>(4.8, 4.8), paint); }
    }
    if k == 1 && s.x > RIBBON_ROOM && s.y > 70.0 {
        // The Render ribbon is shorter: smaller lettering and no bar code there.
        let tall = s.y > 100.0;
        // The right-hand plate: its number in large stencil paint, a factory bar code below, big bolts along the gap.
        let x = p.x - (s.x - GAP);
        if x > 30.0 { c *= 1.12; }
        let b = (p - vec2<f32>(s.x - 340.0, select(47.0, 39.0, tall))) / select(vec2<f32>(182.0, 24.0), vec2<f32>(258.0, 34.0), tall);
        if all(b > vec2<f32>(0.0)) && all(b < vec2<f32>(1.0)) {
            c = mix(c, stencil * (0.94 + 0.10 * blotch), textureSampleLevel(armour, sc_clamp, b, 0.0).r * 0.92);
        }
        let code = p - vec2<f32>(s.x - 340.0, 82.0);
        if tall && code.x > 0.0 && code.x < 120.0 && code.y > 0.0 && code.y < 11.0 {
            c = select(mix(c, trim, 0.9), vec3<f32>(0.06), hash(vec2<f32>(floor(code.x / 2.5), 7.0)) > 0.52);
        }
        for (var i = 0; i < 2; i++) {
            let y = select(12.0 + f32(i) * 56.0, 42.0 + f32(i) * 50.0, tall);
            c = bolt(c, (p - vec2<f32>(s.x - GAP - 13.0, y)) * 0.55, paint);
            c = bolt(c, (p - vec2<f32>(s.x - GAP + select(select(46.0, 68.0, i > 0), 68.0, tall), y)) * 0.55, paint);
        }
        c = bolt(c, (p - vec2<f32>(s.x - 22.0, s.y - 17.0)) * 0.55, paint);
    }
    if k == 2 && s.x > 1000.0 && s.y < 60.0 {
        // Charge gauge: eight chunky blocks in a frame, filling and emptying slowly.
        let m = vec2<f32>(p.x - (s.x - 800.0), p.y - strip_middle(a));
        let frame = rbox(m, vec2<f32>(-5.0, -11.0), vec2<f32>(205.0, 11.0), 0.0);
        c = mix(c, paint * 1.5, spot(abs(frame), 0.5) * 0.6);
        if m.x > 0.0 && m.x < 200.0 && abs(m.y) < 7.0 && fract(m.x / 25.0) < 0.84 {
            let level = 4.5 + 3.0 * sin(sc.time * 0.3490659);
            let lit = clamp(level - floor(m.x / 25.0), 0.0, 1.0);
            c = mix(c, mix(paint * 0.75, trim, lit * mix(0.35, 1.0, a.glow)), 0.6);
        }
    }
    if k == 6 { return c; }
    // Paint rubbed off the edges down to bare metal, in patches.
    let rub = 0.5 + 0.3 * sin(p.x * 0.05 + p.y * 0.07) + 0.25 * sin(p.x * 0.17 - p.y * 0.13 + 1.0) + 0.2 * (hash(floor(p / 2.0)) - 0.5);
    let w = select(1.2, 1.2 + 2.2 * smoothstep(0.72, 0.95, rub), k != 5 && k != 7 && k != 2);
    c = mix(c, mix(paint * 1.5, steel, smoothstep(0.62, 0.9, rub)) * select(0.62, 1.0, a.light > 0.0), smoothstep(-w - 0.5, -w + 0.3, d) * 0.85);
    return c;
}

// ---- 3 Soft machine: one satin shell, a shallow dip for the controls, gills, one unbroken highlight ----
fn face_soft(a: Art, shell: vec3<f32>, trim: vec3<f32>) -> vec3<f32> {
    let p = a.p; let s = a.s; let k = a.k; let d = a.d;
    var c = shell * (1.0 + (0.5 - p.y / max(s.y, 1.0)) * 0.07 + (hash(floor(p * sc.scale)) - 0.5) * 0.018 * a.detail);
    if k == 6 || k == 7 { return c * select(0.95, 0.97, k == 7); }
    if k == 1 && a.wide {
        // Gills that swell and fade, pressed into the shell.
        let x = s.x - p.x;
        if x > 40.0 && x < 400.0 {
            let j = floor((x - 40.0) / 20.0);
            let half = 5.0 + 9.5 * sin((j + 0.5) / 18.0 * 3.14159);
            let pill = rbox(vec2<f32>(fract((x - 40.0) / 20.0) * 20.0 - 10.0, p.y - 51.0), vec2<f32>(-5.0, -half), vec2<f32>(5.0, half), 5.0);
            c = mix(c, shell * mix(0.36, 0.56, clamp((p.y - 51.0) / half * 0.5 + 0.5, 0.0, 1.0)), spot(pill, 0.0));
            c = mix(c, shell * 1.12, spot(abs(pill - 1.1), 0.5) * step(51.0, p.y) * 0.8);
        }
    }
    if k == 3 || k == 4 {
        // The controls sit in a dip: its wall is dark above and light below, and it is over within ART_DEPTH.
        c *= 1.0 - 0.055 * smoothstep(-5.0, -8.0, d);
        c = mix(c, c * mix(0.88, 1.08, smoothstep(-0.5, 0.5, -a.light)), spot(abs(d + 7.0), 1.0) * (1.0 - smoothstep(ART_DEPTH, ART_DEPTH + 2.0, a.depth)));
    }
    // The edge rolls over softly; one highlight runs the whole length.
    let roll = smoothstep(-ART_DEPTH, 0.0, d);
    c *= 1.0 + a.light * roll * roll * 0.30 - roll * roll * 0.06;
    c = mix(c, min(shell * 1.3, vec3<f32>(1.0)), spot(abs(d + 2.6), 0.6) * smoothstep(0.15, 0.8, a.light) * 0.75);
    return c;
}

// ---- 4 Frosted glass, lit from its edges ----
// Works in linear light and draws the whole pixel, because what is behind it shows through.
// Light enters at the rim, travels inside the sheet and leaves where the surface is rough: brightest on edges and cuts,
// fading inwards as the frost scatters it, and flaring wherever something is engraved.
fn glass(px: ScPanel, a: Art, tint: vec3<f32>, tube: vec3<f32>, trim: vec3<f32>, power: f32) -> vec3<f32> {
    let p = a.p; let s = a.s; let d = a.d; let k = a.k;
    let inside = max(-d, 0.0);
    // The rim bends what is behind it, like a rounded edge does.
    let roll = exp(-inside * 0.28);
    let grain = vec2<f32>(hash(floor(px.position)), hash(floor(px.position) + vec2<f32>(17.0, 5.0))) - vec2<f32>(0.5);
    let behind = sc_blurred(px.position - px.normal * roll * 9.0 * sc.scale + grain * 3.0 * a.detail * sc.scale).rgb;
    // Smoked just enough to read on: bright views are held back far more than dark ones.
    let most = max(behind.r, max(behind.g, behind.b));
    var c = behind / (1.0 + 11.0 * most);
    let hue = lin(tint) / max(dot(lin(tint), vec3<f32>(0.2126, 0.7152, 0.0722)), 0.001);
    c = c * mix(vec3<f32>(1.0), hue, 0.85) + lin(tint) * 0.5;
    if k == 6 || k == 2 { c *= 0.75; }
    // Frost, and one broad reflection across the sheet.
    // Against a bright view the light needs more strength to show.
    let lamp_power = power * mix(1.0, 1.9, smoothstep(0.1, 0.6, most));
    c *= 1.0 + (grain.x * 0.10 + sin((p.x + p.y * 1.6) * 0.006 + 0.8) * 0.10) * a.detail;

    // Engraving: 1 where the surface is cut.
    var cut = 0.0;
    if k == 1 && a.wide {
        // One large engraving: the top of a tuning dial, with its needle.
        let q = p - vec2<f32>(s.x - 215.0, 282.0);
        let r = length(q);
        let turn = atan2(q.x, -q.y) * 57.29578;
        let fade = smoothstep(43.0, 39.0, abs(turn)) * smoothstep(0.0, 6.0, s.y - 5.0 - p.y);
        let step_ = (fract(turn / 2.0 + 0.5) - 0.5) * 2.0 * 0.01745 * r;
        let major = abs(turn - 10.0 * round(turn / 10.0)) < 1.0;
        cut = spot(abs(r - 240.0), 0.7);
        cut = max(cut, spot(abs(step_), select(0.45, 0.9, major)) * step(r, 236.0) * step(select(227.0, 216.0, major), r));
        cut = max(cut, 0.7 * max(spot(abs(r - 206.0), 0.5), spot(abs(r - 202.0), 0.5)));
        let needle = (turn - 14.0) * 0.01745 * r;
        cut = max(cut, spot(abs(needle), 1.3) * step(r, 234.0) * step(170.0, r) * 1.6) * fade;
    }
    // Cuts are fresh edges, so they glow more than the outer rim.
    let fresh = smoothstep(3.0, 7.0, a.depth - inside);
    // Each side feeds its own light in and they add up, so there is no crease where two sides meet.
    let near = max(p, vec2<f32>(0.0)); let far = max(s - p, vec2<f32>(0.0));
    let flood = exp(-near.x * 0.055) * 0.7 + exp(-far.x * 0.055) * 0.7 + exp(-near.y * 0.055) * 0.5 + exp(-far.y * 0.055);
    let rim_light = 1.3 * exp(-inside * 1.1) + 0.34 * exp(-inside * 0.30) + mix(0.075, 0.085, a.glow) * flood;
    if k != 6 && k != 7 { c += tube * rim_light * (0.55 + 0.75 * fresh) * lamp_power * (1.0 + grain.y * 0.25); }
    // Polished edge: a thin bright line on the lit side and its echo inside the sheet.
    if k != 6 {
        c += vec3<f32>(0.55, 0.60, 0.63) * spot(abs(d + 0.9), 0.5) * (0.25 + 0.75 * smoothstep(-0.2, 0.9, a.light)) * 0.55;
        c += vec3<f32>(0.10) * spot(abs(d + 3.6), 0.5) * smoothstep(0.1, 0.9, a.light) * (1.0 - smoothstep(ART_DEPTH - 1.0, ART_DEPTH, a.depth));
    }
    // Rule 8. Where text can sit, the glass never gets brighter than the theme's readability check allowed for.
    let lum = dot(c, vec3<f32>(0.2126, 0.7152, 0.0722));
    let safe = dot(lin(tint * GLASS_MOST), vec3<f32>(0.2126, 0.7152, 0.0722));
    c *= mix(1.0, min(1.0, safe / max(lum, 0.0001)), smoothstep(select(4.0, 1.0, k == 5), select(ART_DEPTH, 4.0, k == 5), a.depth));
    let mark = mix(vec3<f32>(0.30), tube, 0.6) * (0.5 + 0.7 * power);
    return mix(c, c + mark, cut * 0.8);
}

// ---- 5 Scanner: a black screen in a speckled metal rim, with a split colour frame lit from behind ----
// A softened light colour for the frame, from a hue in degrees.
fn pastel(degrees: f32) -> vec3<f32> {
    let k = abs(fract(vec3<f32>(degrees / 360.0) + vec3<f32>(0.0, 0.6666667, 0.3333333)) * 6.0 - vec3<f32>(3.0));
    return mix(clamp(k - vec3<f32>(1.0), vec3<f32>(0.0), vec3<f32>(1.0)), vec3<f32>(1.0), 0.58) * 0.88;
}
fn face_scanner(a: Art, screen: vec3<f32>, trim: vec3<f32>, hue: f32) -> vec3<f32> {
    let p = a.p; let s = a.s; let k = a.k; let d = a.d;
    let speck = hash(floor(p * sc.scale));
    let metal = vec3<f32>(0.47, 0.47, 0.48) * (0.86 + 0.34 * speck);
    let on = clamp(a.detail * 2.0, 0.0, 1.0);
    let lamp = mix(0.92, 1.12, a.glow);
    // The casing of a hand-held instrument, on the title bar and the bottom strip. Never lighter than make.py's bar colour.
    let shell = mix(vec3<f32>(dot(screen, vec3<f32>(0.3333333))), screen, 0.3) * 2.6 * (0.90 + 0.10 * speck * min(a.detail, 1.0));
    let one = trim * lamp;
    let two = pastel(hue) * lamp;
    let three = pastel(hue + 62.0) * 0.9 * lamp;
    let tan_ = mix(trim, vec3<f32>(0.80, 0.70, 0.56), 0.7) * lamp;
    var c = screen * (1.0 + 0.10 * (0.5 - p.y / max(s.y, 1.0)));
    if k == 6 { return shell * mix(1.0, 0.80, smoothstep(0.0, 1.0, p.y / max(s.y, 1.0))); }
    if k == 7 { return mix(screen * 0.85, metal * 0.45, smoothstep(-1.4, -0.8, d)); }
    if k == 2 { c = shell * mix(1.0, 0.72, smoothstep(0.1, 1.0, p.y / max(s.y, 1.0))); }
    if k == 3 || k == 4 {
        // The frame: along the top, round the corner and down the left. Docked lists keep only a short leg beside their title.
        let band = spot(abs(d + 3.4), 1.5);
        let top = step(p.y, 6.0) * step(p.x, s.x - 12.0);
        let leg = step(p.x, 6.0) * step(p.y, select(34.0, s.y - 14.0, k == 3));
        let x1 = s.x * 0.24; let x2 = s.x * 0.86; let y1 = 58.0; let y2 = s.y * 0.62;
        var ink = one;
        if p.y < 6.0 && p.x > 16.0 { if p.x > x2 { ink = three; } else if p.x > x1 { ink = two; } }
        if p.x < 6.0 && p.y > 16.0 { if p.y > y2 { ink = tan_; } else if p.y > y1 { ink = two; } }
        let split = max(step(p.y, 6.0) * max(spot(abs(p.x - x1), 1.3), spot(abs(p.x - x2), 1.3)), step(16.0, p.y) * max(spot(abs(p.y - y1), 1.3), spot(abs(p.y - y2), 1.3)));
        c = mix(c, ink, band * max(top, leg) * (1.0 - split) * on);
    }
    if k == 5 && s.y > 90.0 && s.x < 130.0 {
        // The workspace block only: menus and tooltips come here too, and stay plain.
        c = mix(c, one, spot(abs(d + 3.4), 1.5) * step(p.x, 16.0) * on * (1.0 - spot(abs(p.y - s.y * 0.68), 1.3)));
    }
    if k == 1 && s.x > RIBBON_ROOM && s.y > 70.0 {
        // The frame turns with the round end of the ribbon: a thick leg on the right, a slim split bar below.
        let x = p.x - (s.x - 400.0);
        let bar = select(7.0, 10.0, s.y > 100.0);
        let hole = rbox(p, vec2<f32>(-900.0, -900.0), vec2<f32>(s.x - 50.0, s.y - 5.0 - bar), select(16.0, 26.0, s.y > 100.0));
        let body = step(0.0, x) * step(41.0, p.y) * smoothstep(-4.4, -5.2, d) * smoothstep(-0.4, 0.4, hole);
        var ink = one;
        if x < 26.0 { ink = tan_; } else if x < 206.0 { ink = two; } else if x < 246.0 { ink = three; }
        let split = max(max(spot(abs(x - 26.0), 1.6), spot(abs(x - 206.0), 1.6)), spot(abs(x - 246.0), 1.6));
        c = mix(c, ink, body * (1.0 - split) * on);
        if s.y > 100.0 {
            // A scan trace between two brackets. It swells and settles slowly.
            let mid = 41.0 + (s.y - 15.0 - 41.0) * 0.5;
            let q = vec2<f32>(p.x - (s.x - 156.0), p.y - mid);
            let ring = rbox(q, vec2<f32>(-84.0, -20.0), vec2<f32>(84.0, 20.0), 9.0);
            let ends = step(70.0, abs(q.x)) * spot(abs(ring + 1.5), 1.5);
            let gaps = 1.0 - spot(abs(abs(q.y) - 8.0), 1.0);
            c = mix(c, select(two, three, abs(q.y) < 8.0), ends * gaps * on);
            let col = floor(q.x / 3.0);
            let env = exp(-col * col / 190.0);
            let beat = 0.55 + 0.30 * sin(sc.time * 0.6283185 + col * 0.35) + 0.15 * sin(col * 1.9 - sc.time * 0.3141593);
            let high = 1.0 + 15.0 * env * beat;
            let line = step(abs(q.x), 62.0) * step(0.34, fract(q.x / 3.0)) * step(abs(q.y), high);
            c = mix(c, vec3<f32>(0.90, 0.34, 0.24) * mix(0.75, 1.1, a.glow), line * on);
            // Columns of readout blocks, too fine to be taken for keys.
            let t = vec2<f32>(p.x - (s.x - 392.0), p.y - (mid - 17.0));
            if t.x > 0.0 && t.x < 136.0 && t.y > 0.0 && t.y < 35.0 {
                let cell = floor(t / vec2<f32>(4.0, 7.0));
                let inside = step(fract(t.x / 4.0), 0.62) * step(fract(t.y / 7.0), 0.5);
                let word = step(0.30, hash(vec2<f32>(floor(cell.x / 5.0), cell.y + 3.0))) * step(0.5, (cell.x - 5.0 * floor(cell.x / 5.0)));
                c = mix(c, select(two, one, cell.y > 2.5) * 0.62, inside * word * on);
            }
        }
    }
    if k == 2 && s.x > 1000.0 && s.y < 60.0 {
        let y = p.y - strip_middle(a);
        // A dark plate let into the casing, for the grip and the lamps.
        let plate_ = rbox(vec2<f32>(p.x - (s.x - 820.0), y), vec2<f32>(-14.0, -11.5), vec2<f32>(300.0, 11.5), 5.0);
        c = mix(c, screen * 0.45, spot(plate_, 0.0));
        c = mix(c, screen * 4.2, spot(abs(plate_ - 0.8), 0.5) * smoothstep(-2.0, 6.0, y) * 0.8);
        // A ribbed grip with slanted ends.
        let g = p.x - (s.x - 820.0) + y * 0.7;
        if g > 0.0 && g < 118.0 && abs(y) < 9.0 {
            c = screen * mix(0.2, 2.6, smoothstep(0.35, 0.75, abs(fract(g / 6.0) - 0.5) * 2.0));
        }
        // Four status lamps that take turns, one every two seconds.
        let m = p.x - (s.x - 676.0);
        let i = floor(m / 36.0);
        if i >= 0.0 && i < 4.0 {
            let box = rbox(vec2<f32>(m - i * 36.0, y), vec2<f32>(2.0, -4.5), vec2<f32>(28.0, 4.5), 1.5);
            let phase = fract(sc.time / 8.0 - i / 4.0) * 4.0;
            let lit = smoothstep(0.0, 0.25, phase) * (1.0 - smoothstep(1.0, 1.4, phase));
            c = mix(c, screen * 0.3, spot(box, 1.5));
            c = mix(c, mix(vec3<f32>(0.25, 0.30, 0.28), vec3<f32>(0.46, 0.86, 0.26), lit * mix(0.7, 1.0, a.glow)), spot(box, 0.0));
        }
    }
    // The rim: cast metal with a fine speckle, lighter above.
    return mix(c, metal * (0.85 + 0.45 * a.light), smoothstep(-1.6, -1.0, d));
}

// ---- 6 Uber: the UB wallpaper over the whole window. One source at the top right, behind the logo on the ribbon. Its rings
// cross every panel, orange and yellow near it, violet and cyan and dimmer towards the bottom left. Edges light up as a ring arrives ----
// Shared with the edge light: how close the nearest ring is to this pixel, 0..1.
var<private> ring_near: f32 = 0.5;
// From hue a to hue b the short way round the wheel.
fn sweep_hue(a: f32, b: f32, t: f32) -> f32 { return a + t * (fract((b - a) / 360.0 + 0.5) * 360.0 - 180.0); }
// 0 at the top right of the window (the first colour) to 1 at the bottom left (the second).
fn sweep_of(at: vec2<f32>) -> f32 {
    let g = at / max(sc.size / sc.scale, vec2<f32>(1.0));
    return smoothstep(0.0, 1.0, ((1.0 - g.x) * 0.8 + g.y * 0.5) / 1.2);
}
// The middle of the logo, from the window's top right corner.
const SOURCE: vec2<f32> = vec2<f32>(-207.0, 110.5);
// A full colour from a hue. Only dark hues, red and violet, are lifted, so orange stays clean.
fn hue_ink(h: f32) -> vec3<f32> {
    let v = clamp(abs(fract(vec3<f32>(h / 360.0) + vec3<f32>(0.0, 0.6666667, 0.3333333)) * 6.0 - vec3<f32>(3.0)) - vec3<f32>(1.0), vec3<f32>(0.0), vec3<f32>(1.0));
    return mix(v, vec3<f32>(1.0), 0.22 * (1.0 - smoothstep(0.28, 0.5, dot(v, vec3<f32>(0.3, 0.55, 0.15)))));
}
// Ring colour: full strength at the first hue, darker and greyer towards the second, as in the wallpaper.
// The first hue holds for a while, and the turn between the two is muted: orange goes through rose to violet, not through red.
fn ring_ink(a: f32, b: f32, t: f32) -> vec3<f32> {
    let h = smoothstep(0.22, 0.80, t);
    let v = hue_ink(sweep_hue(a, b, h));
    return mix(v, vec3<f32>(dot(v, vec3<f32>(0.3, 0.55, 0.15))), 0.34 * h + 2.0 * h * (1.0 - h)) * mix(0.98, 0.70, t);
}
// The thin outlines, and the light at the edges: yellow at the source to cyan far from it.
// Mixed straight, not round the wheel: halfway is the wallpaper's pale lime, not a green.
// Both outline colours lie outside the sweep, whichever way round it goes, so they never match a ring.
fn line_ink(a: f32, b: f32, t: f32) -> vec3<f32> {
    let away = select(1.0, -1.0, sweep_hue(a, b, 1.0) > a);
    return mix(mix(hue_ink(a + 30.0 * away), hue_ink(b - 78.0 * away), t), vec3<f32>(1.0), 0.18);
}
fn seg(p: vec2<f32>, a: vec2<f32>, b: vec2<f32>) -> f32 {
    let h = clamp(dot(p - a, b - a) / dot(b - a, b - a), 0.0, 1.0);
    return length(p - a - (b - a) * h);
}
// The logo's outline; one unit is its stroke width, the origin is the middle of the rings.
fn logo(p: vec2<f32>) -> f32 {
    var d = min(length(p - vec2<f32>(-3.27, -3.18)), length(p - vec2<f32>(1.42, -3.18)));
    d = min(d, min(seg(p, vec2<f32>(-3.27, -1.15), vec2<f32>(-3.27, 1.07)), seg(p, vec2<f32>(1.42, -1.15), vec2<f32>(1.42, 1.07))));
    d = min(d, seg(p, vec2<f32>(-1.17, 3.17), vec2<f32>(2.36, 3.17)));
    let l = p - vec2<f32>(-1.17, 1.07); if l.x < 0.0 && l.y > 0.0 { d = min(d, abs(length(l) - 2.1)); }
    let r = p - vec2<f32>(-0.68, 1.07); if r.x > 0.0 && r.y > 0.0 { d = min(d, abs(length(r) - 2.1)); }
    d = min(d, seg(p, vec2<f32>(1.42, 1.37), vec2<f32>(2.36, 1.37)));
    let b = p - vec2<f32>(2.36, 2.27); if b.x > 0.0 { d = min(d, abs(length(b) - 0.9)); }
    return d - 0.5;
}
// Distance to the edge of the nearest ring, negative inside. Rings are as wide as the gaps between them.
fn ring_edge(r: f32, gap: f32, turns: f32) -> f32 { return (abs(fract(r / gap - turns) - 0.5) - 0.25) * gap; }

fn plate_signal(p: vec2<f32>, s: vec2<f32>, k: i32, n: f32) -> f32 {
    if k == 5 { return rbox(p, vec2<f32>(0.0), s, 1.0 + select(6.0, 17.0, s.y > 90.0) * n); }
    var d = rbox(p, vec2<f32>(0.0), s, 1.0 + 13.0 * n);
    if k == 2 { return d; }
    if k == 1 {
        if s.x > RIBBON_ROOM { d = max(d, turn_corner(s.x - p.x, s.y - p.y, cap_radius(s, n * 0.7))); }
        return d;
    }
    return min(d, safe_zone(p, s));
}

fn face_signal(a: Art, at: vec2<f32>, ground: vec3<f32>, one: f32, two: f32) -> vec3<f32> {
    let p = a.p; let s = a.s; let k = a.k; let d = a.d;
    let on = clamp(a.detail * 1.6, 0.0, 1.0);
    let t = sweep_of(at);
    // Everything gets quieter away from the source, but never stops.
    let fade = mix(1.0, 0.65, t);
    let strip = k == 2 && s.x > 1500.0 && s.y < 60.0; // narrower, the threads would lie under the history's icons
    let show = k == 1 && s.x > RIBBON_ROOM && s.y > 70.0;
    // Woven cloth.
    // Whole pixels, so the threads stay even on scaled displays.
    let pitch = max(round(3.0 * sc.scale), 2.0) / sc.scale;
    let row = floor(p.y / pitch);
    let along = p.x / 12.0 + 0.37 * row;
    let thread = max(step(fract(p.y / pitch), 0.34), step(fract(along), 0.09));
    var c = ground * mix(1.08, 0.88, t) * (1.0 + (hash(vec2<f32>(floor(along), row)) - 0.5) * 0.16 * on) * (1.0 - 0.17 * thread * on);
    if k == 6 || k == 2 { c *= 0.72; }
    let top = 41.0;
    let tall = s.y - 5.0 - top;
    // The logo hangs at that same point of the window, so rings in the title bar, the ribbon and the 3D view share its centre.
    // The shorter Render ribbon ends above it: there the logo sits in the ribbon's own middle.
    var from_ = p - at + vec2<f32>(sc.size.x / sc.scale, 0.0) + SOURCE;
    if s.y < 100.0 { from_ = vec2<f32>(s.x - 200.0, top + tall * 0.5); }
    // The same spacing and speed as in screen.wgsl, so a ring runs on from a panel into the 3D view.
    let gap = 140.0;
    // On the ribbon the rings and the logo share one centre, whatever the layout.
    let r = select(length(at - vec2<f32>(sc.size.x / sc.scale, 0.0) - SOURCE), length(p - from_), show);
    let edge = ring_edge(r, gap, sc.time / 36.0);
    ring_near = 0.5 + 0.5 * cos(6.2831853 * (fract(r / gap - sc.time / 36.0) - 0.5));
    let ink = ring_ink(one, two, t);
    let wire = line_ink(one, two, t);
    // Behind text: the rings as dark as the wallpaper's outermost ones.
    // The rings start outside the logo. The bottom strip has threads instead.
    let clear = select(1.0, smoothstep(54.0, 74.0, r), sc.size.x / sc.scale > 1835.0) * select(1.0, 0.0, strip);
    // Quieter behind the ribbon's tools, and nearly plain in menus and tooltips, which carry small text.
    let calm = select(select(1.0, 0.62, k == 1), 0.35, a.floating);
    let band = (1.0 - smoothstep(-0.7, 0.7, edge)) * clear;
    var quiet = mix(c, ink * mix(0.27, 0.33, smoothstep(-0.25, 0.0, edge / gap)) * mix(1.0, 1.25, a.glow), band * 0.8 * fade * calm * on);
    quiet = mix(quiet, wire * 0.42, (1.0 - smoothstep(0.3, 1.0, abs(edge))) * 0.6 * fade * calm * calm * clear * on);
    let weight = vec3<f32>(0.2126, 0.7152, 0.0722);
    let most = dot(lin(ground * 1.75 * select(1.0, 0.72, k == 6 || k == 2)), weight);
    c = quiet * pow(min(1.0, most / max(dot(lin(quiet), weight), 0.0001)), 0.4545);
    if k == 6 { return c; }
    if show && p.x > s.x - 560.0 {
        // The empty end of the ribbon has nothing but the search box, which has its own dark fill, so there the same rings shine at full colour, most of all next to the logo.
        let room = smoothstep(s.x - 560.0, s.x - 330.0, p.x) * select(smoothstep(38.0, 46.0, p.y), 1.0, s.y > 100.0) * clear * on;
        let near = mix(0.50, 1.0, exp(-max(r - 70.0, 0.0) * 0.012));
        c += ink * 0.16 * exp(-max(edge, 0.0) * 0.22) * near * room;
        c = mix(c, ink * mix(0.66, 1.0, smoothstep(-0.25, 0.0, edge / gap)) * near, band * room);
        c = mix(c, wire, (1.0 - smoothstep(0.3, 1.1, abs(edge))) * 0.85 * near * room);
    }

    if show && r < 95.0 {
        // The logo, in the clear middle of the rings: darkest along the middle of its stroke, golden at the b.
        let u = tall * 0.108;
        let q = (p - from_) / u;
        let l = logo(q);
        let beat = mix(0.92, 1.0, 0.5 + 0.5 * sin(sc.time * 0.6283185)) * mix(1.0, 1.08, a.glow);
        let fill = mix(hue_ink(one + 10.0 * smoothstep(-0.5, -0.05, l)), hue_ink(one + 19.0), smoothstep(1.0, 3.0, q.x));
        c += fill * 0.40 * exp(-max(l, 0.0) * 2.0) * beat * on;
        c = mix(c, line_ink(one, two, clamp(0.45 - q.x * 0.1 + q.y * 0.1, 0.0, 1.0)), (1.0 - smoothstep(-0.4, 0.5, (l - 0.10) * u)) * on);
        c = mix(c, fill * beat, (1.0 - smoothstep(-0.5, 0.4, l * u)) * on);
        c = clamp(c, vec3<f32>(0.0), vec3<f32>(1.0));
    }
    if strip {
        // Two threads of the cloth, one in each colour, weaving over and under each other.
        let x = p.x - (s.x - 870.0); // ends before the text that Render shows at s.x - 510
        let y = p.y - strip_middle(a);
        let ends = smoothstep(0.0, 80.0, x) * smoothstep(335.0, 255.0, x) * on;
        let turn = 6.2831853 * (x / 76.0 - sc.time / 20.0);
        let wave = 6.5 * sin(turn);
        let slope = sqrt(1.0 + pow(6.5 * 6.2831853 / 76.0 * cos(turn), 2.0));
        let d1 = abs(y - wave) / slope;
        let d2 = abs(y + wave) / slope;
        let first = cos(turn) > 0.0;
        for (var i = 0; i < 2; i++) {
            // The lower thread is drawn first; the upper one casts a thin shadow on it.
            let warm = (i == 1) == first;
            let w = select(d2, d1, warm);
            let body = select(ring_ink(one, two, 1.0) * 1.25, hue_ink(one + 4.0) * 0.92, warm);
            let skin = line_ink(one, two, select(0.9, 0.1, warm));
            c = mix(c, c * 0.25, (1.0 - smoothstep(3.0, 4.6, w)) * ends);
            c = mix(c, body * mix(0.68, 1.0, smoothstep(0.0, 1.9, w)), (1.0 - smoothstep(1.9, 2.6, w)) * ends * 0.9);
            c = mix(c, skin, (1.0 - smoothstep(0.25, 0.8, abs(w - 2.4))) * ends * 0.8);
        }
    }
    if k == 3 && a.right_side && s.x < 420.0 && p.x > 140.0 {
        // Three dots beside the title, lit one after another.
        let q = vec2<f32>(p.x - (s.x - 62.0), p.y - a.title);
        let i = clamp(round(q.x / 10.0), 0.0, 2.0);
        let phase = fract(sc.time / 5.0 - i * 0.12);
        let lit = smoothstep(0.0, 0.12, phase) * (1.0 - smoothstep(0.2, 0.6, phase));
        c = mix(c, mix(ink * 0.45, hue_ink(one + 4.0), lit), spot(length(q - vec2<f32>(i * 10.0, 0.0)), 2.6) * on);
    }
    // The edge: a slim coloured tube with a fine outline. Both brighten where a ring arrives.
    let lamp = mix(0.35, 1.0, ring_near * ring_near) * mix(0.9, 1.1, a.glow) * mix(1.0, 0.72, t);
    let slim = select(1.0, 0.55, k == 7 || k == 2 || a.floating || a.s.y < 70.0);
    c = mix(c, ink * mix(0.35, 0.95, ring_near) * mix(1.0, 0.8, t), (1.0 - smoothstep(1.2 * slim, 2.0 * slim + 0.3, abs(d + 2.8 * slim))) * 0.85);
    return mix(c, wire * lamp, 1.0 - smoothstep(0.3, 0.9, abs(d + 0.7)));
}

// The app lays the theme's own tint over what this shader returns. The tint keeps panels readable before the
// faceplates are ticked; here it is taken out again beforehand, so the result is the colour that was meant.
// FILL, FILL_DIALOG and bar_of() are written by make.py from the same numbers as the theme.
fn under_tint(c: vec3<f32>, tint: vec3<f32>, fill: f32) -> vec3<f32> {
    let v = max(c, vec3<f32>(0.0));
    let g = select(v * 12.92, 1.055 * pow(v, vec3<f32>(1.0 / 2.4)) - vec3<f32>(0.055), v > vec3<f32>(0.0031308));
    return lin(clamp((g - tint * fill) / (1.0 - fill), vec3<f32>(0.0), vec3<f32>(1.0)));
}

// The open Colours list: ten rows, 27 points apart. SolidCraft writes the names; on the right of each row are a stroke of
// that set's neon at rest, a slanted bar in its panel colour and the skin's finish, and a stroke of its neon under the pointer.
// The list is known by its size only, so the match is tight.
const TALL: f32 = 6.5;
fn colour_bar(c: vec3<f32>, q: vec2<f32>, look: i32, which: i32, scale: f32) -> vec3<f32> {
    // u runs along the row and follows the slant.
    let u = q.x + q.y;
    let ends = abs(q.y) - TALL;
    let colours = palette_of(which);
    let t = (q.y + TALL) / (2.0 * TALL);
    // The finish.
    var face = colours[0];
    if look == 1 { face *= 1.12 - 0.24 * t; face *= 1.0 - 0.4 * spot(length(fract(q / 4.0) * 4.0 - 2.0), 0.8); }
    if look == 2 { face *= 1.1 - 0.2 * t; face *= 1.0 - 0.4 * max(spot(abs(q.y), 0.5), spot(abs(fract((q.x + select(0.0, 5.0, q.y > 0.0)) / 10.0) * 10.0 - 5.0), 0.5)); }
    if look == 3 { face = face * (1.05 - 0.14 * t) + 0.08 * (1.0 - smoothstep(0.0, 0.35, t)); }
    if look == 4 { face = face * 1.05 + 0.16 * (1.0 - smoothstep(0.42, 0.5, t)); }
    if look == 6 { face *= mix(0.75, 1.5, smoothstep(-0.5, 0.5, ring_edge(length(vec2<f32>(u - 46.0, q.y)), 9.0, 0.0))); }
    // SolidCraft dims the middle of an open list by about half on the dark skins: make up for it, so the colour is true.
    if look != 3 { face = (face - 0.01) * 1.85; }
    // The two strokes, soft on their outer side. The bar lies over their inner side, so they touch it.
    let power = clamp(sc.settings.y, 0.0, 1.0);
    let fade = 1.0 - smoothstep(-0.5, 1.0, ends);
    let rest = 1.0 - smoothstep(1.2, 3.4, abs(u - 8.0) * 0.70711);
    let over = 1.0 - smoothstep(1.2, 3.4, abs(u - 44.0) * 0.70711);
    var h = vec2<f32>(colours[1].x + sc.settings.z, colours[1].y + sc.settings.w);
    var left = min(neon_hue(h.x), vec3<f32>(1.0)); var right = min(neon_hue(h.y), vec3<f32>(1.0));
    if look == 6 { left = lin(line_ink(h.x, h.y, t)); right = lin(hue_ink(sweep_hue(h.x, h.y, t))); }
    var r = mix(c, left, rest * fade * power);
    r = mix(r, right, over * fade * power);
    // The bar, with a thin edge above and below.
    let slants = (abs(u - 26.0) - 15.5) * 0.70711;
    let edge = select(0.45, 0.25, look == 3);
    r = mix(r, lin(vec3<f32>(edge)), 1.0 - smoothstep(-0.5, 0.5, max(ends - 0.6, slants) * scale));
    return mix(r, lin(clamp(face, vec3<f32>(0.0), vec3<f32>(1.0))), 1.0 - smoothstep(-0.5, 0.5, max(ends, slants) * scale));
}
fn samples(c: vec3<f32>, q: vec2<f32>, whole: vec2<f32>, k: i32, look: i32, scale: f32) -> vec3<f32> {
    if k != 8 || abs(whole.x - LIST.x) > 1.0 || abs(whole.y - LIST.y) > 1.0 { return c; }
    let row = i32(floor((q.y - LIST_TOP) / 27.0));
    let x = q.x - whole.x + 61.0;
    if row < 0 || row > 9 || x < -5.0 { return c; }
    return colour_bar(c, vec2<f32>(x, q.y - LIST_TOP - (f32(row) + 0.5) * 27.0), look, look * 16 + row, scale);
}

fn panel(px: ScPanel) -> vec4<f32> {
    let whole = px.size / sc.scale;
    let code = code_of();
    let look = code / 16;
    let k = kind_of(px, whole, look);
    let colours = palette_of(code);
    let own = colours[0];
    // The plate is a little smaller than its panel, so the light under it has room to show.
    var inset = vec4<f32>(2.0, 1.0, 3.0, 3.5);
    if k == 6 || k == 7 { inset = vec4<f32>(0.0); }
    // Docked lists run their last row close to the edge: keep the bottom artwork slim there.
    if k == 4 { inset.w = 2.5; }
    if (k == 5 && whole.y < 90.0) || k == 8 { inset = vec4<f32>(1.0, 1.0, 1.5, 2.5); }
    if k == 2 { inset = vec4<f32>(2.0, 1.0, 2.0, 2.0); }
    // The scanner is lit from above and from the left, so the room for its light is there.
    if look == 5 && (k == 3 || k == 4) { inset = vec4<f32>(3.0, 3.0, 1.5, 2.0); }
    let p = px.local / sc.scale - inset.xy;
    let s = whole - inset.xy - inset.zw;
    // One Detail slider for the cuts and the pattern: a shader may have only four settings.
    let notch = min(sc.settings.x, 1.5);
    let glow = px.hovered;
    let neon = sc.settings.y;

    side_cuts = k == 3 || px.position.x - px.local.x > sc.size.x * 0.5;
    let d = plate(p, s, k, notch, look);
    let e = 0.75;
    let g = vec2<f32>(plate(p + vec2<f32>(e, 0.0), s, k, notch, look) - d, plate(p + vec2<f32>(0.0, e), s, k, notch, look) - d);
    let nrm = g / max(length(g), 0.0001);
    let light = dot(nrm, vec2<f32>(-0.45, -0.89));
    let depth = -px.edge / sc.scale;
    let title = select(15.0, 19.0, k == 3);
    let a = Art(p, s, d, select(k, 5, k == 8), light, glow, sc.settings.x, depth, px.position.x - px.local.x > sc.size.x * 0.5, s.x > RIBBON_ROOM && s.y > 100.0, title, k == 8);
    // Trim follows the theme's accent (Preferences, Appearance, Accent). Uber has no trim: its colours come from the set.
    let trim = pow(sc.accent.rgb, vec3<f32>(0.4545));
    var c: vec3<f32>;
    if look == 2 { c = face_armour(a, own, trim); } else if look == 3 { c = face_soft(a, own, trim); } else if look == 5 { c = face_scanner(a, own, trim, colours[1].x + sc.settings.z); } else if look == 6 { c = face_signal(a, px.position / sc.scale, own, colours[1].x + sc.settings.z, colours[1].y + sc.settings.w); } else { c = face_stack(a, own, trim); }

    // Light under the plate, outside it only: it spills from the edges and fills the cut-away parts, fading out before
    // the panel's own rectangle ends. One colour at rest, another under the pointer. The sliders turn both hues.
    let cover = 1.0 - smoothstep(-0.5, 0.5, d * sc.scale);
    var tube = mix(neon_hue(colours[1].x + sc.settings.z) * 0.95, neon_hue(colours[1].y + sc.settings.w), glow);
    // Uber glows in the colour of its outlines, and in the colour of its rings under the pointer. Both change across the window.
    if look == 6 {
        let t = sweep_of(px.position / sc.scale); let one = colours[1].x + sc.settings.z; let two = colours[1].y + sc.settings.w;
        tube = mix(lin(line_ink(one, two, t)) * 0.9, lin(ring_ink(one, two, t)) * mix(1.3, 5.0, t), glow) * mix(1.0, mix(0.7, 1.0, glow), t);
    }
    let below = clamp(dot(nrm, vec2<f32>(0.25, 0.97)) * 0.5 + 0.5, 0.0, 1.0);
    // Each design keeps its light in a different place: stack under its lower edges, armour in its gaps,
    // soft all round as a wide halo, glass inside the sheet, scanner above and to the left, and round the ribbon's end.
    var under = mix(0.7, 1.0, below);
    if look == 1 { under = mix(0.10, 1.35, smoothstep(0.45, 0.95, below)); }
    if look == 2 { under = mix(0.35, 1.3, smoothstep(4.0, 6.5, depth)); }
    if look == 5 {
        under = mix(0.20, 1.35, smoothstep(0.45, 0.95, 1.0 - below));
        if k == 1 { under = max(0.3, 1.35 * smoothstep(s.x - 430.0, s.x - 330.0, p.x)); }
    }
    if look == 6 { under = mix(0.45, 1.3, ring_near); }
    let out = max(d, 0.0);
    let rim = smoothstep(0.0, 2.5, depth);
    var gap = sc_backdrop(px.position).rgb;
    // A slow breath, one every five seconds (whole breaths in the hour sc.time runs for).
    let breath = 0.5 + 0.5 * sin(sc.time * 1.2566371);
    let power = neon * under * mix(1.25, 1.9, glow) * mix(0.62, 1.0, breath);
    if k != 6 && k != 7 {
        // A dark gap first, then the light laid over it, so the neon also shows on a white view.
        let bright = max(gap.r, max(gap.g, gap.b));
        let day = smoothstep(0.05, 0.5, bright);
        // Glass casts only a soft shadow; the solid plates sit over a dark gap.
        if look == 4 { gap *= 1.0 - 0.30 * exp(-out * 0.35) * rim; } else { gap *= 1.0 - mix(0.60, 0.40, day) * exp(-out * mix(0.12, 0.45, day)) * rim; }
        var haze = 1.1 * exp(-out * 1.3) + mix(0.38, 0.6, glow) * exp(-out * mix(0.22, 0.13, glow));
        if look == 2 {
            // Machinery shows wherever the armour stops: a dark ribbed layer that ends with a hard edge.
            let rib = step(0.42, fract((p.x + p.y * 0.0) / 7.0));
            let pipe = 0.6 + 0.4 * cos((out - 7.0) * 0.9);
            let deck = lin(own * mix(0.16, 0.42, rib * pipe) + vec3<f32>(0.01));
            gap = mix(gap, deck, spot(out, 20.0) * smoothstep(0.0, 1.0, depth));
            // Work lamps: the light comes through between the ribs, in the gaps only.
            haze = (1.5 * exp(-out * 0.6) + 0.75 * exp(-out * 0.13)) * mix(1.0, 0.5, rib);
        }
        // Glass keeps its light inside; only a little leaks out.
        if look == 4 { haze = 0.35 * exp(-out * 0.5) + 0.10 * exp(-out * 0.15); }
        // No tube on the soft shell, only a wide glow on what is behind it.
        if look == 3 { haze = mix(0.8, 0.95, glow) * exp(-out * mix(0.17, 0.13, glow)); }
        haze = clamp(haze * power * mix(1.0, 1.7, day) * rim, 0.0, 1.8);
        gap = gap * (1.0 - min(haze, 1.0)) + tube * haze;
    }
    let tint = own * select(1.0, bar_of(look), k == 6);
    let fill = select(FILL, FILL_DIALOG, k == 3);
    if look == 4 { return vec4<f32>(under_tint(samples(mix(gap, clamp(glass(px, a, own, tube, trim, power), vec3<f32>(0.0), vec3<f32>(1.0)), cover), px.local / sc.scale, whole, k, look, sc.scale), tint, fill), 1.0); }
    return vec4<f32>(under_tint(samples(mix(gap, lin(clamp(c, vec3<f32>(0.0), vec3<f32>(1.0))), cover), px.local / sc.scale, whole, k, look, sc.scale), tint, fill), 1.0);
}
