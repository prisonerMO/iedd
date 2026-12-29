#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Draws the wires in the defuse display and keeps them up to date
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

private _bombObj = GVAR(defuseObject);
private _defuseWires = _bombObj getVariable [QGVAR(defuseWires),[]];
private _laneWidth = DEFUSE_WIRES_W / (count _defuseWires max 1);

private _fnc_dot = {
    params ["_x0","_y0","_size","_color"];
    private _ctrl = _display ctrlCreate ["RscPicture", -1];
    _ctrl ctrlSetText "\a3\ui_f\data\igui\rscingameui\rscunitinfoairrtdfull\whitedot_ca.paa";
    _ctrl ctrlSetTextColor _color;
    _ctrl ctrlSetPosition [
        GUI_GRID_CENTER_X + (_x0 - _size / 2) * GUI_GRID_CENTER_W,
        GUI_GRID_CENTER_Y + (_y0 - _size / 2) * GUI_GRID_CENTER_H,
        _size * GUI_GRID_CENTER_W,
        _size * GUI_GRID_CENTER_H
    ];
    _ctrl ctrlCommit 0;
    _ctrl
};

// Screws in the corners of the box
{
    (_x + [0.8,[0.12,0.12,0.12,1]]) call _fnc_dot;
    (_x + [0.65,[0.5,0.5,0.48,1]]) call _fnc_dot;
} forEach [[6.7,2.7],[33.3,2.7],[6.7,22.3],[33.3,22.3]];

private _wireCtrls = [];
{
    _x params ["_wire","_order","_colorName","_tooltip","_isExtra"];
    private _center = DEFUSE_WIRES_X + (_forEachIndex + 0.5) * _laneWidth;
    private _color = switch (_colorName) do {
        case "Red": {[0.75,0.07,0.05]};
        case "Green": {[0.08,0.45,0.12]};
        case "Yellow": {[0.9,0.72,0.08]};
        case "Blue": {[0.08,0.24,0.75]};
        default {[0.06,0.06,0.06]};
    };

    // Shape of the wire: [sideways, waves]
    private _shape = [[0.45,1],[[1,2],[0.1,1]] select (typeOf _bombObj == QGVAR(Charge))] select _isExtra;
    _shape params ["_side","_waves"];
    if (_forEachIndex % 2 == 1) then {
        _side = -_side;
    };

    // Controls of the middle that go away with a cut, of the bare ends, and of the cover over these ends
    private _middle = [];
    private _ends = [];
    private _covers = [];
    {
        _x params ["_size","_offset","_layerColor","_dots"];
        for "_i" from 0 to _dots do {
            private _part = _i / _dots;
            private _ctrl = [
                _center + _side * sin (360 * _waves * _part) + _offset,
                DEFUSE_WIRES_Y + DEFUSE_WIRES_H * _part,
                _size,
                _layerColor + [1]
            ] call _fnc_dot;
            private _distance = abs (_part - 0.5);
            if (_distance < 0.07) then {
                _middle pushBack _ctrl;
            } else {
                if (_distance < 0.11) then {
                    [_covers, _ends] select (_size == 0.65) pushBack _ctrl;
                };
            };
        };
    } forEach [
        [0.85, 0, _color vectorMultiply 0.4, 50],
        [0.65, 0, _color, 60],
        [0.25, -0.1, (_color vectorMultiply 0.6) vectorAdd [0.3,0.3,0.3], 100]
    ];

    // Screws of the terminals
    {
        [_center, _x, 1.3, [0.3,0.24,0.1,1]] call _fnc_dot;
        [_center, _x, 1.1, [0.7,0.58,0.3,1]] call _fnc_dot;
    } forEach [DEFUSE_WIRES_Y, DEFUSE_WIRES_Y + DEFUSE_WIRES_H];

    private _button = _display ctrlCreate [QGVAR(defuseButton), -1];
    _button ctrlSetPosition [
        GUI_GRID_CENTER_X + (_center - _laneWidth / 2) * GUI_GRID_CENTER_W,
        GUI_GRID_CENTER_Y + DEFUSE_WIRES_Y * GUI_GRID_CENTER_H,
        _laneWidth * GUI_GRID_CENTER_W,
        DEFUSE_WIRES_H * GUI_GRID_CENTER_H
    ];
    _button ctrlCommit 0;
    _button ctrlSetTooltip _tooltip;
    _button setVariable [QGVAR(params), [_bombObj,_wire,_order]];
    // Not ButtonClick, it would also cut a wire with the space or enter key
    _button ctrlAddEventHandler ["MouseButtonDown", {
        params ["_button","_mouseButton"];
        if (_mouseButton != 0) exitWith {};
        (_button getVariable QGVAR(params)) params ["_bombObj","_wire","_order"];
        [ACE_player,_bombObj,_wire,_order] call FUNC(defuseWire);
    }];
    _wireCtrls pushBack [_wire,_button,_middle + _covers,_ends];
} forEach _defuseWires;

[{
    params ["_args","_pfhID"];
    _args params ["_display","_bombObj","_wireCtrls"];
    if (isNull _display) exitWith {
        [_pfhID] call CBA_fnc_removePerFrameHandler;
    };
    if !([ACE_player,_bombObj] call FUNC(canDefuse)) exitWith {
        [_pfhID] call CBA_fnc_removePerFrameHandler;
        _display closeDisplay 2;
    };
    {
        _x params ["_wire","_button","_hide","_ends"];
        if (isNull _wire && {ctrlShown _button}) then {
            _button ctrlShow false;
            {_x ctrlShow false} forEach _hide;
            {_x ctrlSetTextColor [0.72,0.42,0.2,1]} forEach _ends;
        };
    } forEach _wireCtrls;
}, 0, [_display,_bombObj,_wireCtrls]] call CBA_fnc_addPerFrameHandler;
