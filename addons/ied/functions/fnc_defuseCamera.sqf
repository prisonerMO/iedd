#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Shows the wires of the IED from close up and finds the wire under the cursor.
 * Runs until the defuse display is closed and no wire is being cut.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call iedd_ied_fnc_defuseCamera;
 *
 * Public: No
 */

TRACE_1("fnc_defuseCamera",GVAR(defuseObject));

private _bombObj = GVAR(defuseObject);
private _view = getArray (configOf _bombObj >> QGVAR(defuseView));
if (count _view != 3) then {
    _view = [180,60,0.4];
};
GVAR(defuseView) = +_view;

// Middle of all wires, stays the same when some of them are cut
private _center = _bombObj getVariable QGVAR(defuseCenter);
private _useNVG = currentVisionMode ACE_player == 1;
private _light = "#lightpoint" createVehicleLocal [0,0,0];
_light setLightColor [1,0.95,0.85];
_light setLightAmbient [0.5,0.48,0.43];
_light setLightBrightness ([1,0] select _useNVG);
_light setLightAttenuation [0,0,0,0,1,2];

GVAR(defuseCamera) = "camera" camCreate [0,0,0];
GVAR(defuseCamera) cameraEffect ["Internal","Back"];
GVAR(defuseCamera) camSetFov 0.5;
GVAR(defuseCamera) camCommit 0;
showCinemaBorder false;
camUseNVG _useNVG;

[{
    params ["_args","_pfhID"];
    _args params ["_bombObj","_center","_view","_light"];
    private _display = findDisplay DEFUSE_IDD_DISPLAY;
    if ((isNull _display && {!GVAR(defuseCutting)}) || {!([ACE_player,_bombObj] call FUNC(canDefuse))}) exitWith {
        [_pfhID] call CBA_fnc_removePerFrameHandler;
        _display closeDisplay 2;
        deleteVehicle _light;
        camUseNVG false;
        GVAR(defuseCamera) cameraEffect ["Terminate","Back"];
        camDestroy GVAR(defuseCamera);
        GVAR(defuseCamera) = objNull;
    };

    // Turning the view with the right mouse button
    if (GVAR(defuseDrag) isNotEqualTo [] && {!isNull _display}) then {
        private _mouse = getMousePosition;
        private _moveX = _mouse #0 - GVAR(defuseDrag) #0;
        private _moveY = _mouse #1 - GVAR(defuseDrag) #1;
        GVAR(defuseDrag) = _mouse;
        private _startElevation = _view #1;
        GVAR(defuseView) params ["_dir","_elevation"];
        GVAR(defuseView) set [0, _dir + _moveX * 180];
        GVAR(defuseView) set [1, ((_elevation + _moveY * 90) max (_startElevation - 30)) min (_startElevation + 30)];
    };

    GVAR(defuseView) params ["_dir","_elevation","_distance"];
    private _offset = [cos _elevation * sin _dir, cos _elevation * cos _dir, sin _elevation];
    private _up = [-sin _elevation * sin _dir, -sin _elevation * cos _dir, cos _elevation];
    private _pos = _bombObj modelToWorldVisualWorld (_center vectorAdd (_offset vectorMultiply _distance));
    GVAR(defuseCamera) setPosASL _pos;
    GVAR(defuseCamera) setVectorDirAndUp [
        _bombObj vectorModelToWorldVisual (_offset vectorMultiply -1),
        _bombObj vectorModelToWorldVisual _up
    ];
    _light setPosASL _pos;

    if (isNull _display) exitWith {};

    // Wire closest to the cursor, the one in front if the cursor is on more than one
    private _mouse = getMousePosition;
    private _minRating = 1e10;
    private _hover = [];
    private _hoverPoints = [];
    {
        _x params ["_wire","_order","_name"];
        if (!isNull _wire) then {
            private _points = [_wire] call FUNC(wirePoints);
            {
                private _distance = vectorMagnitude [(_x #0 - _mouse #0) * pixelH / pixelW, _x #1 - _mouse #1, 0];
                private _rating = (_distance max DEFUSE_WIRE_RADIUS) + _x #2 / 10;
                if (_distance < DEFUSE_CURSOR_DISTANCE && {_rating < _minRating}) then {
                    _minRating = _rating;
                    _hover = [_wire,_order,_name];
                    _hoverPoints = _points;
                };
            } forEach _points;
        };
    } forEach (_bombObj getVariable [QGVAR(defuseWires),[]]);
    GVAR(defuseHover) = _hover;

    private _size = 0.7;
    {
        private _point = _hoverPoints param [_forEachIndex,[]];
        _x ctrlShow (_point isNotEqualTo []);
        if (_point isNotEqualTo []) then {
            _x ctrlSetPosition [
                _point #0 - _size / 2 * GUI_GRID_CENTER_W,
                _point #1 - _size / 2 * GUI_GRID_CENTER_H,
                _size * GUI_GRID_CENTER_W,
                _size * GUI_GRID_CENTER_H
            ];
            _x ctrlCommit 0;
        };
    } forEach (_display getVariable [QGVAR(dots),[]]);

    private _nameCtrl = _display displayCtrl DEFUSE_IDC_NAME;
    _nameCtrl ctrlShow (_hover isNotEqualTo []);
    if (_hover isNotEqualTo []) then {
        _nameCtrl ctrlSetText (_hover #2);
        _nameCtrl ctrlSetPosition [
            _mouse #0 + 1.2 * GUI_GRID_CENTER_W,
            _mouse #1 + 0.6 * GUI_GRID_CENTER_H,
            ctrlTextWidth _nameCtrl + GUI_GRID_CENTER_W,
            1.3 * GUI_GRID_CENTER_H
        ];
        _nameCtrl ctrlCommit 0;
    };
}, 0, [_bombObj,_center,_view,_light]] call CBA_fnc_addPerFrameHandler;
