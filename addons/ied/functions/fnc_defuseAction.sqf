#include "..\script_component.hpp"
/*
 * Author: Prisoner, kolmipilot
 * Saves the wires of an IED object for the defuse display.
 *
 * Arguments:
 * 0: The IED object to defuse <OBJECT>
 * 1: The wire set to use <ARRAY of NUMBERS>
 * 2: The text wire color + _text <STRING> 
 *
 * Return Value:
 * None
 *
 * Example:
 * [_bombObj,_wireSet,"Long"] call iedd_ied_fnc_defuseAction;
 *
 * Public: No
 */

params ["_bombObj","_wireSet","_text"];
TRACE_1("DefuseAction:",_this);

if (!hasInterface) exitWith {};
[{
    params ["_bombObj","_wireSet","_text"];
    TRACE_1("DefuseAction:",_this);
    if (isNull _bombObj) exitWith {};
    private _wires = _bombObj getVariable [QGVAR(wires),[]];
    private _defuseWires = [];
    {
        private _color = _wireSet #0 #_forEachIndex;
        private _order = _wireSet #1 #_forEachIndex;
        private _isExtra = _forEachIndex > 4;
        private _wireColor = localize format ["$STR_iedd_ied_Name_%1",_color];
        if (_isExtra) then {
            _wireColor = format ["%1 %2",_text,_wireColor];
        };
        _defuseWires pushBack [_x, _order, _color, format ["%1 %2",LLSTRING(Name_Cut),toLower _wireColor], _isExtra];
    } forEach _wires;
    // Shuffled so that the place in the display does not give the order away
    _bombObj setVariable [QGVAR(defuseWires), _defuseWires call BIS_fnc_arrayShuffle];
}, _this] call CBA_fnc_execNextFrame;
