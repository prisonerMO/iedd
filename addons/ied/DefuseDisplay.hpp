class RscText;
class RscButton;

class GVAR(defuseButton): RscButton {
    text = "";
    shadow = 0;
    colorText[] = {0,0,0,0};
    colorDisabled[] = {0,0,0,0};
    colorBackground[] = {0,0,0,0};
    colorBackgroundActive[] = {1,1,1,0.12};
    colorBackgroundDisabled[] = {0,0,0,0};
    colorFocused[] = {0,0,0,0};
    colorShadow[] = {0,0,0,0};
    colorBorder[] = {0,0,0,0};
    soundEnter[] = {"",0,1};
    soundPush[] = {"",0,1};
    soundClick[] = {"",0,1};
    soundEscape[] = {"",0,1};
};

class GVAR(defuseDisplay) {
    idd = DEFUSE_IDD_DISPLAY;
    movingEnable = 0;
    onLoad = QUOTE(call FUNC(defuseDisplay));

    class ControlsBackground {
        // Box
        class GVAR(shadow): RscText {
            idc = -1;
            colorBackground[] = {0,0,0,0.5};
            x = QUOTE(GUI_GRID_CENTER_X + 6.4 * GUI_GRID_CENTER_W);
            y = QUOTE(GUI_GRID_CENTER_Y + 2.4 * GUI_GRID_CENTER_H);
            w = QUOTE(28 * GUI_GRID_CENTER_W);
            h = QUOTE(21 * GUI_GRID_CENTER_H);
        };
        class GVAR(edgeDark): GVAR(shadow) {
            colorBackground[] = {0.13,0.14,0.13,1};
            x = QUOTE(GUI_GRID_CENTER_X + 6 * GUI_GRID_CENTER_W);
            y = QUOTE(GUI_GRID_CENTER_Y + 2 * GUI_GRID_CENTER_H);
        };
        class GVAR(edgeLight): GVAR(edgeDark) {
            colorBackground[] = {0.5,0.52,0.48,1};
            w = QUOTE(27.85 * GUI_GRID_CENTER_W);
            h = QUOTE(20.85 * GUI_GRID_CENTER_H);
        };
        class GVAR(edge): GVAR(shadow) {
            colorBackground[] = {0.3,0.32,0.29,1};
            x = QUOTE(GUI_GRID_CENTER_X + 6.15 * GUI_GRID_CENTER_W);
            y = QUOTE(GUI_GRID_CENTER_Y + 2.15 * GUI_GRID_CENTER_H);
            w = QUOTE(27.7 * GUI_GRID_CENTER_W);
            h = QUOTE(20.7 * GUI_GRID_CENTER_H);
        };
        // Inside of the box, dark at the top and on the left where the edge throws its shadow
        class GVAR(insideDark): GVAR(shadow) {
            colorBackground[] = {0.12,0.13,0.12,1};
            x = QUOTE(GUI_GRID_CENTER_X + 7.2 * GUI_GRID_CENTER_W);
            y = QUOTE(GUI_GRID_CENTER_Y + 3.2 * GUI_GRID_CENTER_H);
            w = QUOTE(25.6 * GUI_GRID_CENTER_W);
            h = QUOTE(18.6 * GUI_GRID_CENTER_H);
        };
        class GVAR(inside): GVAR(shadow) {
            colorBackground[] = {0.4,0.41,0.38,1};
            x = QUOTE(GUI_GRID_CENTER_X + 7.6 * GUI_GRID_CENTER_W);
            y = QUOTE(GUI_GRID_CENTER_Y + 3.6 * GUI_GRID_CENTER_H);
            w = QUOTE(25.1 * GUI_GRID_CENTER_W);
            h = QUOTE(18.1 * GUI_GRID_CENTER_H);
        };
        // Terminals
        class GVAR(terminalTop): GVAR(shadow) {
            colorBackground[] = {0.09,0.09,0.09,1};
            x = QUOTE(GUI_GRID_CENTER_X + 8.2 * GUI_GRID_CENTER_W);
            y = QUOTE(GUI_GRID_CENTER_Y + 4.4 * GUI_GRID_CENTER_H);
            w = QUOTE(23.6 * GUI_GRID_CENTER_W);
            h = QUOTE(2.2 * GUI_GRID_CENTER_H);
        };
        class GVAR(terminalBottom): GVAR(terminalTop) {
            y = QUOTE(GUI_GRID_CENTER_Y + 18.4 * GUI_GRID_CENTER_H);
        };
    };
};
