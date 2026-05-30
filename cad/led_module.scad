// Constants

led_module_width = 40.6;
led_module_rad = 27.2;
led_module_circle_offset = 8;
led_module_holes_dist = 33.9;
led_module_holes_rad = 1.4;
led_module_lens_gap = 9;
led_module_lens_holder_holes_dist = 48;
led_module_lens_holder_rad = 39;
leo_module_contacts_offset = 24;

module led_module_screw_holes(holes_dist = led_module_holes_dist, holes_rad = led_module_holes_rad) {
    for (i = [0:4]) rotate(i*90) translate([holes_dist/2, holes_dist/2]) circle(holes_rad);
}

module led_module_contacts(contacts_offset = leo_module_contacts_offset, module_width = led_module_width) {
    for (i = [0:1]) rotate(i*180) translate([contacts_offset,0]) square([8,27], center = true);
    square([module_width,16], center = true);
}

module led_module_footprint(width = led_module_width, rad = led_module_rad, holes_dist = led_module_holes_dist, holes_rad = led_module_holes_rad, circle_offset = led_module_circle_offset, contacts_offset = leo_module_contacts_offset) {
    $fn = 32;
    union() {
        intersection() {
            translate([0, circle_offset]) circle(r = led_module_rad + circle_offset);
            translate([0, -circle_offset]) circle(r = led_module_rad + circle_offset);
            square([led_module_width, led_module_rad * 3], center = true);
        }
        led_module_contacts();
    }
}

module lens_holder_screw_holes(holes_dist = led_module_lens_holder_holes_dist, holes_rad = led_module_holes_rad) {
    for (i = [0:4]) rotate(i*90) translate([holes_dist/2, holes_dist/2]) circle(holes_rad);
}



module led_module_hole() {
    $fn = 32;
    union() {
        linear_extrude(2.1) led_module_footprint();
        linear_extrude(30, center = true) led_module_screw_holes();
        linear_extrude(80, center = true) led_module_contacts();
        translate([0,0, 2]) linear_extrude(30) circle(r = led_module_rad + led_module_circle_offset/2);
        cube([30, 30, 80], center = true);
        translate([0,0, led_module_lens_gap]) {
            linear_extrude(30, center = true) lens_holder_screw_holes();
            linear_extrude(30) circle(r = led_module_lens_holder_rad);
        }
    }
}
// led_module_hole();

module led_module_lens_holder_test_fit() {
    difference() {
        cube([led_module_lens_holder_rad*2+2, led_module_lens_holder_rad*2+2, 3], center = true);
        translate([0,0,1]) linear_extrude(2) lens_holder_screw_holes();
        translate([0,0,1]) linear_extrude(2) circle(r = led_module_lens_holder_rad);
        linear_extrude(2) lens_holder_screw_holes();
    }
}
// led_module_lens_holder_test_fit();


module led_module_test_fit() {
    difference() {
        cylinder(r = led_module_lens_holder_rad-2, h = led_module_lens_gap + 10);
        translate([0,0,2]) led_module_hole();
    }
}
led_module_test_fit();