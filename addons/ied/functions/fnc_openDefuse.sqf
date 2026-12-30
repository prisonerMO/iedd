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

if (!GVAR(defuseGUI)) exitWith {};
if (dialog || {_player != ACE_player || {!([_player,_bombObj] call FUNC(canDefuse))}}) exitWith {};
if (_bombObj getVariable [QGVAR(defuseWires),[]] isEqualTo []) exitWith {TRACE_1("No wires saved on object.",_bombObj);};
if (isNil {_bombObj getVariable QGVAR(defuseCenter)}) then {
    private _wires = (_bombObj getVariable [QGVAR(wires),[]]) select {!isNull _x};
    private _center = [0,0,0];
    {
        _center = _center vectorAdd (_bombObj worldToModelVisual (_x modelToWorldVisual [0,0,0]));
    } forEach _wires;
    _bombObj setVariable [QGVAR(defuseCenter), _center vectorMultiply (1 / (count _wires max 1))];
};
GVAR(defuseObject) = _bombObj;
createDialog QGVAR(defuseDisplay);
