// XEH_preInit.sqf
helmetfx_slots = [
    ["facewear", {params ["_unit"]; goggles _unit},   "CfgGlasses",  "Facewear"],
    ["helmet",   {params ["_unit"]; headgear _unit},  "CfgWeapons",  "Helmet"],
    ["uniform",  {params ["_unit"]; uniform _unit},   "CfgWeapons",  "Uniform"],
    ["nvg",      {params ["_unit"]; hmd _unit},       "CfgWeapons",  "NVG"],
    ["backpack", {params ["_unit"]; backpack _unit},  "CfgVehicles", "Backpack"],
    ["vest",     {params ["_unit"]; vest _unit},      "CfgWeapons",  "Vest"]
];

["helmetfx_enabled", "CHECKBOX",
    ["Enable Helmet FX", "Master switch. Off = No Processing."],
    ["HelmetFX", "General"], true, 0
] call CBA_fnc_addSetting;

["helmetfx_autoInstall", "CHECKBOX",
    ["Auto-install TeamSpeak plugin", "Checks for and installs TS3 plugin update on game join."],
    ["HelmetFX", "General"], true, 0
] call CBA_fnc_addSetting;

{
    _x params ["_slot", "_getter", "_root", "_title"];

    [
        format ["helmetfx_%1Enabled", _slot], "CHECKBOX",
        [format ["Enable %1 FX", _title], format ["Off = this slot is skipped entirely.", toLower _title]],
        ["HelmetFX", "Slots"], true, 1
    ] call CBA_fnc_addSetting;

    [
        format ["helmetfx_%1Chains", _slot], "EDITBOX",
        [format ["%1 Chains", _title], "classname=stage:key=val|stage:key=val;classname2=stage|... Search order: facewear, helmet, uniform, NVG, backpack, vest;"],
        ["HelmetFX", "Chains"], "", 1
    ] call CBA_fnc_addSetting;
} forEach helmetfx_slots;