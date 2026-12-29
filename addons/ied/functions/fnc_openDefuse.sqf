#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Opens the defuse display of an IED
 *
 * Arguments:
 * 0: Player <OBJECT>
 * 1: The IED object <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [ace_player,_bombObj] call iedd_ied_fnc_openDefuse;
 *
 * Public: No
 */

params ["_player","_bombObj"];
TRACE_1("fnc_openDefuse",_this);

if (dialog || {_player != ACE_player || {!([_player,_bombObj] call FUNC(canDefuse))}}) exitWith {};
if (_bombObj getVariable [QGVAR(defuseWires),[]] isEqualTo []) exitWith {TRACE_1("No wires saved on object.",_bombObj);};
GVAR(defuseObject) = _bombObj;
createDialog QGVAR(defuseDisplay);
