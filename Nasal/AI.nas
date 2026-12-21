#   A-U-D-S
#   AI Uav Dogfighter / Friendly Datalink Point Bomber (sorta)
# -----------------------------------------------------------------------> 
#   All Code Designed, Written, and Tested by Phoenix And Uapilot        > 
# ----------------------------------------------------------------------->
#   Controls the plane to follow, attack, or formate with an MP player
#   Listens, Detects and responds to incoming missiles
#    
#
#
#    ▀▀█▀▀ ▒█░▒█ ▀█▀ ▒█▀▀▀█ 　 ▒█▀▄▀█ ▒█░▒█ ▒█▀▀▀█ ▀▀█▀▀ 　 ▒█▀▀█ ▒█▀▀▀ ▒█▀▄▀█ ░█▀▀█ ▀█▀ ▒█▄░▒█ 
#    ░▒█░░ ▒█▀▀█ ▒█░ ░▀▀▀▄▄ 　 ▒█▒█▒█ ▒█░▒█ ░▀▀▀▄▄ ░▒█░░ 　 ▒█▄▄▀ ▒█▀▀▀ ▒█▒█▒█ ▒█▄▄█ ▒█░ ▒█▒█▒█ 
#    ░▒█░░ ▒█░▒█ ▄█▄ ▒█▄▄▄█ 　 ▒█░░▒█ ░▀▄▄▀ ▒█▄▄▄█ ░▒█░░ 　 ▒█░▒█ ▒█▄▄▄ ▒█░░▒█ ▒█░▒█ ▄█▄ ▒█░░▀█ 
#    
#    ▒█▀▀█ ▒█░░░ ░█▀▀█ ▒█▀▀▀█ ▒█▀▀▀█ ▀█▀ ▒█▀▀▀ ▀█▀ ▒█▀▀▀ ▒█▀▀▄ 
#    ▒█░░░ ▒█░░░ ▒█▄▄█ ░▀▀▀▄▄ ░▀▀▀▄▄ ▒█░ ▒█▀▀▀ ▒█░ ▒█▀▀▀ ▒█░▒█ 
#    ▒█▄▄█ ▒█▄▄█ ▒█░▒█ ▒█▄▄▄█ ▒█▄▄▄█ ▄█▄ ▒█░░░ ▄█▄ ▒█▄▄▄ ▒█▄▄▀

# If you have come across this file by any means or ways of the following:
# Communication, Stealing, Accidentle acquasition, etc 
# YOU MUST DISCARD THIS FILE ASAP

# To Use:
# You need an Autopilot that can turn the heading, altitude VERY quickly. (Thats a super manuverable autopilot)
# Chaning from heading 0 to heading 180 should take under 5-2 seconds if you want optimal dogfighting performance
# Then you'll need drone.nas, a file that lets you control the planes features and autopilot remotely via MPChat, or any other method. Make it Secure
# Also make sure you have the weapons setup correctly so that attack() can shoot missiles
# Misc.nas is nessory, (For the missiles too)

# Also make sure controls/AI/TGTCALLSIGN is defined (its case sensitive)

# Limitations:
# This can track up to 18 Pilots. If you want more simply make more variables and implement them into the search and follow function
# The update speed of the MP properties are a bit slow

setprop("controls/ai/lagbehind", 0);  # Formation Lag in NM
setprop("controls/AI/usehdgclose", 0); # Formation Close engagment mode



# New heavy bomber mode
# the bomber will stay far away at an airport, up high. then when it attacks itll go high up to bomb them


# Ideas: Make damage on by default -- Done
# Make Missiles add on by default -- Done see launcher.nas
# Make range be automatically at 160 # Inprogress

var missile_deg = 0; 
var active = 0; # if an active missile has been detected in the last minuet
var mslrun = 0;
var lastapspeed = 0;

# Small functions for timers
var start = func(){
timer_search.start();
}
var startbomb = func(){
timer_bomb.start();
}
var stop = func(){
timer_search.stop();
}
var stopbomb = func(){
timer_bomb.stop();
}
var bombbay = func(){
timer_bombbay.start();
}


var search = func(){
var cs = getprop("controls/AI/TGTCALLSIGN");
# cs is the input callsign to search for. 
# ex if i wanted to search for the id of callsign uapilot
# i would call aitrack.search();
# and make sure your tgt callsign is in controls/AI/TGTCALLSIGN


 var mp0 = getprop("/ai/models/multiplayer[0]/callsign");
 var mp1 = getprop("/ai/models/multiplayer[1]/callsign");
 var mp2 = getprop("/ai/models/multiplayer[2]/callsign");
 var mp3 = getprop("/ai/models/multiplayer[3]/callsign");
 var mp4 = getprop("/ai/models/multiplayer[4]/callsign");
 var mp5 = getprop("/ai/models/multiplayer[5]/callsign");
 var mp6 = getprop("/ai/models/multiplayer[6]/callsign");
 var mp7 = getprop("/ai/models/multiplayer[7]/callsign");
 var mp8 = getprop("/ai/models/multiplayer[8]/callsign");
 var mp9 = getprop("/ai/models/multiplayer[9]/callsign");
var mp10 = getprop("/ai/models/multiplayer[10]/callsign");
var mp11 = getprop("/ai/models/multiplayer[11]/callsign");
var mp12 = getprop("/ai/models/multiplayer[12]/callsign");
var mp13 = getprop("/ai/models/multiplayer[13]/callsign");
var mp14 = getprop("/ai/models/multiplayer[14]/callsign");
var mp15 = getprop("/ai/models/multiplayer[15]/callsign");
var mp16 = getprop("/ai/models/multiplayer[16]/callsign");
var mp17 = getprop("/ai/models/multiplayer[17]/callsign");
var mp18 = getprop("/ai/models/multiplayer[18]/callsign");
var tracked = 0;

    if(mp0 == cs) # instrumentation/radar2/targets/multiplayer[0]/display is true
    {
        print("I see someone! on mp0");
        var tracked = 0;
        track(tracked);

    }

 else if(mp1 == cs)
    {
        print("I see someone! On mp1");
        var tracked = 1;
        track(tracked);

    }

       else if(mp2 == cs)
    {
        print("I see someone! On mp2");
        var tracked = 2;
track(tracked);

    }

       else if(mp3 == cs)
    {
        print("I see someone! On mp3");
        var tracked = 3;
track(tracked);

    }

       else if(mp4 == cs)
    {
        print("I see someone!"); # lol too much work to make it say mp4~18 
        var tracked = 4;
track(tracked);

    }

       else if(mp5 == cs)
    {
        print("I see someone!");
        var tracked = 5;
track(tracked);

    }

       else if(mp6 == cs)
    {
        print("I see someone!");
        var tracked = 6;
track(tracked);

    }

       else if(mp7 == cs)
    {
        print("I see someone!");
        var tracked = 7;
track(tracked);

    }

       else if(mp8 == cs)
    {
        print("I see someone!");
        var tracked = 8;
track(tracked);

    }

       else if(mp9 == cs)
    {
        print("I see someone!");
        var tracked = 9;
track(tracked);

    }

       else if(mp10 == cs)
    {
        print("I see someone!");
        var tracked = 10;
track(tracked);

    }

       else if(mp11 == cs)
    {
        print("I see someone!");
        var tracked = 11;
track(tracked);

    }

       else if(mp12 == cs)
    {
        print("I see someone!");
        var tracked = 12;
track(tracked);

    }

       else if(mp13 == cs)
    {
        print("I see someone!");
        var tracked = 13;
track(tracked);

    }

       else if(mp14 == cs)
    {
        print("I see someone!");
        var tracked = 14;
track(tracked);

    }

       else if(mp15 == cs)
    {
        print("I see someone!");
        var tracked = 15;
track(tracked);

    }

       else if(mp16 == cs)
    {
        print("I see someone!");
        var tracked = 16;
track(tracked);

    }

       else if(mp17 == cs)
    {
        print("I see someone!");
        var tracked = 17;
track(tracked);

    }

       else if(mp18 == cs)
    {
        print("I see someone!");
        var tracked = 18;
track(tracked);

    }




else {
  print("Callsign dose not exist. or there are more than 18 multiplayers!");
   }
}



# Semi-active missile search (Sams and Fox 1s)
var search2 = func(){
var cs = getprop("payload/armament/MAW-semiactive-callsign");
# cs is the input callsign to search for.
# eg. if i wanted to search for the id of callsign uapilot
# i would call aitrack.search();
# and make sure your tgt callsign is in controls/AI/TGTCALLSIGN
 var mp0 = getprop("/ai/models/multiplayer[0]/callsign");
 var mp1 = getprop("/ai/models/multiplayer[1]/callsign");
 var mp2 = getprop("/ai/models/multiplayer[2]/callsign");
 var mp3 = getprop("/ai/models/multiplayer[3]/callsign");
 var mp4 = getprop("/ai/models/multiplayer[4]/callsign");
 var mp5 = getprop("/ai/models/multiplayer[5]/callsign");
 var mp6 = getprop("/ai/models/multiplayer[6]/callsign");
 var mp7 = getprop("/ai/models/multiplayer[7]/callsign");
 var mp8 = getprop("/ai/models/multiplayer[8]/callsign");
 var mp9 = getprop("/ai/models/multiplayer[9]/callsign");
var mp10 = getprop("/ai/models/multiplayer[10]/callsign");
var mp11 = getprop("/ai/models/multiplayer[11]/callsign");
var mp12 = getprop("/ai/models/multiplayer[12]/callsign");
var mp13 = getprop("/ai/models/multiplayer[13]/callsign");
var mp14 = getprop("/ai/models/multiplayer[14]/callsign");
var mp15 = getprop("/ai/models/multiplayer[15]/callsign");
var mp16 = getprop("/ai/models/multiplayer[16]/callsign");
var mp17 = getprop("/ai/models/multiplayer[17]/callsign");
var mp18 = getprop("/ai/models/multiplayer[18]/callsign");
var tracked = 0;

    if(mp0 == cs) # instrumentation/radar2/targets/multiplayer[0]/display is true
    {
        print("I see someone! on mp0");
        var tracked = 0;
        evadesemi(tracked);

    }

 else if(mp1 == cs)
    {
        print("I see someone! On mp1");
        var tracked = 1;
        evadesemi(tracked);

    }

       else if(mp2 == cs)
    {
        print("I see someone! On mp2");
        var tracked = 2;
evadesemi(tracked);

    }

       else if(mp3 == cs)
    {
        print("I see someone! On mp3");
        var tracked = 3;
evadesemi(tracked);

    }

       else if(mp4 == cs)
    {
        print("I see someone!"); # lol too much work to make it say mp4~18 
        var tracked = 4;
evadesemi(tracked);

    }

       else if(mp5 == cs)
    {
        print("I see someone!");
        var tracked = 5;
evadesemi(tracked);

    }

       else if(mp6 == cs)
    {
        print("I see someone!");
        var tracked = 6;
evadesemi(tracked);

    }

       else if(mp7 == cs)
    {
        print("I see someone!");
        var tracked = 7;
evadesemi(tracked);

    }

       else if(mp8 == cs)
    {
        print("I see someone!");
        var tracked = 8;
evadesemi(tracked);

    }

       else if(mp9 == cs)
    {
        print("I see someone!");
        var tracked = 9;
evadesemi(tracked);

    }

       else if(mp10 == cs)
    {
        print("I see someone!");
        var tracked = 10;
evadesemi(tracked);

    }

       else if(mp11 == cs)
    {
        print("I see someone!");
        var tracked = 11;
evadesemi(tracked);

    }

       else if(mp12 == cs)
    {
        print("I see someone!");
        var tracked = 12;
evadesemi(tracked);

    }

       else if(mp13 == cs)
    {
        print("I see someone!");
        var tracked = 13;
evadesemi(tracked);

    }

       else if(mp14 == cs)
    {
        print("I see someone!");
        var tracked = 14;
evadesemi(tracked);

    }

       else if(mp15 == cs)
    {
        print("I see someone!");
        var tracked = 15;
evadesemi(tracked);

    }

       else if(mp16 == cs)
    {
        print("I see someone!");
        var tracked = 16;
evadesemi(tracked);

    }

       else if(mp17 == cs)
    {
        print("I see someone!");
        var tracked = 17;
evadesemi(tracked);

    }

       else if(mp18 == cs)
    {
        print("I see someone!");
        var tracked = 18;
evadesemi(tracked);

    }




else {
  print("Callsign dose not exist. or there are more than 18 multi players!");


   }
}


# Fast Deploying flares

var flares = func{
    damage.flare_released();
	var flarerand = rand();
  # every time these numbers change. the shooter runs chaff flare probability 
  # so if we change them really fast that will be good
    setprop("/rotors/main/blade[3]/flap-deg", flarerand);  #flarerand
    setprop("/rotors/main/blade[3]/position-deg", flarerand);
settimer(func   {
  setprop("/rotors/main/blade[3]/flap-deg", 0);
    setprop("/rotors/main/blade[3]/position-deg", 0);
    #props.globals.getNode("/rotors/main/blade[3]/flap-deg").setValue(0);
    #props.globals.getNode("/rotors/main/blade[3]/position-deg").setValue(0);
                },0.1); # this may be the key to our speed
}


# MP Tracking/Following/Formating/Dogfighting/Attacking All in one function!

var track = func(mpid){


        # FIRST!!! Check for Missiles before doing anything else

    if (getprop("payload/armament/MAW-active")){
        print("Active Missile Detected!!");
        timer_flare.start();                                # start flaring
        evadeactive();                                      # Turn the other way
        active = 1;                                         # Enable active missile. Wait X seconds then check for missiles again
        return 0; # Dont proceed to the bottom!
    } elsif (getprop("payload/armament/MAW-semiactive")){

        #TODO: evadesemi mostlikely has bugs.
        print("Missile Detected!! (Semi Active)");
        # Damage.nas dosent spit heading for Semi actives. it spits out a callsign.
        # Small problem, so we will take a little extra time figuring out the heading of our threat. then well react to it with evadesemi();
        search2(); # leads to evadesemi();                      
        timer_flare.start();
        return 0; # Dont proceed to the bottom
    }
    if (active == 1) {
        return 0;
    }

        # What to do if theres no missiles ----------------------------------------------

        timer_flare.stop(); # No missiles stop the flares
        # We have MP information. lets follow it
    print(mpid);
    print(getprop("ai/models/multiplayer[" ~ mpid ~ "]/callsign")); # We found our threat



# Formation stuff (JSBsim only atm)

    if (getprop("controls/AI/formationmode") == 1) {
        setprop("/autopilot/settings/target-agl-ft",getprop("/ai/models/multiplayer[" ~ mpid ~ "]/position/altitude-ft"));
    
        # Formation speed control
    
        var thespeed = getprop("/ai/models/multiplayer[" ~ mpid ~ "]/velocities/airspeed-kt");
        if (thespeed == nil){
            print("nil");
            var thespeed = getprop("/ai/models/multiplayer[" ~ mpid ~ "]/velocities/true-airspeed-kt");
            setprop("/autopilot/locks/speed","speed-with-throttle2");
        } else{
            print("not nil");
            setprop("/autopilot/locks/speed","speed-with-throttle");
        }
        var range = getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/range-nm");
        var lag = getprop("controls/AI/lagbehind");
        # Heading

        if (getprop("controls/AI/usehdgclose") == 1) {
            if (range < 0.4 + lag) {
                    setprop("/autopilot/locks/heading","true-heading-hold");
            setprop("/autopilot/settings/true-heading-deg",getprop("/ai/models/multiplayer[" ~ mpid ~ "]/orientation/true-heading-deg"));
            }
             if (range > 0.4 + lag) {
                    setprop("/autopilot/locks/heading","dg-heading-hold");
            setprop("/autopilot/settings/heading-bug-deg",getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/bearing-deg"));
            }                   
        if (range < 100 + lag) {
            setprop("/autopilot/settings/target-speed-kt",700+thespeed);
        }
        if (range < 30 + lag) {
        setprop("/autopilot/settings/target-speed-kt",500+thespeed);
        }
        if (range < 20 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 500);
        }
        if (range < 10 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 200);
        }
        if (range < 5 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 200);
        }
        if (range < 3 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 100);
        }
        if (range < 1 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 100);
        }
        if (range < 0.53 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 80);
        }
        if (range < 0.33 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 40);
        }
        if (range < 0.20 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 17); # slow down 25 will work here but a tad bit too fast!

        }
        if (range < 0.13 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed - 40); # slow down too close
        }
        } else{ 
                    setprop("/autopilot/locks/heading","dg-heading-hold");
            setprop("/autopilot/settings/heading-bug-deg",getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/bearing-deg"));
  if (range < 100 + lag) {
            setprop("/autopilot/settings/target-speed-kt",700+thespeed);
        }
        if (range < 30 + lag) {
        setprop("/autopilot/settings/target-speed-kt",500+thespeed);
        }
        if (range < 20 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 500);
        }
        if (range < 10 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 200);
        }
        if (range < 5 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 200);
        }
        if (range < 3 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 100);
        }
        if (range < 1 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 100);
        }
        if (range < 0.53 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 70);
        }
        if (range < 0.33 + lag) {
                setprop("/autopilot/settings/target-speed-kt", thespeed + 10);
        }
        if (range < 0.28 + lag) {
                setprop("/autopilot/settings/target-speed-kt", 0); # slow down

        }
        if (range < 0.17 + lag) {
                setprop("/autopilot/settings/target-speed-kt", 0); # slow down
        }
        }
    
        #setprop("/autopilot/settings/target-speed-kt", );
      
    } else {
        var bomber = 0;
        if (bomber == 0) {
            #
            # Dogfight Controller
            #
            # Dogfight altitude control
        # we will allways be a few hundred feet above the target to make has allways have a little more potentional energy then our opponent.
        # Also so that we dont crash if they fly too low trying to cheat the system
        setprop("/autopilot/settings/target-agl-ft",getprop("/ai/models/multiplayer[" ~ mpid ~ "]/position/altitude-ft") + 400);
        
            # Dogfight heading control
            # HIGH-G advanced manuvering
            if (getprop("/orientation/roll-deg") < -80 or getprop("/orientation/roll-deg") > 80) { # The AP is banking the plane hard for a sharp turn!
                print("Banking hard!");
                var sharpturn = 0;
                # will calculate if a high g turn is reasonable here
                # if were too close no high G
                # if were too close but not facing the target severly we high G
                # if we are far we high g
                # Heading calculator from attack script
                    var range = getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/range-nm");
     #              if (range > 0) {
     #              var bandithdg = getprop("/orientation/heading-deg");                               # Make that 10 13, Longer ranges is harder to get accurate
     #              var bandithdg1 = getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/bearing-deg") - 13;  # Large window to disable it
     #              var bandithdg2 = getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/bearing-deg") + 13;
     #          if(bandithdg > bandithdg1) { # Not Too Far right  as soon as bandit appears in this azimuth itll act
     #          print("Pointing at target 1/2");
     #          if(bandithdg < bandithdg2){ # Not Too Far Left
     #          print("Pointing at target 2/2");
     #          #No High-G -- Facing target
     #              print("Sharpturn: " ~ sharpturn ~ "");
     #              sharpturn = 1; # HIGH-G
     #              } else{
     #              sharpturn = 1; # HIGH-G
     #              }
     #          } else{
     #              sharpturn = 1; # HIGH-G
     #          }
     #              }
                    sharpturn = 1;
                if (sharpturn == 1){
                    setprop("/autopilot/locks/altitude", ""); # Free up elevator control
                    setprop("/controls/flight/elevator", -1); # Pull up
                    # Disable AP for Altitude and pull a high G turn
                }

            } else {
                # Plane is level, Maybe pointing towards the target? Lol
                setprop("/autopilot/locks/altitude", "agl-hold");
            }

            setprop("/autopilot/settings/heading-bug-deg",getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/bearing-deg")); # Simple as that really
        } else {
            print("Bomber!");
            setprop("/autopilot/settings/heading-bug-deg",getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/bearing-deg")); # Simple as that really
        }

    

    }
    
    # If attack = 1. call attack(mpid); else dont attack
    if (getprop("controls/AI/attack") == 1){
        # Attack enabled
        Attack(mpid);
    }
}

var mslcheck = func() {
    print("Checking status of our threat");
    # Detect after some time if that active missile is still on to us!
    lastapspeed = 700;
    if (getprop("payload/armament/MAW-active")) {
        mslrun = 1;
        print("Missile still on us!");
        active = 1;
    } else {
        print("Missile most likely gone by now good");
        timer_mslcheck.stop();
        active = 0;
        mslrun = 0;
                setprop("/autopilot/settings/target-speed-kt", lastapspeed);
    }
}


    #
    #   Missile Evasion
    #

# Find the opposite bearing of the missile.
# maintain deafult dogfight speed until we are at the opposite bearing
# Then go full speed
# Idea / TODO: Altitude control here?
# We go low AGL Hold 600

var evadeactive = func(){
    var opposite = 0;
    print("active homing missile apon UAV! evading it!");

    if (getprop("payload/armament/MAW-bearing") == 0) {
        opposite == 180;
    }   elsif (getprop("payload/armament/MAW-bearing") > 0) {
        opposite = getprop("payload/armament/MAW-bearing") - 180;
        print(opposite);
    }   else {
        opposite = getprop("payload/armament/MAW-bearing") + 180;
        print(opposite);
    }
    setprop("/autopilot/settings/heading-bug-deg", opposite);

    # Check to see if were in the right spot before we go very fast
    if (opposite > 0) {
    var bandithdg = getprop("/orientation/heading-deg");                               
    var bandithdg1 = opposite - 13;  # Set this if you want to the UAV to accel at different deviation from the escape bearing
    var bandithdg2 = opposite + 13;

    if(bandithdg > bandithdg1) {
        print("Evade Heading 1/2");
        if(bandithdg < bandithdg2){
            print("Evade Heading 2/2");
        # Where in the heading window of our evasion course
        setprop("/autopilot/settings/target-speed-kt", 1300); # We go fast
        }

    } else {
        print("not there yet");
    }

} else {
print("Opposite is less than zero!");
var opposite2 = oppfunc(getprop("/orientation/heading-deg"));
    var opposite3 = oppfunc(opposite);
    var bandithdg = opposite2;                               
    var bandithdg1 = opposite3 - 13;  # Set this if you want to the UAV to accel at different deviation from the escape bearing
    var bandithdg2 = opposite3 + 13;

    if(bandithdg > bandithdg1) {
        print("Evade Heading 1/2");
        if(bandithdg < bandithdg2){
            print("Evade Heading 2/2");
        # Where in the heading window of our evasion course
        setprop("/autopilot/settings/target-speed-kt", 1300); # We go FAST AS FUCK!!!
            }   
        }
    }
    if (mslrun == 0) {
    timer_mslcheck.start();
    }
}

# needs revamp
var evadesemi = func(mpid){
    var opposite = 0;
    print(mpid);
    print(getprop("ai/models/multiplayer[" ~ mpid ~ "]/callsign")); # We found our threat

    if (getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/bearing-deg") == 0) {
        opposite == 180;
    }   elsif (getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/bearing-deg") > 0) {
        opposite = getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/bearing-deg") - 180;
    }   else {
        opposite = getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/bearing-deg") + 180
    }
  #  opposite = math.abs(opposite);
    setprop("/autopilot/settings/heading-bug-deg", opposite);
}

var oppfunc = func(heading) {
    var opposite = 0;
    if (heading == 0) {
        opposite == 180;
    }   elsif (heading > 0) {
        opposite = heading - 180;
    }   else {
        opposite = heading + 180
    }
    print(opposite);
return opposite;
}

# Debug
var evadetest = func(angle){
    var opposite = 0;
    print("active homing missile apon UAV! evading it!");

    if (angle == 0) {
        opposite == 180;
    }   elsif (angle > 0) {
        opposite = angle - 180;
        print(opposite);
    }   else {
        opposite = angle + 180;
        print(opposite);
    }
    # Not good. so no ABS the AP can take -heading its ok
    opposite = math.abs(opposite);
    print("Abs");
    print(opposite);
    #setprop("/autopilot/settings/heading-bug-deg", opposite);
    #setprop("/autopilot/settings/target-speed-kt", 750); # speaks for itself
}

# Hopefully these lines of code dont have to defend this UAV. 
# Hopefully. hehe.....


# Radar Spammer

var radarsearch = func(){
         radar.next_Target_Index();
         setprop("controls/AI/rdrcallsign", radar.tgts_list[radar.Target_Index].Callsign.getValue());
}


# Now for some real power
# Attack Controller

var Attack = func(mpid){
    print("Attack armed");
    var distance = getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/range-nm");
    if (distance < 38) {
          # distance is less than 30nm lets allow us to attack
          # This depends on the missiles we are using. If were 10 degress +- away from dead center of the bandit, shoot.
    var bandithdg = getprop("/orientation/heading-deg");                               # Make that 10 13, Longer ranges is harder to get accurate
    var bandithdg1 = getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/bearing-deg") - 13;  # Set this if you want to the UAV to shoot at different angles
    var bandithdg2 = getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/bearing-deg") + 13;
          # print(getprop("ai/models/multiplayer[" ~ mpid ~ "]/callsign")); # We found our threat
    if(bandithdg > bandithdg1) {
        print("Attack Complies 1/2");
        if(bandithdg < bandithdg2){
            print("Attack Complies 2/2");
        # Where in the heading window of our selected target
        # Lets spam radar change target until the radar target = The target we want dead
         radar_timer.start(); # Rapidly scan the radar for our threat
          var rdrtgt = getprop("controls/AI/rdrcallsign");
         if (rdrtgt == getprop("controls/AI/TGTCALLSIGN")) {
            # Hell yeah! we found him! Lets kill him!
            shoot(mpid);
            radar_timer.stop()
            }
        }
    } else{
        print("Bandit Not withen Heading");
        radar_timer.stop();
        # How to get the next locked radar target: radar.tgts_list[radar.Target_Index].Callsign.getValue()
        }
    } 
}


var shoot = func(mpid,customweapon=0,wep="none"){
          # We found our target lets fire a missile depending on range
                var range = getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/range-nm");
                if (range > 3){
                print("Long Range!");
                if (customweapon != 0){
                setprop("/controls/armament/selected-weapon", wep);    
                } else {
                setprop("/controls/armament/selected-weapon", "Aim-120");
                }

                m2000_load.SelectNextPylon();
                var pylon = getprop("/controls/armament/missile/current-pylon");
                m2000_load.dropMissile(pylon);
                print("Should fire Missile");
                } 
                if (customweapon == 0){
                setprop("/sim/multiplay/chat", "UAV Fireing Missile");
                setprop("controls/AI/attack", 0); # One missile at a time
                timer_attack.start();
                setprop("controls/AI/rdrcallsign","None");
                }
}

var bombinprogress = 0;
var dropbomb = func(lat,lon,alt,wep="none"){
    if (bombinprogress == 0) {
                # We found our target lets fire a missile depending on range
    screen.log.write("Set Coords to the Current Weapon(s)!");   
    setprop("controls/radar/weaponcoords", 1);
    setprop("controls/radar/gpslock/lat", lat); 
    setprop("controls/radar/gpslock/lon", lon); 
    setprop("controls/radar/gpslock/alt", alt); 
    radar.RangeSelected.setValue(0);
    # Locked on coordnites
                print("Long Range!");
                setprop("/controls/armament/selected-weapon", wep);    
                m2000_load.SelectNextPylon();
                var pylon = getprop("/controls/armament/missile/current-pylon");
                m2000_load.dropMissile(pylon);
                bombinprogress = 0;
                print("Should fire Missile");
    } else {
        screen.log.write("a bomb is already falling!");
    }

}


var attackreset = func {
    setprop("controls/AI/attack", 1);
}


# Manual remote control
var setfltprop = func(prop1,prop2,prop3,prop4) {
setprop("controls/AI/elevator", getprop(prop1));
setprop("controls/AI/aileron", prop2);
setprop("controls/AI/rudder", prop3);
setprop("controls/AI/throttle", prop4);
}

var smallsearch = func(cs=nil) {
  var list = props.globals.getNode("/ai/models").getChildren("multiplayer");
  var total = size(list);
  var mpid = 0;
  for(var i = 0; i < total; i += 1) {
      if (cs != nil) {
      # were searching for someone...
      if (getprop("ai/models/multiplayer[" ~ i ~ "]/callsign") == cs) {
          # we have our number
          print(mpid);
          mpid = i;
          #track(mpid,0); # run the flare detection/RND on this Multiplayer property
          return mpid; # Bam!
          
     }
      var callsign = list[i].getNode("callsign").getValue();
     }
   }
}


var coord = func(nocheck=0) {
    var callsign = getprop("controls/drone/landcs");
    var coord = geo.Coord.new();
    var gndelev = alt*FT2M;
    print("coord: lat:" ~ lat);
    print("coord: lon:" ~ lon);
    print("coord: alt:" ~ alt);
    if (nocheck == 0) {
    coord.set_latlon(lat, lon, alt);
    setprop("controls/AI/main/lat",lat);
    setprop("controls/AI/main/lon",lon);
    setprop("controls/AI/main/alt",alt);
    } else {
        if (gndelev <= 0) {
        gndelev = geo.elevation(lat, lon);
       if (gndelev != nil){
            print("gndelev: " ~ gndelev);
        }
       if (gndelev == nil){
            # oh no
            gndelev = 0;
        }
    }
    print(gndelev);
    coord.set_latlon(lat, lon, gndelev);
    setprop("controls/AI/main/lat",lat);
    setprop("controls/AI/main/lon",lon);
    setprop("controls/AI/main/alt",gndelev);
    print("COORD SETUP DONE");
    }
    return coord;
}   



var land = func() {
var csog = getprop("controls/drone/landcs");
    var cs11 = ""~ csog ~"1";
    var cs22 = ""~ csog ~"2";
    print(cs11);
    print(cs22);

    var mpid1 = aitrack.smallsearch(cs11);
    var mpid2 = aitrack.smallsearch(cs22);
    var coord1 = geo.Coord.new();  
    var coord2 = geo.Coord.new();  
    var lat1 = getprop("ai/models/multiplayer["~ mpid1 ~"]/position/latitude-deg");
    var lat2 = getprop("ai/models/multiplayer["~ mpid2 ~"]/position/latitude-deg");
    var lon1 = getprop("ai/models/multiplayer["~ mpid1 ~"]/position/longitude-deg");
    var lon2 = getprop("ai/models/multiplayer["~ mpid2 ~"]/position/longitude-deg");
    # mp1
    gndelev1 = geo.elevation(lat1, lon1);
    if (gndelev1 != nil){
         print("gndelev: " ~ gndelev1);
     }
    if (gndelev1 == nil){
         # oh no
         gndelev1 = 0;
     }  
    coord1.set_latlon(lat1, lon1, gndelev1);  

    # mp2
    gndelev2 = geo.elevation(lat2, lon2);
    if (gndelev2 != nil){
         print("gndelev: " ~ gndelev2);
     }
    if (gndelev2 == nil){
         # oh no
         gndelev2 = 0;
     }  
    coord2.set_latlon(lat2, lon2, gndelev2);  

    # runway bearing     
    var bearing = coord1.course_to(coord2) - 10;
    print(bearing);
    setprop("/autopilot/settings/heading-bug-deg",bearing);

}





#
#   AI Long Distance Bombing
#

var coordsetup = func(lat,lon,alt,nocheck=0) {
    var coord = geo.Coord.new();
    var gndelev = alt*FT2M;
    print("coord: lat:" ~ lat);
    print("coord: lon:" ~ lon);
    print("coord: alt:" ~ alt);
    if (nocheck == 0) {
    coord.set_latlon(lat, lon, alt);
    setprop("controls/AI/main/lat",lat);
    setprop("controls/AI/main/lon",lon);
    setprop("controls/AI/main/alt",alt);
    } else {
        if (gndelev <= 0) {
        gndelev = geo.elevation(lat, lon);
       if (gndelev != nil){
            print("gndelev: " ~ gndelev);
        }
       if (gndelev == nil){
            # oh no
            gndelev = 0;
        }
    }
    print(gndelev);
    coord.set_latlon(lat, lon, gndelev);
    setprop("controls/AI/main/lat",lat);
    setprop("controls/AI/main/lon",lon);
    setprop("controls/AI/main/alt",gndelev);
    print("COORD SETUP DONE");
    }
    return coord;
}   





# Coordnite parser






var coordparse = func(callsign,lat,lon,alt) {
  var total = 5;
  var mpid = 1;
  var done = 0;
  for(var i = 0; i < total; i += 1) {
        print("controls/AI/frend" ~ i ~ "/callsign");
        if (done == 0) {
            if (getprop("/controls/AI/frend" ~ i ~ "/callsign") == "None") {
                # Free space!
                var numb = i;
                setprop("controls/AI/frend" ~ numb ~ "/callsign",callsign);
                setprop("controls/AI/frend" ~ numb ~ "/lat",lat);
                setprop("controls/AI/frend" ~ numb ~ "/lon",lon);
                setprop("controls/AI/frend" ~ numb ~ "/alt",alt);
                setprop("sim/multiplay/chat","Drone data confirmed");     
                checkmodebomber(numb);
                done = 1;
            } else {
                screen.log.write("No more free spaces");
            }
        } else {
            screen.log.write("Ok we done now");
        }
    }
}

var checkmodebomber = func(numb) {
    screen.log.write("checkmodebomber");
    var mode = getprop("controls/drone/bomber-mode");
    if (mode == 0) {

        aibomb(numb);
    }
}


var aibomb = func(numb) {
    var lat = getprop("controls/AI/frend" ~ numb ~ "/lat");
    var lon = getprop("controls/AI/frend" ~ numb ~ "/lon");
    var alt = getprop("controls/AI/frend" ~ numb ~ "/alt");
    var c2 = coordsetup(lat,lon,alt,1);
    var c1 = geo.aircraft_position();
    #bombbay();
    screen.log.write("Turning to bomb!");
    var bearing = c1.course_to(c2);

    var lattgt = getprop("controls/AI/main/lat");
    var lontgt = getprop("controls/AI/main/lon");
    var alttgt = getprop("controls/AI/main/alt");
    screen.log.write(bearing);
    stop();
    setprop("/controls/drone/mode","free-flight");
    setprop("/autopilot/settings/heading-bug-deg",bearing);
    setprop("/sim/multiplay/chat", "Drone attacking the target");
    startbomb();
}


var checkangleforbomb = func(ammnt=4) {
    var bandithdg = getprop("/orientation/heading-deg");                              
    var bandithdg1 = getprop("/autopilot/settings/heading-bug-deg") - 13;  
    var bandithdg2 = getprop("/autopilot/settings/heading-bug-deg") + 13;
    if(bandithdg > bandithdg1) {
        print("Attack Complies 1/2");
        if(bandithdg < bandithdg2){
            print("Attack Complies 2/2");
            # Where in the heading window of our selected target
            # Begin the bomb drop!
            screen.log.write("Bombs away!");
            setprop("sim/multiplay/chat","Bombs away!");
            var lattgt = getprop("controls/AI/main/lat");
            var lontgt = getprop("controls/AI/main/lon");
            var alttgt = getprop("controls/AI/main/alt");
            var bomb = getprop("controls/drone/bomb");
            dropbomb(lattgt,lontgt,alttgt,bomb);
            stopbomb();
        }
    } else{
        print("Not withen Heading");
    }
}

# coord to geo.Coord.course_to(coord);


#
# Loops!
#

var bombbaytoggle = func(){
    b2.bombbay.toggle();
    timer_bombbay.stop()
}

timer_bomb = maketimer(1, checkangleforbomb);
timer_flare = maketimer(0.001, flares);
timer_search = maketimer(0.1, search); # High speed refresh for following a tartet
radar_timer = maketimer(0.00001, radarsearch); # As fast as possible refresh for radar
timer_mslcheck = maketimer(70, mslcheck); # missile evasion tech's
#timer_bombbay = maketiemr(1,bombbaytoggle);

var uncrash = func{
		setprop("sim/crashed", "false");
}

loop_timer = maketimer(0.1, uncrash);
loop_timer.start();


timer_attack = maketimer(30, attackreset);
# Reset attack automatically after 20 seconds

# Todo make the sam control center control this timer



#               ------------------- End of AI.nas ------------------- 