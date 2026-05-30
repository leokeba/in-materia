tower_max_height = 200;
pillar_width = 20;
pillar_thickness = 8;
screw_hole_rad = 1.7;
screw_head_rad = 3.5;
screw_head_height = screw_head_rad - screw_hole_rad;

module tower_arm() {
    difference() {
        union() {
            translate([0,0,pillar_thickness/2]) {
                cube([tower_max_height+pillar_width, pillar_width, pillar_thickness], center = true);
                translate([tower_max_height/2+pillar_width/2,0,pillar_width/2-pillar_thickness/2]) cube([pillar_thickness, pillar_width, pillar_width], center = true);
            }
        }
        hull() for (i = [-1,1]) translate([i*tower_max_height/2, 0, 0]) {
            cylinder(r = screw_hole_rad, h = screw_head_height*3, center = true);
        }
        hull() for (i = [-1,1]) translate([i*tower_max_height/2-3, 0, 0]) {
            translate([0,0,screw_head_height]) cylinder(r1 = pillar_width/3, r2 = pillar_width/2, h = pillar_thickness);
        }

        translate([tower_max_height/2+pillar_width/2,0,pillar_width/2-pillar_thickness/2]) rotate([0,-90,0]) cylinder(r1 = pillar_thickness/2, r2 = pillar_thickness/2, h = pillar_width);
    }
}
tower_arm();