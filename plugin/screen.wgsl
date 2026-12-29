// The 3D view behind each design: 1 a perforated screen, 2 plate seams, 3 nothing (text on it is dark), 4 a plain soft bowl, 5 a thin star-chart grid. Calm in the middle.
// A theme cannot talk to a shader, but the shader sees the theme's text colour. Each theme nudges it by at most three
// steps out of 255: blue modulo 5 is the design, red and green modulo 4 are the colour set. Returns design * 16 + set.
fn code_of() -> i32 {
    let t = max(sc.text.rgb, vec3<f32>(0.0));
    let v = select(1.055 * pow(t, vec3<f32>(0.4166667)) - vec3<f32>(0.055), t * 12.92, t <= vec3<f32>(0.0031308));
    let n = vec3<i32>(round(v * 255.0));
    return ((n.b % 5) + 1) * 16 + (n.r % 4) * 4 + n.g % 4;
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
    return vec4<f32>(0.0, 0.0, 0.0, clamp(edge * select(select(0.45, 0.28, look == 4), 0.0, look == 3) + mark * edge * 0.5 * sc.settings.x, 0.0, 1.0));
}
