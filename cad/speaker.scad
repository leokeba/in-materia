speaker_orad = 91;
speaker_irad = 63;
speaker_drad = 63;
speaker_depth = 150;
speaker_board_thickness = 15;

module speaker_board() {
    translate([0, 0, speaker_orad]) rotate([90, 0, 0]) difference() {
        cube([speaker_orad*2, speaker_orad*2, speaker_board_thickness], center = true);
        // translate([0, 0, -1]) cylinder(r = speaker_orad, h = speaker_board_thickness + 3, center = true);
    }
}
speaker_board();

module speaker_board_holes() {
    $fn = 32;
    for (i = [0:1]) {
        rotate(i*180) translate([speaker_orad - 10, 0, 0]) cylinder(r = 5, h = 50, center = true);
    }
}
speaker_board_holes();

module speaker_footprint() {
    $fn = 32;
    difference() {
        cylinder(r = speaker_orad, h = 2);
        cylinder(r = speaker_irad, h = 3, center = true);
        cylinder(r = speaker_drad, h = 3, center = true);
    }
}
// speaker_footprint();