tube_rad = 10;
arm_angle = 60;
arm_length = 100;
branch_distance = 50;
branch_thickness = 4;
part_thickness = 6;
filament_diameter = 1.75;
hinge_clearance = 0.2;
hinge_wall = 1.4;
hinge_overhang_angle = 55;
exploded_gap = 18;
preview_stem_angle = 18;

branch_run = branch_distance / 2;
branch_length = branch_run / sin(arm_angle / 2);
branch_rise = branch_run / tan(arm_angle / 2);
stem_length = arm_length - branch_rise;
hinge_center_band = 1.2;

assert(stem_length >= 0, "branch_distance is too large for the current arm_length and arm_angle");


echo(stem_length = stem_length);
echo(branch_length = branch_length);
echo(hinge_feature_height = hinge_feature_height);

module arm_segment_2d(start_point, end_point, radius) {
	hull() {
		translate(start_point) circle(r = radius, $fn = 48);
		translate(end_point) circle(r = radius, $fn = 48);
	}
}

module moving_arm_2d() {
	junction_point = [0, stem_length];
	left_tip = [-branch_run, arm_length];
	right_tip = [branch_run, arm_length];

	union() {
		arm_segment_2d([0, 0], junction_point, branch_thickness);
		arm_segment_2d(junction_point, left_tip, branch_thickness);
		arm_segment_2d(junction_point, right_tip, branch_thickness);
	}
}
moving_arm_2d();

module stem_piece_2d() {
	union() {
		arm_segment_2d([0, 0], [0, stem_length - link_anchor_offset], branch_thickness);
		hull() {
			translate([0, stem_length - link_anchor_offset]) circle(r = branch_thickness, $fn = 48);
			translate([0, stem_length]) circle(r = hinge_pad_radius, $fn = 64);
		}
	}
}

module stem_end_zone_2d() {
	hull() {
		translate([0, stem_length - link_anchor_offset]) circle(r = branch_thickness, $fn = 48);
		translate([0, stem_length]) circle(r = hinge_pad_radius, $fn = 64);
	}
}


module fork_piece_2d() {
	junction_point = [0, stem_length];
	left_tip = [-branch_run, arm_length];
	right_tip = [branch_run, arm_length];

	union() {
		arm_segment_2d(junction_point, left_tip, branch_thickness);
		arm_segment_2d(junction_point, right_tip, branch_thickness);
		hull() {
			translate([0, stem_length + link_anchor_offset]) circle(r = branch_thickness, $fn = 48);
			translate([0, stem_length]) circle(r = hinge_pad_radius, $fn = 64);
		}
	}
}

module fork_socket_zone_2d() {
	hull() {
		translate([0, stem_length + link_anchor_offset]) circle(r = branch_thickness + hinge_socket_clearance, $fn = 48);
		translate([0, stem_length]) circle(r = hinge_pad_radius, $fn = 64);
	}
}