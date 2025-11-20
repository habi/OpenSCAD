shelf_width = 50;
shelf_depth = 50;
shelf_thickness = 5;

backrest_thickness = 27.5;
back_depth = backrest_thickness + 2 * shelf_thickness;
back_height = 50;

difference() {
    union() {
        // Main shelf
        cube([shelf_width, shelf_depth, shelf_thickness]);

        // Back mount, to put over backrest of bed
        translate([0, -back_depth, 0])
        difference() {
            cube([shelf_width, back_depth, back_height]);
            #translate([0, shelf_thickness, 0]) cube([shelf_width, backrest_thickness, back_height-shelf_thickness]);
        }
        
        // Fixtures (two positions: left & right)
        left_edge = 0;
        right_edge = shelf_width - shelf_thickness;
        for (t = [left_edge, right_edge]) {
            // Middle to middle knob
            hull() {
                #translate([t, (shelf_depth - shelf_thickness) / 2, 0])
                    cube([shelf_thickness, shelf_thickness, shelf_thickness]);

                #translate([t, -shelf_thickness, (back_height - shelf_thickness)/2])
                    cube([shelf_thickness, shelf_thickness, shelf_thickness]);
            }
            // Frontal to top knob
            hull() {
                #translate([t, shelf_depth - shelf_thickness, 0])
                    cube([shelf_thickness, shelf_thickness, shelf_thickness]);

                #translate([t, -shelf_thickness, back_height - shelf_thickness])
                    cube([shelf_thickness, shelf_thickness, shelf_thickness]);
            }
        }
    }
}
