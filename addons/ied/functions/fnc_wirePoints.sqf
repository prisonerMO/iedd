#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Returns the places on the screen along a wire and how far they are from the camera
 *
 * Arguments:
 * 0: Wire <OBJECT>
 *
 * Return Value:
 * Positions on the screen with the distance <ARRAY of [x, y, distance]>
 *
 * Example:
 * [_wire] call iedd_ied_fnc_wirePoints;
 *
 * Public: No
 */

params ["_wire"];

// Middle of the wire in the models, [y, z]
private _line = switch (toLowerANSI (getModelInfo _wire #0)) do {
    case "iedd_wire_c.p3d": {
        [[-0.032,0.075],[-0.004,0.071],[0.018,0.062],[0.027,0.04],[0.026,0],[0.024,-0.04],[0.01,-0.062],[-0.008,-0.071],[-0.032,-0.075]]
    };
    case "iedd_wire_corner.p3d": {
        [[-0.026,0.026],[0.001,0.027],[0.012,0.022],[0.02,0.011],[0.02,-0.025]]
    };
    case "iedd_wire_l.p3d": {
        [[-0.028,0.073],[-0.001,0.073],[0.014,0.066],[0.018,0.05],[0.014,0.02],[0.021,-0.017],[0.023,-0.034],[0.022,-0.077]]
    };
    default {
        [[0,0.096],[-0.002,0.06],[0,0.02],[0.002,-0.013],[0.003,-0.031],[0,-0.069],[0.002,-0.1]]
    };
};

private _cameraPos = ASLToAGL getPosASL GVAR(defuseCamera);
private _points = [];
{
    _x params ["_fromY","_fromZ"];
    (_line param [_forEachIndex + 1, _x]) params ["_toY","_toZ"];
    {
        private _pos = _wire modelToWorldVisual [0, linearConversion [0,1,_x,_fromY,_toY], linearConversion [0,1,_x,_fromZ,_toZ]];
        private _point = worldToScreen _pos;
        if (_point isNotEqualTo []) then {
            _points pushBack (_point + [_pos distance _cameraPos]);
        };
    } forEach ([[0,0.5],[0]] select (_forEachIndex == count _line - 1));
} forEach _line;
_points
