#define COMPONENT ied
#define COMPONENT_NAME "IEDD Notebook - IEDs"
#include "\x\iedd\addons\main\script_mod.hpp"
#include "\x\iedd\addons\main\script_debug.hpp"

//#define DISABLE_COMPILE_CACHE

#ifdef DEBUG_ENABLED_IED
    #define DEBUG_MODE_FULL
#endif

#ifdef DEBUG_SETTINGS_IED
    #define DEBUG_SETTINGS DEBUG_SETTINGS_IED
#endif

#include "\x\iedd\addons\main\script_macros.hpp"
#include "\x\iedd\addons\ied\script_macros_config.hpp"

#define DEFUSE_IDD_DISPLAY  95500
#define DEFUSE_DISTANCE     4
// Wires in the defuse display, in GUI_GRID_CENTER units
#define DEFUSE_WIRES_X      8.5
#define DEFUSE_WIRES_Y      5.5
#define DEFUSE_WIRES_W      23
#define DEFUSE_WIRES_H      14
