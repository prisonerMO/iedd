#include "..\script_component.hpp"
/*
 * Author: OverlordZorn
 * Adds a number to a custom position name if the name is already taken.
 *
 * Arguments:
 * 0: Name <STRING>
 * 1: Names already in use <ARRAY of STRINGS>
 *
 * Return Value:
 * Unique name <STRING>
 *
 * Example:
 * ["Trunk", ["Trunk"]] call iedd_vbied_fnc_uniqueName; // "Trunk 2"
 *
 * Public: No
 */

params ["_name","_names"];
TRACE_1("fnc_uniqueName",_this);

private _unique = _name;
private _number = 1;
while {_unique in _names} do {
    _number = _number + 1;
    _unique = format ["%1 %2",_name,_number];
};
_unique
