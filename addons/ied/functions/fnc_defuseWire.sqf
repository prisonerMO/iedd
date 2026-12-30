#include "..\script_component.hpp"
/*
 * Author: Prisoner, kolmipilot
 * Starts cutting a wire of an IED and returns to the defuse display when it is done.
 *
 * Arguments:
 * 0: Player <OBJECT>
 * 1: The IED object <OBJECT>
 * 2: The wire to cut <OBJECT>
 * 3: The order of the wire to cut <SCALAR>
 *
 * Return Value:
 * None
 *
 * Example:
 * [ace_player,_bombObj,_wire,0] call iedd_ied_fnc_defuseWire;
 *
 * Public: No
 */

params ["_player"];
TRACE_1("fnc_defuseWire",_this);

GVAR(defuseCutting) = true; // keeps the camera at the wires
closeDialog 2;
private _hasWpn = currentWeapon _player != "";
private _checkTime = [0,1.8] select (_hasWpn);
if (_hasWpn) then {
    [_player] call ace_weaponselect_fnc_putWeaponAway;
};
[{
    params ["_player","_bombObj","_wire","_order"];
    if (isNull _wire) exitWith {
        GVAR(defuseCutting) = false;
    };
    private _isEOD = [_player] call ace_common_fnc_isEOD || _player getUnitTrait "explosiveSpecialist";
    private _cutTime = ([GVAR(wireCutTime), GVAR(wireCutTimeEOD)] select _isEOD) max 1;
    private _failChance = [GVAR(failChance), GVAR(failChanceEOD)] select _isEOD;
    private _isFail = random 1 < _failChance;
    TRACE_3("Chance:",_cutTime,_failChance,_isFail);
    [
        _cutTime,
        [_player,_wire,_bombObj,_order,_isFail],
        {
            params ["_args"];
            _args call FUNC(cutWire);
            _args params ["_player","","_bombObj"];
            // Gives a wrong wire the time to set off the bomb
            [{
                call FUNC(openDefuse);
                GVAR(defuseCutting) = false;
            }, [_player,_bombObj], 0.5] call CBA_fnc_waitAndExecute;
        },
        {
            GVAR(defuseCutting) = false;
            if (GVAR(fail)) then {
                GVAR(fail) = false;
            };
        },
        "Working...",
        {
            params ["_args","_elapsedTime","_totalTime"];
            _args params ["","","_bombObj","","_isFail"];
            if (_isFail && _elapsedTime > _totalTime / 10 && !GVAR(fail)) then {
                GVAR(fail) = true;
                [QGVAR(sound), [QGVAR(fail1),_bombObj]] call CBA_fnc_globalEvent;
            };
            true;
        },
        ["isNotSwimming"]
    ] call ace_common_fnc_progressBar;
}, _this, _checkTime] call CBA_fnc_waitAndExecute;
