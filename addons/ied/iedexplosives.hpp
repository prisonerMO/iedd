class DemoCharge_F;
class GVAR(Charge):DemoCharge_F
{
    author = AUTHOR;
    mapSize = 0.01;
    _generalMacro = "DemoCharge_F";
    scope = 1;
    scopeCurator = 0;
    icon = "iconExplosiveGP";
    ammo = QGVAR(Charge_Ammo);
    defaultMagazine = QGVAR(Charge_Mag);
    displayName = CSTRING(Charge_DisplayName);
    iedd_ied_defuseView[] = {270,-110,0.4};
    
};
