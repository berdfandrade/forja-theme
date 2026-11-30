// Forja window shadows: Muffin draws window shadows in the compositor from
// MetaShadowFactory presets, which no theme stylesheet can reach. This sets
// a large, soft, downward shadow (macOS style) and restores the old one on disable.
const Meta = imports.gi.Meta;

// Window shadow classes; menus and tooltips keep Muffin's own shadows.
const CLASSES = ["normal", "dialog", "modal_dialog", "utility", "border"];
// [blur radius, y offset, opacity 0-255]
const FOCUSED = [64, 24, 120];
const UNFOCUSED = [40, 14, 70];

let saved = [];

function params([radius, y, opacity]) {
    const p = new Meta.ShadowParams();
    p.radius = radius;
    p.top_fade = -1;
    p.x_offset = 0;
    p.y_offset = y;
    p.opacity = opacity;
    return p;
}

function init() {}

function enable() {
    const factory = Meta.ShadowFactory.get_default();
    saved = [];
    for (const c of CLASSES) {
        for (const focused of [true, false]) {
            saved.push([c, focused, factory.get_params(c, focused)]);
            factory.set_params(c, focused, params(focused ? FOCUSED : UNFOCUSED));
        }
    }
}

function disable() {
    const factory = Meta.ShadowFactory.get_default();
    for (const [c, focused, p] of saved) factory.set_params(c, focused, p);
    saved = [];
}
