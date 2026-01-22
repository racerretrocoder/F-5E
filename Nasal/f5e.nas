# Northrop F-5E NASAL Settings
# Isaias V. Prestes - PRESTES Hangar - 2009

setprop("/canopy/position-norm", 1);

 setprop("/controls/lighting/landing-lights", "false");
 setprop("/controls/lighting/beacon", "false");
 setprop("/controls/lighting/strobe", "false");
 setprop("/controls/lighting/nav-lights", "false");
 setprop("/controls/lighting/cabin-lights", "false");
 setprop("/controls/lighting/wing-lights", "false");
 setprop("/controls/lighting/taxi-light", "false");
 setprop("/controls/switches/landing-light", "false");
 setprop("/controls/switches/beacon", "false");
 setprop("/controls/switches/strobe", "false");
 setprop("/controls/switches/nav-lights", "false");
 setprop("/controls/switches/taxi-lights", "false");
 var NM2FT = 6076;

#setlistener("/sim/current-view/view-number", func(n) setprop("/sim/hud/visibility[1]", !n.getValue()), 1);

var flares = func{

	var flarerand = rand();
  #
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


## Smoke ##

SmokeToggle = func
{
  var smoke=props.globals.getNode("/smoke");
  smoke.getChild("active").setValue(!smoke.getChild("active").getValue());
}

SmokeColor = func
{
  var smoke=props.globals.getNode("/smoke");
  #form white to red
  if(smoke.getChild("color").getValue()=="white") {
    smoke.getChild("color").setValue("red");
    smoke.getChild("red").setValue(0.867);
    smoke.getChild("green").setValue(0.133);
    smoke.getChild("blue").setValue(0.133);
  }
  #from red to green
  else if(smoke.getChild("color").getValue()=="red") {
    smoke.getChild("color").setValue("green");
    smoke.getChild("red").setValue(0.0);
    smoke.getChild("green").setValue(0.533);
    smoke.getChild("blue").setValue(0.267);
  }
  #from green to white
  else if(smoke.getChild("color").getValue()=="green") {
    smoke.getChild("color").setValue("blue");
    smoke.getChild("red").setValue(0.0);
    smoke.getChild("green").setValue(0.0);
    smoke.getChild("blue").setValue(1.0);
  }
  #from blue to white
  else if(smoke.getChild("color").getValue()=="blue") {
    smoke.getChild("color").setValue("white");
    smoke.getChild("red").setValue(1.0);
    smoke.getChild("green").setValue(1.0);
    smoke.getChild("blue").setValue(1.0);
  }
  #from otherwise to white
  else {
    smoke.getChild("color").setValue("white");
    smoke.getChild("red").setValue(1.0);
    smoke.getChild("green").setValue(1.0);
    smoke.getChild("blue").setValue(1.0);
  }
}

SmokeCounter = func(step)
{
  var smoke=props.globals.getNode("/smoke");
  smoke.getChild("particlepersec").setValue(smoke.getChild("particlepersec").getValue()+step);
  if(smoke.getChild("particlepersec").getValue()<0) {
    smoke.getChild("particlepersec").setValue(0);
  }
  i=0;
  var smokeai=props.globals.getNode("/ai/models/multiplayer[0]");
  while(smokeai!=nil) {
    if(smokeai.getNode("sim/model/path").getValue()=="Aircraft/F-5E/Models/F-5Emin.xml") {
      smokeai.getNode("smoke/particlepersec").setValue(smoke.getChild("particlepersec").getValue());
    }
    i=i+1;
    smokeai=props.globals.getNode("/ai/models/multiplayer["~i~"]");
  }
  print("Smoke particle per second: ",smoke.getChild("particlepersec").getValue());
}


setlistener("controls/switches/switch",
  func {
    if(!getprop("controls/switches/switch")) return;
    settimer(
      func {
          props.globals.getNode("controls/switches/switch").setBoolValue(0);
      }
    , 0.1);
  }
 );
# Init the radar

	    myRadar = radar.Radar.new();
		myRadar.init();



var airtoair = func {
setprop("sim/weight[0]/selected", "Aim-9m");
setprop("sim/weight[1]/selected", "Aim-9m");
setprop("sim/weight[2]/selected", "");
setprop("sim/weight[3]/selected", "");
setprop("sim/weight[4]/selected", "");
setprop("sim/weight[5]/selected", "");

setprop("controls/armament/station[0]/release", "false");
setprop("controls/armament/station[1]/release", "false");
setprop("controls/armament/station[2]/release", "false");
setprop("controls/armament/station[3]/release", "false");
setprop("controls/armament/station[4]/release", "false");
setprop("controls/armament/station[5]/release", "false");
setprop("controls/pylonstype",0);

}


var dualamraam = func {
setprop("sim/weight[0]/selected", "Aim-120");
setprop("sim/weight[1]/selected", "Aim-120");
setprop("sim/weight[2]/selected", "");
setprop("sim/weight[3]/selected", "");
setprop("sim/weight[4]/selected", "");
setprop("sim/weight[5]/selected", "");

setprop("controls/armament/station[0]/release", "false");
setprop("controls/armament/station[1]/release", "false");
setprop("controls/armament/station[2]/release", "false");
setprop("controls/armament/station[3]/release", "false");
setprop("controls/armament/station[4]/release", "false");
setprop("controls/armament/station[5]/release", "false");
setprop("controls/pylonstype",0);

}


var activeair = func {
setprop("sim/weight[0]/selected", "Aim-120");
setprop("sim/weight[1]/selected", "Aim-120");
setprop("sim/weight[2]/selected", "Aim-120");
setprop("sim/weight[3]/selected", "Aim-120");
setprop("sim/weight[4]/selected", "Aim-120");
setprop("sim/weight[5]/selected", "Aim-120");

setprop("controls/armament/station[0]/release", "false");
setprop("controls/armament/station[1]/release", "false");
setprop("controls/armament/station[2]/release", "false");
setprop("controls/armament/station[3]/release", "false");
setprop("controls/armament/station[4]/release", "false");
setprop("controls/armament/station[5]/release", "false");
setprop("controls/pylonstype",1);

}


var radarair = func {
setprop("sim/weight[0]/selected", "Aim-7");
setprop("sim/weight[1]/selected", "Aim-7");
setprop("sim/weight[2]/selected", "Aim-9m");
setprop("sim/weight[3]/selected", "Aim-9m");
setprop("sim/weight[4]/selected", "Aim-9m");
setprop("sim/weight[5]/selected", "Aim-9m");

setprop("controls/armament/station[0]/release", "false");
setprop("controls/armament/station[1]/release", "false");
setprop("controls/armament/station[2]/release", "false");
setprop("controls/armament/station[3]/release", "false");
setprop("controls/armament/station[4]/release", "false");
setprop("controls/armament/station[5]/release", "false");
setprop("controls/pylonstype",1);
}

setprop("controls/pylonstype",0);
var cleanload = func {
setprop("sim/weight[0]/selected", "None");
setprop("sim/weight[1]/selected", "None");
setprop("sim/weight[2]/selected", "None");
setprop("sim/weight[3]/selected", "None");
setprop("sim/weight[4]/selected", "None");
setprop("sim/weight[5]/selected", "None");
setprop("sim/weight[6]/selected", "None");
setprop("controls/pylonstype",0);
setprop("controls/armament/station[0]/release", "true");
setprop("controls/armament/station[1]/release", "true");
setprop("controls/armament/station[2]/release", "true");
setprop("controls/armament/station[3]/release", "true");
setprop("controls/armament/station[4]/release", "true");
setprop("controls/armament/station[5]/release", "true");
setprop("controls/armament/station[6]/release", "true");
}

var airtognd = func {
setprop("sim/weight[0]/selected", "Aim-9m");
setprop("sim/weight[1]/selected", "Aim-9m");
setprop("sim/weight[2]/selected", "MK-82");
setprop("sim/weight[3]/selected", "MK-82");
setprop("sim/weight[4]/selected", "MK-82");
setprop("sim/weight[5]/selected", "MK-82");
setprop("controls/pylonstype",1);

setprop("controls/armament/station[0]/release", "false");
setprop("controls/armament/station[1]/release", "false");
setprop("controls/armament/station[2]/release", "false");
setprop("controls/armament/station[3]/release", "false");
setprop("controls/armament/station[4]/release", "false");
setprop("controls/armament/station[5]/release", "false");

}



var sightcontrolloop = func {
    if (getprop("controls/armament/gunsight/sightmode") == 0) { # OFF
      setprop("controls/armament/gunsight/computer-on", 0);
      setprop("controls/armament/gunsight/power-on", 0);
      setprop("controls/armament/gunsight/mask-off", 1); 
      setprop("controls/armament/gunsight/azimuth2",0);
      setprop("controls/armament/gunsight/elevation2",0);
    }

    if (getprop("controls/armament/gunsight/sightmode") == 1) { # MSL
      setprop("controls/armament/gunsight/computer-on", 0);
      setprop("controls/armament/gunsight/power-on", 1);
      setprop("controls/armament/gunsight/rocketLadder", 0);
      setprop("controls/armament/gunsight/mask-off", 1);
      setprop("controls/armament/gunsight/reticleSelectorPos", 0);
      setprop("controls/armament/gunsight/azimuth2",0);
      setprop("controls/armament/gunsight/elevation2",0);
    }
    if (getprop("controls/armament/gunsight/sightmode") == 2) { # AA1
      setprop("controls/armament/gunsight/computer-on", 1);
      setprop("controls/armament/gunsight/power-on", 1);
      setprop("controls/armament/gunsight/rocketLadder", 0);
      setprop("controls/armament/gunsight/mask-off", 1);
      setprop("controls/armament/gunsight/reticleSelectorPos", 1);
      setprop("controls/armament/gunsight/azimuth2",getprop("controls/armament/gunsight/azimuth"));
      setprop("controls/armament/gunsight/elevation2",getprop("controls/armament/gunsight/elevation"));
    }
    if (getprop("controls/armament/gunsight/sightmode") == 3) { # AA2
      setprop("controls/armament/gunsight/computer-on", 1);
      setprop("controls/armament/gunsight/power-on", 1);
      setprop("controls/armament/gunsight/rocketLadder", 0);
      setprop("controls/armament/gunsight/mask-off", 1);
      setprop("controls/armament/gunsight/reticleSelectorPos", 2);
      setprop("controls/armament/gunsight/azimuth2",getprop("controls/armament/gunsight/azimuth"));
      setprop("controls/armament/gunsight/elevation2",getprop("controls/armament/gunsight/elevation"));
    }
    if (getprop("controls/armament/gunsight/sightmode") == 4) { # AG
      setprop("controls/armament/gunsight/computer-on", 0);
      setprop("controls/armament/gunsight/power-on", 1);
      setprop("controls/armament/gunsight/rocketLadder", 1);
      setprop("controls/armament/gunsight/mask-off", 1);
      setprop("controls/armament/gunsight/reticleSelectorPos", 0);
    }
}

var sightradarupdate = func {
  if (getprop("controls/armament/gunsight/sightmode") == 2 or getprop("controls/armament/gunsight/sightmode") == 3) { # AA1
  print("Can update!");
      if (radar.tgts_list[0] == nil) {
        return;
      }
      var rdrcs = radar.tgts_list[radar.Target_Index].Callsign.getValue();
if (rdrcs  != nil) {
#print(rdrcs);
  var mpid = misc.smallsearch(rdrcs);
  var distance = getprop("ai/models/multiplayer[" ~ mpid ~ "]/radar/range-nm");
  var distanceft = distance * NM2FT;
  #print(distance);
  #print(distanceft);
  if (distanceft > 8000) {
    print("target is over over 8000, not in range");
  } else {
    setprop("controls/armament/gunsight/range", distanceft);
  }
} else {
    print(nil);
  }
  }

}


shake_timer = maketimer(0.001, sightcontrolloop);
shake_timer.start();


shake_timer2 = maketimer(0.3, sightradarupdate);
shake_timer2.start();



var navon = func(flash) {
  var currentlight = getprop("sim/multiplay/generic/int[17]");
  if (flash == 1) {
      setprop("sim/multiplay/generic/int[17]", !currentlight);
  } else {

  }
}


var navloop = func() {
    var knob = getprop("controls/lighting/extnav-norm");
  if (knob > 0 and knob != 1) {
    var knobboost = knob + 0.2;
      flash(1,knobboost,0); # knob is on. Not flash
  } else {
    if (knob == 1){
      flash(1,knob,1);  # Flash is on
    } else {
      flash(0,knob,0);  # its off
    }
  }

  formloop();
}

var flash = func(power,bright,blink){
    if (blink == 1){
      navblink_timer.start();
      return;
    } else {
      navblink_timer.stop();
        setprop("sim/multiplay/generic/int[17]",power);
        setprop("sim/multiplay/generic/float[5]",bright);
    }
}

var navblink = func(){
        setprop("sim/multiplay/generic/float[5]",1);
        var power = getprop("sim/multiplay/generic/int[17]");
        setprop("sim/multiplay/generic/int[17]", !power);
}


var formloop = func() {
    var knob = getprop("controls/lighting/formation-norm");
  if (knob > 0) {
      setprop("sim/multiplay/generic/int[15]", 1);
      setprop("sim/multiplay/generic/float[8]", knob);
  } else {
          setprop("sim/multiplay/generic/int[15]", 0);
  }
}





setprop("controls/radar/cursormode",1);
var updatemkr = func() {
  var list = props.globals.getNode("/instrumentation/radar2/targets").getChildren("multiplayer");
  var total = size(list);
  var mpid = 0;
  for(var i = 0; i < total; i += 1) {
      var mpid = i;
      var callsign = getprop("/instrumentation/radar2/targets/multiplayer[" ~ mpid ~ "]/callsign");
      #print("marker checking " ~ callsign ~ "");
      #var inrange = getprop("/instrumentation/radar2/targets/multiplayer[" ~ mpid ~ "]/display");
      if (getprop("/instrumentation/radar2/targets/multiplayer[" ~ mpid ~ "]/display") == 1){
      setprop("instrumentation/radar2/marker/mark[" ~ mpid ~ "]/display",getprop("/instrumentation/radar2/targets/multiplayer[" ~ mpid ~ "]/display"));

      #
      # Range
      # 

      if (getprop("instrumentation/radar/range") == 10){
        setprop("instrumentation/radar2/marker/mark[" ~ mpid ~ "]/range",getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/range-nm"));
      }
      if (getprop("instrumentation/radar/range") == 20){
        setprop("instrumentation/radar2/marker/mark[" ~ mpid ~ "]/range",getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/range-nm") / 2);
      }
      if (getprop("instrumentation/radar/range") == 40){
        setprop("instrumentation/radar2/marker/mark[" ~ mpid ~ "]/range",getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/range-nm") / 4);
      }
      if (getprop("instrumentation/radar/range") == 60){
        setprop("instrumentation/radar2/marker/mark[" ~ mpid ~ "]/range",getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/range-nm") / 6);
      }
      if (getprop("instrumentation/radar/range") == 160){
        setprop("instrumentation/radar2/marker/mark[" ~ mpid ~ "]/range",getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/range-nm") / 16);
      }
      if (getprop("instrumentation/radar/range") == 300){ # WOWZERS!
        setprop("instrumentation/radar2/marker/mark[" ~ mpid ~ "]/range",getprop("/ai/models/multiplayer[" ~ mpid ~ "]/radar/range-nm") / 30);
      }
        setprop("instrumentation/radar2/marker/mark[" ~ mpid ~ "]/location-x",getprop("/instrumentation/radar2/targets/multiplayer[" ~ mpid ~ "]/h-offset") / 10);
        setprop("instrumentation/radar2/marker/mark[" ~ mpid ~ "]/callsign",getprop("/instrumentation/radar2/targets/multiplayer[" ~ mpid ~ "]/callsign"));
      } else {
        var range = 0; # mm yes lol
        setprop("instrumentation/radar2/marker/mark[" ~ mpid ~ "]/display",0);
    }
  }
}

mkrtimer = maketimer(0.1,updatemkr);
mkrtimer.start();


# Aim-9 sight check

var radarlook = func(cs=nil) {
  if (getprop("controls/armament/gunsight/sightmode") == 1) { # Sight is in MSL Mode
  var list = props.globals.getNode("/instrumentation/radar2/targets").getChildren("multiplayer");
  var total = size(list);
  print("total ",total);
  var mpid = 0;
  print("hello!");
  for(var i = 0; i < total; i += 1) {
      var mpid = i;
      print(mpid);
      if (getprop("instrumentation/radar2/targets/multiplayer[" ~ mpid ~ "]/h-offset") == nil) {
        print("thats nil!");
      }
      var callsign = getprop("instrumentation/radar2/targets/multiplayer[" ~ mpid ~ "]/callsign");
      if (getprop("instrumentation/radar2/targets/multiplayer[" ~ mpid ~ "]/callsign") == nil or getprop("instrumentation/radar2/targets/multiplayer[" ~ mpid ~ "]/callsign") == "") {
        print("callsign nil!");
      }
      if (getprop("instrumentation/radar/lock") == 1){
        print("Locked!");
       # return 1;
      }

#      print("checking " ~ callsign ~ "");
      var radarON = 1;
      var target1_x = getprop("instrumentation/radar2/targets/multiplayer[" ~ mpid ~ "]/h-offset");
      var target1_z = getprop("instrumentation/radar2/targets/multiplayer[" ~ mpid ~ "]/v-offset");
      if (target1_x or 0 > 0 and radarON ==1)
      {
        var dist_O = math.sqrt(math.pow(target1_x, 2)+math.pow(target1_z, 2));
        var oriAngle = math.asin(target1_x / dist_O);
        if(target1_z < 0){
          oriAngle = 3.141592654 - oriAngle;
        }
        var Rollrad = (getprop("orientation/roll-deg") / 180) * 3.141592654;
        target1_x = dist_O * math.sin(oriAngle - Rollrad);
        target1_z = dist_O * math.cos(oriAngle - Rollrad);
        var kx = abs(target1_x/7.25);
        var kz = abs(target1_z/6);
        if((kx > 1) or (kz > 1)){
          if(kx > kz){
            target1_x = target1_x / kx;
            target1_z = target1_z / kx;
          }else{
            target1_z = target1_z / kz;
            target1_x = target1_x / kz;
          }
        }
#screen.log.write("x");
#screen.log.write(target1_x);
#screen.log.write("z");
#screen.log.write(target1_z); 
        # Z +6 -6
        # X +5 -5
        # i
        if (target1_x > -1 and target1_x < 1 and target1_z > -1 and target1_z < 1) {
          # A Target is in the hud
          var wingtip1 = getprop("controls/armament/station[0]/release");
          var wingtip2 = getprop("controls/armament/station[1]/release");
          if (getprop("controls/armament/station[0]/release") == 0 or getprop("controls/armament/station[1]/release") == 0) {
            setprop("controls/armament/sidelock",1); # locked
          } else{
            setprop("controls/armament/sidelock",2); # locked but... out of ammo
          }
        } else {
          setprop("controls/armament/sidelock",0); #unlocked
        }
        print("Done!");
     } else {
        #setprop("controls/armament/sidelock",0);
    }
  }
  }
}



setprop("controls/armament/sidelock",0);
aimnine = maketimer(0.1, radarlook);
aimnine.start();
navblink_timer = maketimer(0.5, navblink);
navtimer = maketimer(0.1, navloop);
navtimer.start();


#screen.property_display.add("controls/armament/station[0]/release");
#screen.property_display.add("controls/armament/station[1]/release");
#screen.property_display.add("controls/armament/station[2]/release");
#screen.property_display.add("controls/armament/station[3]/release");
#screen.property_display.add("controls/armament/station[4]/release");
#screen.property_display.add("controls/armament/station[5]/release");