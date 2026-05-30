use <led_module.scad>;
use <speaker.scad>;

num_led_modules = 8;
led_module_offset_from_center = 90;
speaker_offset_from_center = 120;
center_hole_rad = 58;
board_thickness = 8;
plate_thickness = 12;
m3_insert_rad = 2.05;
corners_length = 190;

module main_plate() {
    $fn = 32;
    difference() {
         union() {
            cylinder(r = led_module_offset_from_center*1.4, h = plate_thickness, $fn = 128);
            linear_extrude(plate_thickness - board_thickness) difference() {
                offset(6) rotate(0) square(corners_length, center = true);
                for (i = [0:3]) rotate(i*90+0) translate([corners_length/2, corners_length/2]) circle(r = 3);
            }
        }
        for (i = [0:num_led_modules-1]) rotate(i*360/num_led_modules+180/num_led_modules) {
            translate([0, led_module_offset_from_center, plate_thickness-9]) rotate(0) led_module_hole();
            rotate(180/num_led_modules) translate([led_module_offset_from_center*1.4 - 5,0]) rotate([0,45]) cube([2,10,30], center = true);
        }
        cylinder(r = center_hole_rad, h = 100, center = true);
        for (i = [0:1]) rotate(i*90) translate([0, speaker_offset_from_center, 0]) {
            speaker_board_holes();
            #translate([0,0,plate_thickness-board_thickness]) rotate([180, 0, 0]) speaker_board();
        }
        for (i=[0:3]) rotate(i*90 + 45) translate([center_hole_rad + 6, 0, 0]) cylinder(r = m3_insert_rad, h = 100, center = true);
    }
}
main_plate();