#include "..\script_component.hpp"
/*
 * Author: Prisoner, kolmipilot
 * Saves the wires of an IED object for the defuse display and adds the defuse actions
 * that are used when the display is turned off.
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
        private _wireColor = localize format ["$STR_iedd_ied_Name_%1",_color];
        if (_forEachIndex > 4) then {
            _wireColor = format ["%1 %2",_text,_wireColor];
        };
        _defuseWires pushBack [_x, _order, format ["%1 %2",LLSTRING(Name_Cut),toLower _wireColor]];
    } forEach _wires;
    _bombObj setVariable [QGVAR(defuseWires), _defuseWires];

    private _condition = {
        params ["", "", "_actionParams"];
        _actionParams params ["_wire"];
        !GVAR(defuseGUI) && {!isNull _wire}
    };
    private _statement = {
        params ["_target", "_player", "_actionParams"];
        _actionParams params ["_wire", "_order"];
        [_player,_target,_wire,_order] call FUNC(defuseWire);
    };
    // Shuffled so that the place in the menu does not give the order away
    {
        _x params ["_wire", "_order", "_name"];
        private _action = [format [QGVAR(wire_%1),_order], _name, "", _statement, _condition, {}, [_wire,_order], "", 2, [false,false,false,false,false], {}] call ace_interact_menu_fnc_createAction;
        [_bombObj, 0, ["ACE_MainActions", "IEDD_DisarmMenu"], _action] call ace_interact_menu_fnc_addActionToObject;
    } forEach (_defuseWires call BIS_fnc_arrayShuffle);
}, _this] call CBA_fnc_execNextFrame;
