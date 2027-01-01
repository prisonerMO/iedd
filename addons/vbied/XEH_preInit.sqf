#include "script_component.hpp"

ADDON = false;

PREP_RECOMPILE_START;
#include "XEH_PREP.hpp"
PREP_RECOMPILE_END;
if (isServer) then {
    [QGVAR(box), "Deleted", {(_this select 0) call FUNC(deleted)}, true, [], true] call CBA_fnc_addClassEventHandler;
    GVAR(bombs) = [];
};
GVAR(userDefined) = profileNamespace getVariable [QGVAR(userDefined), createHashMap];
// Missions save custom positions by name, so names have to be unique per model
{
    private _positions = _y;
    private _keys = keys _positions;
    _keys sort true;
    private _names = [];
    {
        private _position = _positions get _x;
        private _name = [_position get "text", _names] call FUNC(uniqueName);
        _position set ["text", _name];
        _names pushBack _name;
    } forEach _keys;
} forEach GVAR(userDefined);
if (isNil QGVAR(preDefined)) then {GVAR(preDefined) = createHashMap};
{
    private _model = toLowerANSI (configName _x + ".p3d");
    {
        (getArray _x) params ["_text", "_pos", "_dir", "_up"];
        [_model, _forEachIndex, _pos, _dir, _up, _text, configName _x] call FUNC(preDefined);
    } forEach configProperties [_x, "isArray _x"];
} forEach ("true" configClasses (configFile >> QGVAR(positions)));

#include "initSettings.inc.sqf"
ADDON = true;
