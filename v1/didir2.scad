// DiDiR2 robot
// Direct Drive Robot 2
// github.com/didir2
// Author: Mihai Oltean
// https://mihaioltean.github.io, mihai.oltean@gmail.com
// License: MIT
//-------------------------------------------------------------------
wheel_radius = 250;
wheel_internal_radius = 230;
wheel_thick = 30;

wheel_motor_radius = 125;
wheel_motor_thick = 60;
wheel_motor_shaft_length = 100;
wheel_motor_shaft_radius = 12;

distance_between_wheels = 580;
distance_to_arm_motor1 = distance_between_wheels / 2 - 50; 
distance_between_arm_motors = 100;

arm1_length = 440;
arm2_length = 300;

arm1_angle = 0;
arm2_angle = 0;
//-------------------------------------------------------------------
module arm(length, width1, width2, wall_thick)
{
    //cube([length, thick, width1, width2]);
    difference(){
        cube([length, width1, width2]);
        translate ([-1, wall_thick, wall_thick]) cube ([length + 2, width1 - wall_thick, width2 - wall_thick] + [0, 1, 1]);
    }
}
//-------------------------------------------------------------------
module motor_600W()
{
    color("grey")
    difference(){
        cylinder(h = 34, r = 215.5/2.0, center = true);
        translate ([0,0,-1]) 
            cylinder(h = 34 + 2, r = 85/2.0, center = true);
    }
}
//-------------------------------------------------------------------
module motor_JD_power_DCH_11026J()
{
    color("black")
    difference(){
        cylinder(h = 26, r = 110/2, center = true);
        translate ([0, 0, -1])
            cylinder(h = 26 + 2, r = 36/2, center = true);
    }
}
//-------------------------------------------------------------------
module motor_hub()
{
    color("black")
    cylinder(h = wheel_motor_thick, r = wheel_motor_radius, center = true);
    cylinder(h = wheel_motor_shaft_length, r = wheel_motor_shaft_radius, center = true);
}
//-------------------------------------------------------------------
module wheel()
{
    difference(){
        color("LightSteelBlue") cylinder(r = wheel_radius, h = wheel_thick, center = true);
        cylinder(r = wheel_internal_radius, h = wheel_thick + 2, center = true);
    }
}
//-------------------------------------------------------------------
module wheel_with_motor()
{
    wheel();
    motor_hub();
}
//-------------------------------------------------------------------
module tusca_arm()
{
// arm' motor 1
    motor_600W();        
    // arm1
     translate([0, 0, 34 / 2]){
        rotate([0, 0, arm1_angle]){
            translate([0, 20, 0])
            rotate([90, 0, 0])
                //cube([arm1_length, 3, 40])
                arm(arm1_length, 10, 40, 3);
            ;
        }
     }
     
// wrist motor
    rotate([0, 0, arm1_angle]){
        translate([arm1_length, 0, 3]){
            color("gray") 
                motor_JD_power_DCH_11026J()
                ;
// arm, 2nd segment
        translate([0, 0, -26/2])
            rotate([0, 0, arm2_angle])
                translate([0, -15, 0])
                rotate([-90, 0, 0])
                    //cube([arm2_length, 3, 40])
                    arm(arm2_length, 10, 30, 2);
                    ;
            }
    }

/*            
// arm1
     translate([0, -0, 34 / 2 + 3]){
        rotate([0, 0, arm1_angle]){
            translate([0, -20, 0])
            rotate([-90, 0, 0])
                cube([arm1_length, 3, 40])
            ;
// wrist motor
            translate([cos(arm1_angle)* arm1_length, sin(arm1_angle)* arm1_length, -arm_bone_thick_radius]){
                color("gray") motor_JD_power_DCH_11026J();
// arm, 2nd segment
                translate([0, -20, -26/2])
                    rotate([0, 0, arm2_angle])
                        rotate([-90, 0, 0])
                            cube([arm2_length, 3, 40])
                        ;
            }
        }
    }
*/    
   /* 
// arm2
     
     translate([0, 0, distance_between_arm_motors - wheel_motor_thick / 2]){
        rotate([0, 0, arm_angle_between_arms]){
            rotate([-90, 0, 0])
                translate([0, 0, arm_bone_thick_radius])
                    cylinder(h = arm_length, r = arm_bone_thick_radius);
         }
// arm2, 2nd segment

          translate([-arm_length * sin(arm_angle_between_arms), arm_length * cos(arm_angle_between_arms), 0])
            rotate([-90, 0, 0])
                translate([0, 0, arm_bone_thick_radius])
                  cylinder(h = arm_length, r = arm_bone_thick_radius);
                  
          translate([-arm_length * sin(arm_angle_between_arms), arm_length * cos(arm_angle_between_arms), -arm_bone_thick_radius])
            color("gray") cylinder(h = 40, r = 30);
     }
     */
     //  final wrist in the front
     /*
     translate([0, arm1_length, wheel_motor_thick / 2-arm_bone_thick_radius - 40])
        translate([-arm2_length * sin(arm_angle_between_arms), arm2_length * cos(arm_angle_between_arms), 0])
     color("gray") cylinder(h = 80, r = 30);
     */
}
//-------------------------------------------------------------------
module tusca()
{
// one wheel
    rotate([90, 0, 0]) 
        wheel_with_motor();
        // the other wheel
    translate([0, distance_between_wheels, 0])
        rotate([90, 0, 0])
            wheel_with_motor();
    // shaft
    rotate([-90, 0, 0]) 
        cylinder (h = distance_between_wheels, r= 15);
                
    translate([0, distance_to_arm_motor1, 0])
            rotate([-90, 0, 0])
            rotate([0, 0, arm2_angle])
                tusca_arm()
                ;
}
//----------------------------------------------------------------
//tusca();

tusca_arm();

//balance_motor();

//arm(length = 1000, width1 = 40, width2 = 10, wall_thick = 3);