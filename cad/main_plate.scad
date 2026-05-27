use <led_module.scad>;

num_led_modules = 8;
led_module_offset_from_center = 90;

module main_plate() {
    $fn = 32;
    difference() {
         union() {
            cylinder(r = led_module_offset_from_center*1.4, h = 30);
        }
        for (i = [0:num_led_modules-1]) rotate(i*360/num_led_modules) translate([0, led_module_offset_from_center, 16]) rotate(0) led_module_hole();
        cylinder(r = 60, h = 100, center = true);
    }
}
main_plate();