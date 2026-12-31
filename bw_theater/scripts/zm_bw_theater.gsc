// Blackwing Theater 0.9 - a script-only Zombies map by Blackwing for Black Ops 7 with Kronos.
// Runs on Ashes of the Damned (zm_sat_firefly) while this mod is on. Built with parts the game already has.
#using scripts\common\utility;
#using scripts\common\trace;
#using scripts\mp\zm\systems\zm_round_spawning;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\mp_agent;
#using scripts\mp\wallbuy;
#using scripts\mp\zm\zm_utility;
#using script_4c770a9a4ad7659c;
#using script_77dca3b46e01eb1e;
#using script_3f8889c16399185c;
#using script_2301d27669c5a079;
#using scripts\mp\common\perks\zombie\zombie_perks;

autoexec bw_kia_init()
{
    level thread bw_kia_main();
}

bw_kia_main()
{
    while (!isdefined(level.gamemodebundle))
    {
        waitframe();
    }
    wait 2;
    level.bw_kia_z = int("0");
    level.bw_kia_on = 1;
    // another map of the Blackwing menu was picked in the lobby: stay out of its way
    level.bw_kia_hp = strtok(getdvar(@"kronos_bo6_var", ""), ";");
    for (level.bw_kia_hi = level.bw_kia_z; level.bw_kia_hi < level.bw_kia_hp.size; level.bw_kia_hi++)
    {
        level.bw_kia_hk = strtok(level.bw_kia_hp[level.bw_kia_hi], "=");
        if (level.bw_kia_hk.size == 2 && level.bw_kia_hk[1] != "-" && (level.bw_kia_hk[level.bw_kia_z] == "bwmap" || level.bw_kia_hk[level.bw_kia_z] == "bwsr" || level.bw_kia_hk[level.bw_kia_z] == "bwkino" || level.bw_kia_hk[level.bw_kia_z] == "bwgiant" || level.bw_kia_hk[level.bw_kia_z] == "bworigins" || level.bw_kia_hk[level.bw_kia_z] == "bwown" || level.bw_kia_hk[level.bw_kia_z] == "bwrooms"))
        {
            level.bw_kia_on = level.bw_kia_z;
        }
    }
    // Kronos can leave mapname empty
    level.bw_kia_mn = getdvar(@"mapname", "");
    if (level.bw_kia_mn == "" && isdefined(level.script))
    {
        level.bw_kia_mn = level.script;
    }
    if (level.bw_kia_mn != "zm_sat_firefly" && getdvar(@"ui_mapname", "") != "zm_sat_firefly")
    {
        level.bw_kia_on = level.bw_kia_z;
    }
    if (!utility::iszm() || level.bw_kia_on < 1)
    {
        return;
    }
    while (!isdefined(level.players) || level.players.size < 1 || !isdefined(level.players[level.bw_kia_z]) || !isalive(level.players[level.bw_kia_z]))
    {
        wait 1;
    }
    level.bw_kia_p = level.players[level.bw_kia_z];
    level.bw_kia_made = [];
    level.bw_kid_nv = [];
    level.bw_kia_hit = level.bw_kia_z;
    wait 3;
    level.bw_kib_o = (13584, 2017, 1057);
    level.bw_kib_start = level.bw_kib_o + (level.bw_kia_z - 416, level.bw_kia_z - 64, 8);
    bw_kib_allin();
    wait 3;
    bw_kib_build();
    bw_kib_begin();
}

bw_kib_allin()
{
    for (level.bw_kib_ai = level.bw_kia_z; level.bw_kib_ai < level.players.size; level.bw_kib_ai++)
    {
        if (isdefined(level.players[level.bw_kib_ai]) && isalive(level.players[level.bw_kib_ai]))
        {
            level.players[level.bw_kib_ai] setorigin(level.bw_kib_start + (40 * level.bw_kib_ai, level.bw_kia_z, level.bw_kia_z));
        }
    }
}

bw_kib_build()
{
    level.bw_kib_wc = trace::create_world_contents();
    level.bw_kia_mc = [];
    level.bw_kib_d = [];
    level.bw_kia_pwr = level.bw_kia_z;
    level.bw_kib_open = [];
    level.bw_kib_open["L"] = 1;
    level.bw_kib_sp = [];
    level.bw_kib_sp["L0"] = "-672 64 -1 -224 -192 4 -384 32 2";
    level.bw_kib_sp["L1"] = "-416 -224 2 -544 -32 1 -320 -96 3";
    level.bw_kib_sp["L2"] = "-320 -288 5 -512 64 1 -448 -64 2";
    level.bw_kib_sp["F0"] = "-672 192 0 -544 384 -1 -512 224 0";
    level.bw_kib_sp["F1"] = "-672 320 -2 -608 256 -1 -608 352 -1";
    level.bw_kib_sp["F2"] = "-576 192 0 -544 288 0 -672 256 -2";
    level.bw_kib_sp["H0"] = "-192 128 4 -384 352 1 -352 160 2";
    level.bw_kib_sp["H1"] = "-224 288 3 -320 256 2 -288 352 2";
    level.bw_kib_sp["H2"] = "-256 192 3 -288 128 3 -384 256 1";
    level.bw_kib_sp["T0"] = "96 96 7 -96 -192 6 -96 32 5";
    level.bw_kib_sp["T1"] = "96 -192 7 32 -64 6 -64 -96 6";
    level.bw_kib_sp["T2"] = "0 64 6 128 0 7 0 -192 6";
    level.bw_kib_sp["D0"] = "-288 448 2 -160 608 3 -128 480 3";
    level.bw_kib_sp["D1"] = "-256 544 2 -224 480 2 -192 544 3";
    level.bw_kib_sp["D2"] = "-224 576 2 -192 448 3 -160 512 3";
    level.bw_kib_sp["G0"] = "-352 288 126 -192 32 126 -128 256 127";
    level.bw_kib_sp["G1"] = "-320 128 126 -256 224 126 -128 128 128";
    level.bw_kib_sp["G2"] = "-224 128 127 -352 192 126 -256 64 127";
    level.bw_kib_sp["A0"] = "-672 64 124 -512 384 124 -672 256 123";
    level.bw_kib_sp["A1"] = "-512 160 130 -704 160 123 -608 352 124";
    level.bw_kib_sp["A2"] = "-544 256 124 -608 160 124 -608 224 124";
    level.bw_kib_sp["P0"] = "0 -192 129 96 128 129 32 -32 129";
    level.bw_kib_sp["P1"] = "160 0 130 0 64 129 64 -128 130";
    level.bw_kib_sp["P2"] = "0 -96 129 64 32 129 96 -64 130";
    level.bw_kic_lst = getentarray("script_brushmodel", "classname");
    level.bw_kib_src = bw_kic_size(32, 85);
    if (isdefined(level.bw_kib_src))
    {
        level.bw_kib_h = level.bw_kib_src getboundshalfsize();
        level.bw_kib_m = level.bw_kib_src getboundsmidpoint();
        if (distance(level.bw_kib_m, level.bw_kib_src.origin) < distance(level.bw_kib_m, (level.bw_kia_z, level.bw_kia_z, level.bw_kia_z)))
        {
            level.bw_kib_m = level.bw_kib_m - level.bw_kib_src.origin;
        }
    }
    // BO7's own buyable house doors: not for sale here
    level.bw_kib_zt = getentarray("zombie_door", "targetname");
    for (level.bw_kib_i = level.bw_kia_z; level.bw_kib_i < level.bw_kib_zt.size; level.bw_kib_i++)
    {
        if (isdefined(level.bw_kib_zt[level.bw_kib_i]) && distance(level.bw_kib_zt[level.bw_kib_i].origin, level.bw_kib_o) < 900)
        {
            level.bw_kib_zt[level.bw_kib_i] delete();
        }
    }
    bw_kib_door("foyer", 750, 1, level.bw_kia_z - 592, 128, level.bw_kia_z, 190, "L", "F");
    bw_kib_door("stairs", 750, 1, level.bw_kia_z - 240, level.bw_kia_z - 160, level.bw_kia_z, level.bw_kia_z - 92, "L", "G");
    bw_kib_door("hallway", 1000, 1, level.bw_kia_z - 320, 56, level.bw_kia_z, 190, "L", "H");
    bw_kib_door("bar", 1000, level.bw_kia_z, level.bw_kia_z - 448, 296, level.bw_kia_z, 150, "F", "H");
    bw_kib_door("theater", 1250, level.bw_kia_z, level.bw_kia_z - 150, 84, level.bw_kia_z, 150, "H", "T");
    bw_kib_door("dressing", 1250, 1, level.bw_kia_z - 256, 400, level.bw_kia_z, 140, "H", "D");
    bw_kib_door("upper", 1250, level.bw_kia_z, level.bw_kia_z - 448, 208, 125, 120, "G", "A");
    bw_kib_door("projection", level.bw_kia_z, level.bw_kia_z, level.bw_kia_z - 64, 104, 125, 120, "G", "P");
    bw_kib_mach("t10_zm_machine_quick_revive", level.bw_kia_z - 448, 32, 1, 90, 26, "nperk", 500, "specialty_quickrevive", "Quick Revive");
    bw_kib_mach("t10_zm_power_switch", level.bw_kia_z - 64, level.bw_kia_z - 192, 6, 270, 12, "npower", level.bw_kia_z, "", "Power");
    bw_kib_mach("t10_zm_machine_juggernog", 32, 64, 6, 270, 26, "nperk", 2500, "specialty_juggernog", "Juggernog");
    bw_kib_mach("t10_zm_machine_speed_cola", level.bw_kia_z - 160, 544, 3, level.bw_kia_z, 26, "nperk", 3000, "specialty_speedcola", "Speed Cola");
    bw_kib_mach("t10_zm_machine_elemental_pop", level.bw_kia_z - 640, 288, 123, 180, 26, "nperk", 2000, "specialty_elemental_pop", "Elemental Pop");
    bw_kib_mach("t10_zm_machine_staminup", level.bw_kia_z - 256, 224, 3, level.bw_kia_z, 26, "nperk", 2000, "specialty_staminup", "Stamin-Up");
    bw_kib_mach("sat_zm_mystery_box", level.bw_kia_z - 576, 384, level.bw_kia_z - 1, 90, 26, "box", 950, "", "Mystery Box");
    bw_kib_mach("t10_zm_pap_fxanim", 64, level.bw_kia_z - 96, 130, level.bw_kia_z, 28, "pap", 5000, "", "Pack-a-Punch");
    bw_kib_mach2("sat_zm_player_teleport_station_fxanim", 64, level.bw_kia_z - 96, 7, level.bw_kia_z, "tele", level.bw_kia_z, "", "Teleporter");
    bw_kib_wallgun("sat_sh_husky_mp", level.bw_kia_z - 384, level.bw_kia_z - 192, 3, 180, 500, "shotgun");
    bw_kib_wallgun("sat_sm_otter_mp", level.bw_kia_z - 512, 192, level.bw_kia_z, level.bw_kia_z, 1000, "submachine gun");
    bw_kib_wallgun("sat_ar_eagle_mp", level.bw_kia_z - 288, 96, 126, 270, 1200, "assault rifle");
    bw_kib_wallgun("sat_sm_gecko_mp", level.bw_kia_z - 256, 480, 2, 180, 1000, "submachine gun");
    level thread bw_kib_hold();
    level thread bw_kib_bring();
    level thread bw_kib_lights();
}

bw_kib_light(x, y, z)
{
    playfx(level.bw_kib_lf, level.bw_kib_o + (x, y, z + 100), undefined, undefined, undefined, undefined, 1);
    waitframe();
}

bw_kib_lights()
{
    level endon("bw_kib_stop");
    level.bw_kib_lf = loadfxasset("vfx_t10_gameplay_zm_field_trap_light_yellow");
    while (isdefined(level.bw_kib_lf))
    {
        bw_kib_light(level.bw_kia_z - 416, level.bw_kia_z - 64, 2);
        bw_kib_light(level.bw_kia_z - 576, 288, level.bw_kia_z - 1);
        bw_kib_light(level.bw_kia_z - 288, 256, 2);
        bw_kib_light(level.bw_kia_z - 192, 512, 3);
        bw_kib_light(level.bw_kia_z - 224, 192, 127);
        bw_kib_light(level.bw_kia_z - 576, 224, 124);
        wait 6;
    }
}

// wall to wall along the door: from the middle at two heights, the longer one counts
bw_kib_far(px, py, pz, dx, dy)
{
    level.bw_kib_fb = level.bw_kia_z;
    for (level.bw_kib_fi = level.bw_kia_z; level.bw_kib_fi < 2; level.bw_kib_fi++)
    {
        level.bw_kib_fp = level.bw_kib_o + (px, py, pz + 36 + 34 * level.bw_kib_fi);
        level.bw_kib_ft = trace::ray_trace(level.bw_kib_fp, level.bw_kib_fp + (dx * 170, dy * 170, level.bw_kia_z), level.players, level.bw_kib_wc);
        if (isdefined(level.bw_kib_ft) && level.bw_kib_ft["fraction"] * 170 > level.bw_kib_fb)
        {
            level.bw_kib_fb = level.bw_kib_ft["fraction"] * 170;
        }
    }
}

// plane 1 = the door runs along x, anything else = along y
bw_kib_door(name, cost, plane, x, y, z, width, ra, rb)
{
    level.bw_kib_ax = plane;
    level.bw_kib_ay = 1 - plane;
    bw_kib_far(x, y, z, level.bw_kib_ax, level.bw_kib_ay);
    level.bw_kib_f1 = level.bw_kib_fb;
    bw_kib_far(x, y, z, level.bw_kia_z - level.bw_kib_ax, level.bw_kia_z - level.bw_kib_ay);
    level.bw_kib_f2 = level.bw_kib_fb;
    level.bw_kib_w = level.bw_kib_f1 + level.bw_kib_f2;
    level.bw_kib_c = (level.bw_kib_f1 - level.bw_kib_f2) / 2;
    if (width < level.bw_kia_z)
    {
        width = level.bw_kia_z - width;
        level.bw_kib_w = 999;
    }
    if (level.bw_kib_w > 260 || level.bw_kib_w < 40)
    {
        level.bw_kib_w = width;
        level.bw_kib_c = level.bw_kia_z;
    }
    level.bw_kib_e = spawn("script_model", level.bw_kib_o + (x + level.bw_kib_c * level.bw_kib_ax, y + level.bw_kib_c * level.bw_kib_ay, z));
    level.bw_kib_e setmodel("tag_origin");
    level.bw_kib_e.bw_kib_pc = [];
    level.bw_kib_e.bw_kia_kind = "ndoor";
    level.bw_kib_e.bw_kia_cost = cost;
    level.bw_kib_e.bw_kib_nm = "Door";
    level.bw_kib_e.bw_kib_id = name;
    level.bw_kib_e.bw_kib_ra = ra;
    level.bw_kib_e.bw_kib_rb = rb;
    level.bw_kia_made[level.bw_kia_made.size] = level.bw_kib_e;
    level.bw_kib_bn = int((level.bw_kib_w + 8) / 52) + 1;
    for (level.bw_kib_i = level.bw_kia_z; level.bw_kib_i < level.bw_kib_bn; level.bw_kib_i++)
    {
        // the house's own ornate door leaf, 52 wide, hinge at its side: every second one turned round, so the handles meet
        level.bw_kib_tw = level.bw_kib_i % 2;
        level.bw_kib_off = (level.bw_kib_i + 0.5 - level.bw_kib_bn / 2) * level.bw_kib_w / level.bw_kib_bn - 26 + 52 * level.bw_kib_tw;
        level.bw_kia_e = spawn("script_model", level.bw_kib_e.origin + (level.bw_kib_off * level.bw_kib_ax + level.bw_kib_tw * level.bw_kib_ay, level.bw_kib_off * level.bw_kib_ay + level.bw_kib_tw * level.bw_kib_ax, level.bw_kia_z));
        level.bw_kia_e dontinterpolate();
        level.bw_kia_e.angles = (level.bw_kia_z, 90 * level.bw_kib_ay + 180 * level.bw_kib_tw, level.bw_kia_z);
        level.bw_kia_e setmodel("door_wood_ornate_large_exterior_01_mp_wear");
        level.bw_kia_e notsolid();
        level.bw_kib_e.bw_kib_pc[level.bw_kib_e.bw_kib_pc.size] = level.bw_kia_e;
        level.bw_kia_made[level.bw_kia_made.size] = level.bw_kia_e;
        waitframe();
    }
    level.bw_kib_bn = int(level.bw_kib_w / 82) + 1;
    for (level.bw_kib_i = level.bw_kia_z; level.bw_kib_i < level.bw_kib_bn && isdefined(level.bw_kib_src); level.bw_kib_i++)
    {
        level.bw_kib_off = (level.bw_kib_i + 0.5 - level.bw_kib_bn / 2) * level.bw_kib_w / level.bw_kib_bn;
        level.bw_kib_mm = level.bw_kib_m;
        if (plane == 1)
        {
            level.bw_kib_mm = (level.bw_kia_z - level.bw_kib_m[1], level.bw_kib_m[level.bw_kia_z], level.bw_kib_m[2]);
        }
        level.bw_kia_e = spawn("script_model", level.bw_kib_e.origin + (level.bw_kib_off * level.bw_kib_ax, level.bw_kib_off * level.bw_kib_ay, level.bw_kib_h[2] - 14) - level.bw_kib_mm);
        level.bw_kia_e dontinterpolate();
        level.bw_kia_e.angles = (level.bw_kia_z, 90 * plane, level.bw_kia_z);
        level.bw_kia_e clonebrushmodeltoscriptmodel(level.bw_kib_src);
        level.bw_kia_e solid();
        level.bw_kib_e.bw_kib_pc[level.bw_kib_e.bw_kib_pc.size] = level.bw_kia_e;
        level.bw_kia_made[level.bw_kia_made.size] = level.bw_kia_e;
        waitframe();
    }
    level.bw_kib_e.bw_kib_no = createnavobstaclebybounds(level.bw_kib_e.origin + (level.bw_kia_z, level.bw_kia_z, 50), (16 + level.bw_kib_ax * (level.bw_kib_w / 2 - 16), 16 + level.bw_kib_ay * (level.bw_kib_w / 2 - 16), 55), (level.bw_kia_z, level.bw_kia_z, level.bw_kia_z));
    if (cost > level.bw_kia_z)
    {
        level.bw_kia_mc[level.bw_kia_mc.size] = level.bw_kib_e;
    }
    level.bw_kib_d[level.bw_kib_d.size] = level.bw_kib_e;
}

bw_kib_opendoor(d)
{
    d.bw_kia_kind = "open";
    if (isdefined(d.bw_kib_no))
    {
        destroynavobstacle(d.bw_kib_no);
        d.bw_kib_no = undefined;
    }
    for (level.bw_kib_i = level.bw_kia_z; level.bw_kib_i < d.bw_kib_pc.size; level.bw_kib_i++)
    {
        if (isdefined(d.bw_kib_pc[level.bw_kib_i]))
        {
            d.bw_kib_pc[level.bw_kib_i] delete();
        }
    }
    level.bw_kib_open[d.bw_kib_ra] = 1;
    level.bw_kib_open[d.bw_kib_rb] = 1;
    level.bw_kia_rs = "Door open";
}

// a = direction to the wall, hd = half depth. -> level.bw_kib_q at the wall
bw_kib_wall(x, y, z, a, hd)
{
    level.bw_kib_q = level.bw_kib_o + (x, y, z);
    level.bw_kib_wd = anglestoforward((level.bw_kia_z, a, level.bw_kia_z));
    level.bw_kib_wt = trace::ray_trace(level.bw_kib_q + (level.bw_kia_z, level.bw_kia_z, 45), level.bw_kib_q + (level.bw_kia_z, level.bw_kia_z, 45) + level.bw_kib_wd * 90, level.players, level.bw_kib_wc);
    level.bw_kib_wl = 20;
    if (isdefined(level.bw_kib_wt) && level.bw_kib_wt["fraction"] < 1)
    {
        level.bw_kib_wl = level.bw_kib_wt["fraction"] * 90;
    }
    // script doors and furniture do not stop the trace: never further than the wall can be behind the navmesh edge
    if (level.bw_kib_wl > 46)
    {
        level.bw_kib_wl = 46;
    }
    level.bw_kib_q = level.bw_kib_q + level.bw_kib_wd * (level.bw_kib_wl - hd);
}

bw_kib_mach(model, x, y, z, a, hd, kind, cost, pk, name)
{
    bw_kib_wall(x, y, z, a, hd);
    // where the front of the model is: perk machines and Pack-a-Punch +x, power switch -y
    level.bw_kib_yw = a + 90;
    if (kind == "nperk" || kind == "pap")
    {
        level.bw_kib_yw = a + 180;
    }
    if (kind == "npower")
    {
        level.bw_kib_yw = a + 270;
    }
    bw_kib_mach2(model, level.bw_kib_q[level.bw_kia_z] - level.bw_kib_o[level.bw_kia_z], level.bw_kib_q[1] - level.bw_kib_o[1], z, level.bw_kib_yw, kind, cost, pk, name);
    level.bw_kia_e.bw_kib_a = a;
    level.bw_kid_nv[level.bw_kid_nv.size] = createnavobstaclebybounds(level.bw_kib_q + (level.bw_kia_z, level.bw_kia_z, 40), (24, 24, 40), (level.bw_kia_z, a, level.bw_kia_z));
}

bw_kib_mach2(model, x, y, z, yaw, kind, cost, pk, name)
{
    level.bw_kia_e = spawn("script_model", level.bw_kib_o + (x, y, z));
    level.bw_kia_e dontinterpolate();
    level.bw_kia_e.angles = (level.bw_kia_z, yaw, level.bw_kia_z);
    level.bw_kia_e setmodel(model);
    level.bw_kia_e solid();
    level.bw_kia_e.bw_kia_kind = kind;
    level.bw_kia_e.bw_kia_cost = cost;
    level.bw_kia_e.bw_kib_pk = pk;
    level.bw_kia_e.bw_kib_md = model;
    level.bw_kia_e.bw_kib_nm = name;
    level.bw_kia_made[level.bw_kia_made.size] = level.bw_kia_e;
    level.bw_kia_mc[level.bw_kia_mc.size] = level.bw_kia_e;
    bw_kib_skin(level.bw_kia_e);
    waitframe();
}

// the things the live map really has: BO7's own perk machine, portal and Pack-a-Punch (the model names of the catalog are not all there)
bw_kib_skin(e)
{
    if (!isdefined(level.bw_kib_sca))
    {
        level.bw_kib_sca = [];
    }
    level.bw_kib_s1 = undefined;
    level.bw_kib_s2 = "model";
    if (e.bw_kia_kind == "nperk")
    {
        bw_kib_perkskin(e);
    }
    else if (e.bw_kia_kind == "tele")
    {
        level.bw_kib_s1 = spawnscriptable("teleport_portal_zm_t10_red", e.origin + (level.bw_kia_z, level.bw_kia_z, 67), e.angles + (90, level.bw_kia_z, level.bw_kia_z));
    }
    else if (e.bw_kia_kind == "pap" && !modelexists(e.bw_kib_md) && isdefined(level.var_db52bcfd04d45a7a) && level.var_db52bcfd04d45a7a.size > level.bw_kia_z && isdefined(level.var_db52bcfd04d45a7a[level.bw_kia_z].var_b3c2c35b436aed93))
    {
        e setmodel(level.var_db52bcfd04d45a7a[level.bw_kia_z].var_b3c2c35b436aed93);
        level.bw_kib_s2 = "own model of the map";
    }
    if (isdefined(level.bw_kib_s1))
    {
        e setmodel("tag_origin");
        e.bw_kib_sc = level.bw_kib_s1;
        level.bw_kib_sca[level.bw_kib_sca.size] = level.bw_kib_s1;
        level.bw_kib_s2 = "scriptable (" + level.bw_kib_s2;
        if (e.bw_kib_pk == "specialty_quickrevive")
        {
            bw_kib_lit(e);
        }
    }
}

// tried in this order: the perk's own name in the level, a machine of this perk that stands on the map, the usual name
bw_kib_perkskin(e)
{
    level.bw_kib_s2 = "model (";
    if (isdefined(level._custom_perks) && isdefined(level._custom_perks[e.bw_kib_pk]))
    {
        level.bw_kib_s2 = level.bw_kib_s2 + "perk there, ";
        if (isdefined(level._custom_perks[e.bw_kib_pk].str_scriptable))
        {
            level.bw_kib_s2 = level.bw_kib_s2 + "name " + level._custom_perks[e.bw_kib_pk].str_scriptable + ", ";
            level.bw_kib_s1 = spawnscriptable(level._custom_perks[e.bw_kib_pk].str_scriptable, e.origin, e.angles);
        }
    }
    if (!isdefined(level.bw_kib_s1) && isdefined(level.a_s_perk_machines))
    {
        level.bw_kib_s2 = level.bw_kib_s2 + level.a_s_perk_machines.size + " machines, ";
        for (level.bw_kib_k3 = level.bw_kia_z; level.bw_kib_k3 < level.a_s_perk_machines.size && !isdefined(level.bw_kib_s1); level.bw_kib_k3++)
        {
            level.bw_kib_s3 = level.a_s_perk_machines[level.bw_kib_k3];
            if (isdefined(level.bw_kib_s3) && isdefined(level.bw_kib_s3.var_94650194e2160349) && level.bw_kib_s3.var_94650194e2160349 == e.bw_kib_pk && isdefined(level.bw_kib_s3.mdl_perk_machine))
            {
                if (isent(level.bw_kib_s3.mdl_perk_machine))
                {
                    level.bw_kib_s2 = level.bw_kib_s2 + "model " + level.bw_kib_s3.mdl_perk_machine.model + ", ";
                    e setmodel(level.bw_kib_s3.mdl_perk_machine.model);
                    e.bw_kib_own = 1;
                    return;
                }
                if (isdefined(level.bw_kib_s3.mdl_perk_machine.scriptablename))
                {
                    level.bw_kib_s2 = level.bw_kib_s2 + "scriptable " + level.bw_kib_s3.mdl_perk_machine.scriptablename + ", ";
                    level.bw_kib_s1 = spawnscriptable(level.bw_kib_s3.mdl_perk_machine.scriptablename, e.origin, e.angles);
                }
            }
        }
    }
    if (!isdefined(level.bw_kib_s1))
    {
        level.bw_kib_s1 = spawnscriptable(e.bw_kib_md, e.origin, e.angles);
    }
}

bw_kib_lit(e)
{
    if (isdefined(e.bw_kib_sc) && e.bw_kib_sc getscriptablehaspart("base") && e.bw_kib_sc getscriptableparthasstate("base", "power_on"))
    {
        e.bw_kib_sc setscriptablepartstate("base", "power_on");
    }
}

// next wall gun of the map (another one each time) -> level.bw_kib_ws
bw_kib_nextwall()
{
    level.bw_kib_ws = undefined;
    if (!isdefined(level.a_s_wallbuy_locations))
    {
        return;
    }
    if (!isdefined(level.bw_kib_wi))
    {
        level.bw_kib_wi = level.bw_kia_z;
        level.bw_kib_wu = [];
    }
    while (level.bw_kib_wi < level.a_s_wallbuy_locations.size)
    {
        level.bw_kib_w0 = level.a_s_wallbuy_locations[level.bw_kib_wi];
        level.bw_kib_wi++;
        if (isdefined(level.bw_kib_w0) && isdefined(level.bw_kib_w0.wallbuy_scriptable) && isdefined(level.bw_kib_w0.wallbuy_scriptable.scriptable_name) && isdefined(level.bw_kib_w0.wallbuy_scriptable.weapon_name) && isdefined(level.bw_kib_w0.wallbuy_scriptable.weapon) && !isdefined(level.bw_kib_wu["" + level.bw_kib_w0.wallbuy_scriptable.weapon_name]))
        {
            level.bw_kib_ws = level.bw_kib_w0.wallbuy_scriptable;
            level.bw_kib_wu["" + level.bw_kib_ws.weapon_name] = 1;
            return;
        }
    }
}

bw_kib_wallgun(wn, x, y, z, a, cost, name)
{
    if (!weaponexists(wn))
    {
        return;
    }
    bw_kib_nextwall();
    if (isdefined(level.bw_kib_ws))
    {
        bw_kib_wall(x, y, z, a, 2);
        level.bw_kib_s1 = spawnscriptable(level.bw_kib_ws.scriptable_name, level.bw_kib_q + (level.bw_kia_z, level.bw_kia_z, 52), (level.bw_kia_z, a, level.bw_kia_z));
        if (isdefined(level.bw_kib_s1))
        {
            wallbuy::function_ef135a26415497af(level.bw_kib_s1, "white");
            level.bw_kib_sca[level.bw_kib_sca.size] = level.bw_kib_s1;
            level.bw_kia_e = spawn("script_model", level.bw_kib_q + (level.bw_kia_z, level.bw_kia_z, 50));
            level.bw_kia_e setmodel("tag_origin");
            level.bw_kia_e.bw_kib_w = level.bw_kib_ws.weapon;
            level.bw_kia_e.bw_kib_a = a;
            level.bw_kia_e.bw_kia_kind = "wall";
            level.bw_kia_e.bw_kia_cost = cost;
            level.bw_kia_e.bw_kib_nm = "Wall gun";
            level.bw_kia_made[level.bw_kia_made.size] = level.bw_kia_e;
            level.bw_kia_mc[level.bw_kia_mc.size] = level.bw_kia_e;
            waitframe();
            return;
        }
    }
    level.bw_kia_wn = wn;
    level.bw_kia_wb = undefined;
    level thread bw_kia_build();
    wait 0.5;
    if (!isdefined(level.bw_kia_wb) || isnullweapon(level.bw_kia_wb))
    {
        return;
    }
    bw_kib_wall(x, y, z, a, 5);
    level.bw_kia_e = function_2535619d314c1099(level.bw_kia_wb, level.bw_kib_q + (level.bw_kia_z, level.bw_kia_z, 50), (level.bw_kia_z, a + 90, level.bw_kia_z));
    if (isdefined(level.bw_kia_e))
    {
        level.bw_kia_e.bw_kib_w = level.bw_kia_wb;
        level.bw_kia_e.bw_kib_a = a;
        level.bw_kia_e.bw_kia_kind = "wall";
        level.bw_kia_e.bw_kia_cost = cost;
        level.bw_kia_e.bw_kib_nm = "Wall " + name;
        level.bw_kia_made[level.bw_kia_made.size] = level.bw_kia_e;
        level.bw_kia_mc[level.bw_kia_mc.size] = level.bw_kia_e;
    }
}

bw_kib_needpower(m)
{
    return m.bw_kia_kind == "tele" || m.bw_kia_kind == "pap" || (m.bw_kia_kind == "nperk" && m.bw_kib_pk != "specialty_quickrevive");
}

bw_kib_cash()
{
    level.bw_kia_ess = level.bw_kia_p namespace_c40c7bec6c50de09::function_8f0a9502ff7321a();
    if (!isdefined(level.bw_kia_ess))
    {
        level.bw_kia_ess = level.bw_kia_z;
    }
}

// level.bw_kia_p buys m
bw_kib_use(m)
{
    level.bw_kia_rs = "";
    level.bw_kia_rf = level.bw_kia_z;
    if (m.bw_kia_kind == "open")
    {
        return;
    }
    if (bw_kib_needpower(m) && level.bw_kia_pwr < 1)
    {
        level.bw_kia_rs = "The power is off";
        return;
    }
    if (m.bw_kia_kind == "npower" && level.bw_kia_pwr > level.bw_kia_z)
    {
        return;
    }
    if (m.bw_kia_kind == "nperk" && istrue(level.bw_kia_p zombie_perks::has_perk(m.bw_kib_pk)))
    {
        level.bw_kia_rs = "You have it already";
        return;
    }
    if (m.bw_kia_kind == "tele" && isdefined(level.bw_kib_tb))
    {
        level.bw_kia_rs = "The teleporter cools down";
        return;
    }
    bw_kib_cash();
    if (level.bw_kia_ess < m.bw_kia_cost)
    {
        level.bw_kia_rs = "You need " + m.bw_kia_cost + " essence";
        return;
    }
    if (m.bw_kia_cost > level.bw_kia_z)
    {
        level.bw_kia_p bw_kia_money(level.bw_kia_ess - m.bw_kia_cost);
    }
    if (m.bw_kia_kind == "nperk")
    {
        level.bw_kia_p thread zombie_perks::give_perk(m.bw_kib_pk, 1, level.bw_kia_z);
        wait 2;
        level.bw_kia_rs = m.bw_kib_nm;
    }
    else if (m.bw_kia_kind == "npower")
    {
        bw_kib_power();
    }
    else if (m.bw_kia_kind == "ndoor")
    {
        bw_kib_opendoor(m);
    }
    else if (m.bw_kia_kind == "wall")
    {
        bw_kib_givegun(m.bw_kib_w);
    }
    else if (m.bw_kia_kind == "tele")
    {
        level thread bw_kib_tele(level.bw_kia_p);
        level.bw_kia_rs = "Teleporter";
    }
    else if (m.bw_kia_kind == "box")
    {
        bw_kia_usebox();
    }
    else
    {
        bw_kia_usepap();
    }
    // 12-20 refund: the box or Pack-a-Punch took the essence above and then gave nothing
    if (level.bw_kia_rf > level.bw_kia_z && m.bw_kia_cost > level.bw_kia_z)
    {
        bw_kib_cash();
        level.bw_kia_p bw_kia_money(level.bw_kia_ess + m.bw_kia_cost);
        level.bw_kia_rs = level.bw_kia_rs + ", essence refunded";
    }
}

bw_kib_power()
{
    level.bw_kia_pwr = 1;
    for (level.bw_kib_i = level.bw_kia_z; level.bw_kib_i < level.bw_kia_mc.size; level.bw_kib_i++)
    {
        if (isdefined(level.bw_kia_mc[level.bw_kib_i]) && isdefined(level.bw_kia_mc[level.bw_kib_i].bw_kib_sc))
        {
            if (level.bw_kia_mc[level.bw_kib_i].bw_kia_kind == "nperk")
            {
                bw_kib_lit(level.bw_kia_mc[level.bw_kib_i]);
            }
            continue;
        }
        if (isdefined(level.bw_kia_mc[level.bw_kib_i]) && level.bw_kia_mc[level.bw_kib_i].bw_kia_kind == "nperk" && level.bw_kia_mc[level.bw_kib_i].bw_kib_pk != "specialty_quickrevive" && modelexists(level.bw_kia_mc[level.bw_kib_i].bw_kib_md + "_on"))
        {
            level.bw_kia_mc[level.bw_kib_i] setmodel(level.bw_kia_mc[level.bw_kib_i].bw_kib_md + "_on");
        }
    }
    level.bw_kia_rs = "The power is on";
}

// theater > projection room with the Pack-a-Punch, after 30 s back to the lobby
bw_kib_tele(pl)
{
    level.bw_kib_tb = 1;
    wait 1;
    if (isdefined(pl) && isalive(pl))
    {
        pl setorigin(level.bw_kib_o + (64, level.bw_kia_z, 135));
    }
    wait 30;
    if (isdefined(pl) && isalive(pl))
    {
        pl setorigin(level.bw_kib_start);
    }
    wait 30;
    level.bw_kib_tb = undefined;
}

// every player: hint when near, hold the use key to buy. One buy after the other
bw_kib_hold()
{
    level endon("bw_kib_stop");
    while (true)
    {
        wait 0.1;
        for (level.bw_kib_pi = level.bw_kia_z; level.bw_kib_pi < level.players.size; level.bw_kib_pi++)
        {
            level.bw_kib_pl = level.players[level.bw_kib_pi];
            if (!isdefined(level.bw_kib_pl) || !isalive(level.bw_kib_pl))
            {
                continue;
            }
            if (!isdefined(level.bw_kib_pl.bw_kib_ht))
            {
                level.bw_kib_pl.bw_kib_ht = level.bw_kia_z;
                level.bw_kib_pl.bw_kib_hh = level.bw_kia_z;
            }
            level.bw_kib_hm = undefined;
            level.bw_kib_hd = 90;
            for (level.bw_kib_hi = level.bw_kia_z; level.bw_kib_hi < level.bw_kia_mc.size; level.bw_kib_hi++)
            {
                level.bw_kib_he = level.bw_kia_mc[level.bw_kib_hi];
                if (isdefined(level.bw_kib_he) && level.bw_kib_he.bw_kia_kind != "open" && distance(level.bw_kib_he.origin, level.bw_kib_pl.origin) < level.bw_kib_hd)
                {
                    level.bw_kib_hm = level.bw_kib_he;
                    level.bw_kib_hd = distance(level.bw_kib_he.origin, level.bw_kib_pl.origin);
                }
            }
            if (!isdefined(level.bw_kib_hm))
            {
                level.bw_kib_pl.bw_kib_hh = level.bw_kia_z;
                level.bw_kib_pl.bw_kib_hl = undefined;
                continue;
            }
            if (!isdefined(level.bw_kib_pl.bw_kib_hl) || level.bw_kib_pl.bw_kib_hl != level.bw_kib_hm || gettime() - level.bw_kib_pl.bw_kib_ht > 6000)
            {
                level.bw_kib_pl.bw_kib_hl = level.bw_kib_hm;
                level.bw_kib_pl.bw_kib_ht = gettime();
                level.bw_kib_hs = "Hold USE: " + level.bw_kib_hm.bw_kib_nm;
                if (level.bw_kib_hm.bw_kia_cost > level.bw_kia_z)
                {
                    level.bw_kib_hs = level.bw_kib_hs + " [" + level.bw_kib_hm.bw_kia_cost + "]";
                }
                if (bw_kib_needpower(level.bw_kib_hm) && level.bw_kia_pwr < 1)
                {
                    level.bw_kib_hs = level.bw_kib_hm.bw_kib_nm + ": the power is off";
                }
                level.bw_kib_pl iprintlnbold(level.bw_kib_hs);
            }
            if (!level.bw_kib_pl usebuttonpressed())
            {
                level.bw_kib_pl.bw_kib_hh = level.bw_kia_z;
                continue;
            }
            level.bw_kib_pl.bw_kib_hh++;
            if (level.bw_kib_pl.bw_kib_hh == 4)
            {
                level.bw_kia_p = level.bw_kib_pl;
                bw_kib_use(level.bw_kib_hm);
                if (level.bw_kia_rs != "")
                {
                    level.bw_kia_p iprintlnbold(level.bw_kia_rs);
                }
            }
        }
    }
}

// -> level.bw_kib_nd: distance to the nearest living player, level.bw_kib_np that player
bw_kib_nearest(org)
{
    level.bw_kib_nd = 99999;
    level.bw_kib_np = undefined;
    for (level.bw_kib_ni = level.bw_kia_z; level.bw_kib_ni < level.players.size; level.bw_kib_ni++)
    {
        if (isdefined(level.players[level.bw_kib_ni]) && isalive(level.players[level.bw_kib_ni]) && distance(level.players[level.bw_kib_ni].origin, org) < level.bw_kib_nd)
        {
            level.bw_kib_nd = distance(level.players[level.bw_kib_ni].origin, org);
            level.bw_kib_np = level.players[level.bw_kib_ni];
        }
    }
}

// own rounds, zombies come in open rooms. BO7's own spawner is paused
bw_kib_bring()
{
    level endon("bw_kib_stop");
    level.bw_kib_zs = [];
    level.bw_kib_in = level.bw_kia_z;
    level.bw_kib_got = level.bw_kia_z;
    level.bw_kib_lost = level.bw_kia_z;
    level.bw_kib_rd = level.bw_kia_z;
    level.bw_kib_tm = zm_utility::get_zombie_team();
    level thread zm_round_spawning::pause_round_spawning(1, "bw_kino");
    while (!isdefined(level.bw_kib_play))
    {
        wait 0.5;
    }
    while (true)
    {
        level.bw_kib_rd++;
        level.bw_kib_left = 1 + 3 * level.bw_kib_rd + 3 * level.players.size;
        if (level.bw_kib_left > 60)
        {
            level.bw_kib_left = 60;
        }
        level.bw_kib_hp = 150 + 90 * level.bw_kib_rd;
        iprintlnbold("Round " + level.bw_kib_rd);
        while (level.bw_kib_left > level.bw_kia_z || level.bw_kib_in > level.bw_kia_z)
        {
            wait 0.4;
            level.bw_kib_zk = [];
            for (level.bw_kib_bi = level.bw_kia_z; level.bw_kib_bi < level.bw_kib_zs.size; level.bw_kib_bi++)
            {
                level.bw_kib_a = level.bw_kib_zs[level.bw_kib_bi];
                if (!isdefined(level.bw_kib_a) || !isalive(level.bw_kib_a))
                {
                    continue;
                }
                // stands still far from everybody for 25 s: comes again somewhere else
                if (!isdefined(level.bw_kib_a.bw_kib_lo) || distance(level.bw_kib_a.bw_kib_lo, level.bw_kib_a.origin) > 60)
                {
                    level.bw_kib_a.bw_kib_lo = level.bw_kib_a.origin;
                    level.bw_kib_a.bw_kib_lt = gettime();
                }
                bw_kib_nearest(level.bw_kib_a.origin);
                if (gettime() - level.bw_kib_a.bw_kib_lt > 25000 && level.bw_kib_nd > 150)
                {
                    level.bw_kib_a dodamage(level.bw_kib_a.health + 1000, level.bw_kib_a.origin);
                    level.bw_kib_left++;
                    level.bw_kib_lost++;
                    continue;
                }
                level.bw_kib_zk[level.bw_kib_zk.size] = level.bw_kib_a;
            }
            level.bw_kib_zs = level.bw_kib_zk;
            level.bw_kib_in = level.bw_kib_zs.size;
            if (level.bw_kib_left < 1 || level.bw_kib_in >= 16)
            {
                continue;
            }
            bw_kib_spot();
            if (!isdefined(level.bw_kib_sg))
            {
                continue;
            }
            level.bw_kib_a = mp_agent::spawnnewagentaitype("sat_spawner_zombie_base_zm", level.bw_kib_sg, (level.bw_kia_z, randomint(360), level.bw_kia_z), level.bw_kib_tm);
            if (isdefined(level.bw_kib_a))
            {
                bw_kib_nearest(level.bw_kib_sg);
                level.bw_kib_a.maxhealth = level.bw_kib_hp;
                level.bw_kib_a.health = level.bw_kib_hp;
                level.bw_kib_a.favoriteenemy = level.bw_kib_np;
                level.bw_kib_zs[level.bw_kib_zs.size] = level.bw_kib_a;
                level.bw_kib_left--;
                level.bw_kib_in++;
                level.bw_kib_got++;
            }
        }
        wait 6;
    }
}

// -> level.bw_kib_sg: a point of an open room, 200 to 1100 from the nearest player
bw_kib_spot()
{
    level.bw_kib_sg = undefined;
    level.bw_kib_ky = getarraykeys(level.bw_kib_open);
    for (level.bw_kib_si = level.bw_kia_z; level.bw_kib_si < 10; level.bw_kib_si++)
    {
        level.bw_kib_sk = strtok(level.bw_kib_sp[level.bw_kib_ky[randomint(level.bw_kib_ky.size)] + randomint(3)], " ");
        level.bw_kib_sn = 3 * randomint(int(level.bw_kib_sk.size / 3));
        level.bw_kib_sq = level.bw_kib_o + (int(level.bw_kib_sk[level.bw_kib_sn]), int(level.bw_kib_sk[level.bw_kib_sn + 1]), int(level.bw_kib_sk[level.bw_kib_sn + 2]));
        bw_kib_nearest(level.bw_kib_sq);
        if (level.bw_kib_nd < 200 || level.bw_kib_nd > 1100)
        {
            continue;
        }
        level.bw_kib_g = getclosestpointonnavmesh(level.bw_kib_sq);
        if (isdefined(level.bw_kib_g) && distance(level.bw_kib_g, level.bw_kib_sq) < 40)
        {
            level.bw_kib_sg = level.bw_kib_g;
            return;
        }
    }
}

bw_kib_begin()
{
    level.bw_kib_play = 1;
    iprintlnbold("BLACKWING THEATER - hold USE at doors and machines");
    while (true)
    {
        wait 0.5;
        for (level.bw_kib_gi = level.bw_kia_z; level.bw_kib_gi < level.players.size; level.bw_kib_gi++)
        {
            level.bw_kib_gp = level.players[level.bw_kib_gi];
            if (!isdefined(level.bw_kib_gp) || !isalive(level.bw_kib_gp))
            {
                continue;
            }
            level.bw_kib_gv = level.bw_kib_gp.origin - level.bw_kib_o;
            // outside the house (new player, came back to life, got out): into the lobby
            if (level.bw_kib_gv[level.bw_kia_z] < level.bw_kia_z - 725 || level.bw_kib_gv[level.bw_kia_z] > 170 || level.bw_kib_gv[1] < level.bw_kia_z - 320 || level.bw_kib_gv[1] > 640 || level.bw_kib_gv[2] < level.bw_kia_z - 90 || level.bw_kib_gv[2] > 520)
            {
                level.bw_kib_gp setorigin(level.bw_kib_start);
            }
        }
    }
}

bw_kia_money(n)
{
    self namespace_c40c7bec6c50de09::function_40dc4b206b63ac2e(n);
    wait 0.2;
}

bw_kia_papcall()
{
    level.bw_kia_pn2 = level.bw_kia_p utility::callsharedfunc(#"pack_a_punch", #"pap_weapon", level.bw_kia_pg, level.bw_kia_pl + 1, level.bw_kia_z, undefined, undefined, level.bw_kia_z, level.bw_kia_z, level.bw_kia_pl + 1);
}

bw_kia_usepap()
{
    level.bw_kia_pg = level.bw_kia_p getcurrentweapon();
    level.bw_kia_pl = level.bw_kia_p utility::callsharedfunc(#"pack_a_punch", #"get_pap_level", level.bw_kia_pg);
    if (!isdefined(level.bw_kia_pl) || level.bw_kia_pl < level.bw_kia_z)
    {
        level.bw_kia_pl = level.bw_kia_z;
    }
    level.bw_kia_pn2 = undefined;
    level thread bw_kia_papcall();
    wait 1;
    if (!isdefined(level.bw_kia_pn2) || isnullweapon(level.bw_kia_pn2))
    {
        level.bw_kia_rs = level.bw_kia_rs + "Pack-a-Punch gave nothing, level was " + level.bw_kia_pl;
        level.bw_kia_rf = 1;
        return;
    }
    level.bw_kia_p switchtoweaponimmediate(level.bw_kia_pn2);
    level.bw_kia_p givemaxammo(level.bw_kia_pn2);
    wait 2;
    level.bw_kia_pg = level.bw_kia_p getcurrentweapon();
    level.bw_kia_rs = level.bw_kia_rs + "Pack-a-Punch level " + level.bw_kia_pl + " to " + level.bw_kia_p utility::callsharedfunc(#"pack_a_punch", #"get_pap_level", level.bw_kia_pg) + ", in the hand " + getcompleteweaponname(level.bw_kia_pg);
}

bw_kia_usebox()
{
    level.bw_kia_bl = strtok("sat_ar_eagle sat_ar_condor sat_sm_otter sat_sh_husky sat_lm_typhon sat_sn_caspian sat_ww_raygun", " ");
    level.bw_kia_wn = level.bw_kia_bl[randomint(level.bw_kia_bl.size)];
    if (!weaponexists(level.bw_kia_wn))
    {
        level.bw_kia_wn = level.bw_kia_wn + "_mp";
    }
    level.bw_kia_wb = undefined;
    level thread bw_kia_build();
    wait 0.5;
    if (!isdefined(level.bw_kia_wb) || isnullweapon(level.bw_kia_wb))
    {
        level.bw_kia_rs = level.bw_kia_rs + "could not build " + level.bw_kia_wn;
        level.bw_kia_rf = 1;
        return;
    }
    level.bw_kia_p giveweapon(level.bw_kia_wb);
    level.bw_kia_p switchtoweaponimmediate(level.bw_kia_wb);
    level.bw_kia_p givemaxammo(level.bw_kia_wb);
    wait 2;
    level.bw_kia_rs = level.bw_kia_rs + level.bw_kia_wn + " from the box, in the hand " + getcompleteweaponname(level.bw_kia_p getcurrentweapon());
}

bw_kia_build()
{
    level.bw_kia_wb = weapon::buildweapon(level.bw_kia_wn, getweapondefaultattachments(level.bw_kia_wn));
}

bw_kia_safe()
{
    level.bw_kia_p val::set("bw_kino", "ignoreme", 1);
    level.bw_kia_p val::set("bw_kino", "damage", level.bw_kia_z);
}

bw_kia_clear()
{
    for (level.bw_kia_q = level.bw_kia_z; level.bw_kia_q < level.bw_kia_made.size; level.bw_kia_q++)
    {
        if (isdefined(level.bw_kia_made[level.bw_kia_q]))
        {
            level.bw_kia_made[level.bw_kia_q] delete();
        }
    }
    level.bw_kia_made = [];
}

bw_kic_size(a, b)
{
    for (level.bw_kic_i = level.bw_kia_z; level.bw_kic_i < level.bw_kic_lst.size; level.bw_kic_i++)
    {
        if (!isdefined(level.bw_kic_lst[level.bw_kic_i]))
        {
            continue;
        }
        level.bw_kic_h = level.bw_kic_lst[level.bw_kic_i] getboundshalfsize();
        if (isdefined(level.bw_kic_h) && abs(level.bw_kic_h[level.bw_kia_z] * 2 - a) < 2 && abs(level.bw_kic_h[1] * 2 - b) < 2)
        {
            return level.bw_kic_lst[level.bw_kic_i];
        }
    }
    return undefined;
}

bw_kib_givegun(w)
{
    level.bw_kia_p giveweapon(w);
    level.bw_kia_p givemaxammo(w);
    level.bw_kia_p switchtoweaponimmediate(w);
    wait 1.5;
    level.bw_kia_rs = level.bw_kia_rs + "in the hand " + getcompleteweaponname(level.bw_kia_p getcurrentweapon());
}
