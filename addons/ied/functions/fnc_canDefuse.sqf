#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Check if the player can use the defuse display of the IED
 *
 * Arguments:
 * 0: Player <OBJECT>
 * 1: The IED object <OBJECT>
 *
 * Return Value:
 * True <BOOL> - Returns true if the display can be open.
 *
 * Example:
 * [ace_player,_bombObj] call iedd_ied_fnc_canDefuse;
 *
 * Public: No
 */

params ["_player","_bombObj"];

!isNull _bombObj && {
    _bombObj getVariable [QGVAR(bomb),false] && {
    _player distance _bombObj < DEFUSE_DISTANCE && {
    [_player] call ace_common_fnc_isAwake && {
    [_player] call FUNC(canDisarm) && {
    [_player,_bombObj,["isNotSwimming"]] call ace_common_fnc_canInteractWith}}}}};
