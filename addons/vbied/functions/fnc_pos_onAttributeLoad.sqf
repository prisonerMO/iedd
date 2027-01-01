#include "..\script_component.hpp"
/*
 * Author: Prisoner
 * Handles position on attribute load event.
 *
 * Arguments:
 * 0: Control <CONTROL>
 * 1: Value, name of the position or index in older missions <STRING, NUMBER>
 *
 * Return Value:
 * Set current selection of the control.
 *
 * Example:
 * [_control,_value] call iedd_vbied_fnc_pos_onAttributeLoad;
 *
 * Public: No
 */

params ["_control","_value"];
TRACE_1("fnc_pos_onAttributeLoad",_this);

private _ctrlCombo = _control controlsGroupCtrl 100;
_ctrlCombo lbAdd LLSTRING(NewUserPos);
_ctrlCombo lbSetTooltip [0,LLSTRING(NewUserPos_Tooltip)];
private _model = GVAR(preDefined) get "model";
private _index = _model select 0;
private _data = GVAR(preDefined) getOrDefault  [_index,[]];
private _count = count _data;
if (_count > 0) then {
    for "_i" from 0 to _count-1 do {
        private _position = _data get _i;
        _ctrlCombo lbAdd (_position get "text");
        _ctrlCombo lbSetData [_i+1,_position get "name"];
        _ctrlCombo lbSetValue [_i+1,_i];
        _ctrlCombo lbSetTooltip [_i+1,format [LLSTRING(PreDefinedPos_Tooltip)+" %1",_i+1]];
        //_ctrlCombo lbSetTooltip [_i,format ["PRE DEFINED Position %1",_i+1]];
    };
};
//_ctrlCombo lbAdd "NEW USER POS";
//_ctrlCombo lbSetTooltip [(lbSize _ctrlCombo)-1,"NEW USER POS"];
/**HERE GET USER DEFINED LIST**/
private _userModel = _model select 1;
private _userData  = GVAR(userDefined) getOrDefault [_userModel,[]];
private _countUser = count _userData;
if (_countUser > 0) then {
    private _dataCount = _countUser - 1;
    for "_i" from 0 to _dataCount do {
        private _posData = _userData get _i;
        private _userName = _posData get "text";
        private _id = _i+_count+1;
        _ctrlCombo lbAdd _userName;
        _ctrlCombo lbSetTooltip [_id,format [LLSTRING(UserDefinedPos_Tooltip)+" %1",_i+1]];
        _ctrlCombo lbSetData [_id,CUSTOM_PREFIX + _userName];
        _ctrlCombo lbSetValue [_id,_i];
    };
};
//_ctrlCombo lbSetCurSel (parseNumber (_count > 0));
private _selected = -1;
if (_value isEqualType 0) then {
    // Default value and older missions
    if (_value >= 0 && {_value < lbSize _ctrlCombo}) then {_selected = _value};
    _value = str _value;
} else {
    for "_i" from 0 to (lbSize _ctrlCombo - 1) do {
        if ((_ctrlCombo lbData _i) isEqualTo _value) exitWith {_selected = _i};
    };
};
if (_selected < 0) then {
    // Keep the saved name and coordinates if the position doesn't exist here, for example a custom position of another player
    private _name = if (CUSTOM_PREFIX in _value) then {_value select [count CUSTOM_PREFIX]} else {_value};
    _selected = _ctrlCombo lbAdd format [LLSTRING(PosNotFound),_name];
    _ctrlCombo lbSetTooltip [_selected,LLSTRING(PosNotFound_Tooltip)];
    _ctrlCombo lbSetData [_selected,_value];
    _ctrlCombo lbSetValue [_selected,-1];
};
_ctrlCombo lbSetCurSel _selected;

