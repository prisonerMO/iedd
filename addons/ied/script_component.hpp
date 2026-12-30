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

#define DEFUSE_IDD_DISPLAY      95500
#define DEFUSE_IDC_NAME         95501
#define DEFUSE_DISTANCE         4
#define DEFUSE_CURSOR_DISTANCE  0.05
#define DEFUSE_WIRE_RADIUS      0.012
#define DEFUSE_DOTS             17
