#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Handles the mouse in the defuse display
 *
 * Arguments:
 * 0: Display <DISPLAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_display] call iedd_ied_fnc_defuseDisplay;
 *
 * Public: No
 */

params ["_display"];
TRACE_1("fnc_defuseDisplay",_this);

GVAR(defuseHover) = [];
GVAR(defuseDrag) = [];

// Marks on the wire under the cursor
private _dots = [];
for "_i" from 1 to DEFUSE_DOTS do {
    private _dot = _display ctrlCreate ["RscPicture", -1];
    _dot ctrlSetText "\a3\ui_f\data\igui\rscingameui\rscunitinfoairrtdfull\whitedot_ca.paa";
    _dot ctrlSetTextColor [1,1,1,0.55];
    _dots pushBack _dot;
};
_display setVariable [QGVAR(dots), _dots];

_display displayAddEventHandler ["MouseButtonDown", {
    params ["","_button"];
    if (_button == 1) exitWith {
        GVAR(defuseDrag) = getMousePosition;
    };
    if (_button == 0 && {GVAR(defuseHover) isNotEqualTo []}) then {
        GVAR(defuseHover) params ["_wire","_order"];
        [ACE_player,GVAR(defuseObject),_wire,_order] call FUNC(defuseWire);
    };
}];
_display displayAddEventHandler ["MouseButtonUp", {
    params ["","_button"];
    if (_button == 1) then {
        GVAR(defuseDrag) = [];
    };
}];
_display displayAddEventHandler ["MouseZChanged", {
    params ["","_scroll"];
    private _distance = GVAR(defuseView) #2;
    GVAR(defuseView) set [2, ((_distance - _scroll * 0.02) max 0.2) min 0.7];
}];

if (isNull GVAR(defuseCamera)) then {
    call FUNC(defuseCamera);
};
