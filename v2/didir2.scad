// DiDiR2 robot
// DIrect DrIve Robot 2

// Version 2.2
// since: 2025.12.23 
// last update on: 2026.12.13

// https://github.com/didir2

// Maker: Mihai Oltean
// https://mihaioltean.github.io, mihai.oltean@gmail.com

// License: MIT
//-------------------------------------------------------------------
wheel_internal_radius = 275;
wheel_external_radius = wheel_internal_radius + 40;
wheel_thick = 30;

wheel_motor_radius = 115;
wheel_motor_thick = 60;
wheel_motor_shaft_length = 120;
wheel_motor_shaft_radius = 12;

distance_between_wheels = 480;

arms_angle = 20; // this changes while moving
//-------------------------------------------------------------------
module hub_motor()
{
    color("black")
    cylinder(h = wheel_motor_thick, r = wheel_motor_radius, center = true);
    cylinder(h = wheel_motor_shaft_length, r = wheel_motor_shaft_radius, center = true);
}
//-------------------------------------------------------------------
module wheel()
{
    difference(){
        color("LightSteelBlue")
            cylinder(r = wheel_external_radius, h = wheel_thick, center = true);
        
        cylinder(r = wheel_internal_radius, h = wheel_thick + 2, center = true);
    }
    // spokes
    for (i=[0:20])
    rotate([0, 0, i*18])
        rotate([0, 90, 0])
            cylinder(h = wheel_internal_radius, r = 2);
}
//-------------------------------------------------------------------
module wheel_with_motor()
{
    wheel();
    hub_motor();
}
//-------------------------------------------------------------------
module shaft_with_arms()
{
    color("green")
        cylinder (h = distance_between_wheels, r= 15, center = true);
        
        // arm
    translate([-15, -0, -distance_between_wheels/2 + 40])
        cube([30, 250, 20]);
        
// counter weights        
    translate([0, 230, -distance_between_wheels/2 + 30])
        color("black")
            cylinder (h = 20, r= 75, center = true);
        //arm
    translate([-15, 0, distance_between_wheels/2 - 60])
        cube([30, 250, 20]);
// counter weights        
    translate([0, 230, +distance_between_wheels/2 - 30])
        color("black")
            cylinder (h = 20, r= 75, center = true);
            
// battery
    translate([-50, 15, -100])
        cube([100, 50, 200]);
}
//-------------------------------------------------------------------
module DiDiR2()
{
// one wheel
    translate([0, -distance_between_wheels / 2, 0])
    rotate([90, 0, 0]) 
        wheel_with_motor();
// the other wheel
    translate([0, distance_between_wheels / 2, 0])
        rotate([90, 0, 0])
            wheel_with_motor();
            
// shaft
    rotate([0, arms_angle, 0])
    rotate([-90, 0, 0]) 
        shaft_with_arms();
}
//----------------------------------------------------------------
DiDiR2();

//shaft_with_arms();