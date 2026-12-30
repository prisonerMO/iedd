class RscText;

class GVAR(defuseDisplay) {
    idd = DEFUSE_IDD_DISPLAY;
    movingEnable = 0;
    onLoad = QUOTE(call FUNC(defuseDisplay));

    class ControlsBackground {
        class GVAR(defuseHint): RscText {
            idc = -1;
            style = ST_CENTER;
            text = CSTRING(Defuse_Hint);
            sizeEx = QUOTE(0.9 * GUI_GRID_CENTER_H);
            colorBackground[] = {0,0,0,0.5};
            x = QUOTE(0.5 - 15 * GUI_GRID_CENTER_W);
            y = QUOTE(safezoneY + safezoneH - 2.5 * GUI_GRID_CENTER_H);
            w = QUOTE(30 * GUI_GRID_CENTER_W);
            h = QUOTE(1.3 * GUI_GRID_CENTER_H);
        };
    };
    class Controls {
        class GVAR(defuseName): RscText {
            idc = DEFUSE_IDC_NAME;
            style = ST_CENTER;
            shadow = 0;
            colorBackground[] = {0,0,0,0.7};
            sizeEx = QUOTE(GUI_GRID_CENTER_H);
            x = 0;
            y = 0;
            w = 0;
            h = 0;
        };
    };
};
