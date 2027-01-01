// Predefined VBIED positions, one class per vehicle model (p3d file name without the extension).
// name[] = {"Display name", {position}, {vectorDir}, {vectorUp}};
// Missions save name, so don't rename existing positions. The first position is the default.
class GVAR(positions) {
    class van_01_transport_f {
        front[] = {"Front", {-0.018, 1.325, -1.21}, {0, -1, 0}, {0, 0, 1}};
        center[] = {"Center", {0.563, -0.38, -0.989}, {0, -1, 0}, {0, 0, 1}};
        rearRight[] = {"Rear Right", {0.39, -2.725, -0.87}, {-1, 0, 0}, {0, 1, 0}};
        rearLeft[] = {"Rear Left", {-0.424, -2.72, -0.88}, {1, 0, 0}, {0, 1, 0}};
    };
    class van_01_box_f {
        front[] = {"Front", {-0.018, 1.175, -1.19}, {0, -1, 0}, {0, 0, 1}};
        center[] = {"Center", {0.563, -0.525, -0.989}, {0, -1, 0}, {0, 0, 1}};
        rearRight[] = {"Rear Right", {0.39, -2.87, -0.85}, {-1, 0, 0}, {0, 1, 0}};
        rearLeft[] = {"Rear Left", {-0.424, -2.87, -0.87}, {1, 0, 0}, {0, 1, 0}};
    };
    class van_01_fuel_f {
        front[] = {"Front", {-0.018, 1.19, -1.17}, {0, -1, 0}, {0, 0, 1}};
        center[] = {"Center", {0.34, -0.02, -1.12}, {-1, 0, 0.5}, {0, 1, 0}};
        rearRight[] = {"Rear Right", {0.39, -2.87, -0.9}, {-1, 0, 0}, {0, 1, 0}};
        rearLeft[] = {"Rear Left", {-0.424, -2.87, -0.9}, {1, 0, 0}, {0, 1, 0}};
    };
    class van_02_vehicle_f {
        frontLeft[] = {"Front left", {-0.65, 3.325, -0.8}, {1, 0, 0.5}, {0, 1, 0}};
        frontRight[] = {"Front right", {0.65, 3.325, -0.8}, {-1, 0, 0.5}, {0, 1, 0}};
        rearRight[] = {"Rear right", {0.708, -1.15, -0.78}, {-1, 0, 0}, {0, 1, 0}};
        rearLeft[] = {"Rear left", {-0.708, -1.15, -0.78}, {1, 0, 0}, {0, 1, 0}};
    };
    class truck_02_transport_f {
        front[] = {"Front", {-0.05, 2.57, -1.457}, {0, -1, 0}, {0, 0, 1}};
        centerRight[] = {"Center Right", {0.7, 0.515, -1.3}, {0, 1, 0}, {0, 0, 1}};
        centerLeft[] = {"Center Left", {-0.6, 0.375, -1.21}, {0, 1, 0}, {0, 0, 1}};
        rear[] = {"Rear", {0, -2.337, -1.36}, {0, 0, 0}, {0, 0, 0}};
    };
    class truck_02_covered_f: truck_02_transport_f {};
    class truck_02_fuel_f {
        front[] = {"Front", {-0.08, 2.57, -1.5}, {0, -1, 0}, {0, 0, 1}};
        centerRight[] = {"Center Right", {0.7, 0.515, -1.3}, {0, 1, 0}, {0, 0, 1}};
        centerLeft[] = {"Center Left", {-0.6, 0.367, -1.21}, {0, 1, 0}, {0, 0, 1}};
        rear[] = {"Rear", {-0.03, -2.336, -1.335}, {0, 0, 0}, {0, 0, 0}};
    };
    class truck_02_box_f {
        front[] = {"Front", {-0.075, 2.75, -1.49}, {0, -1, 0}, {0, 0, 1}};
        centerRight[] = {"Center Right", {0.6, 0.7, -1.22}, {0, 1, 0}, {0, 0, 1}};
        centerLeft[] = {"Center Left", {-0.6, 0.559, -1.25}, {0, 1, 0}, {0, 0, 1}};
        rear[] = {"Rear", {-0.029, -2.154, -1.35}, {0, 0, 0}, {0, 0, 0}};
    };
    class offroad_01_unarmed_f {
        frontLeft[] = {"Front left", {-0.282, 2.01, -1.05}, {1, 0, 0}, {0, 1, 0}};
        frontRight[] = {"Front right", {0.21, 2.01, -1.05}, {-1, 0, 0}, {0, 1, 0}};
        center[] = {"Center", {0.712, -0.7, -0.9}, {-1, 0, 0.17}, {0, 1, 0}};
        rear[] = {"Rear", {0, -2.217, -1.07}, {0, 1, 0.35}, {0.5, 0, 0}};
    };
    class offroad_01_repair_civ_f {
        frontLeft[] = {"Front left", {-0.29, 2.01, -1.07}, {1, 0, 0}, {0, 1, 0}};
        frontRight[] = {"Front right", {0.2, 2.01, -1.07}, {-1, 0, 0}, {0, 1, 0}};
        center[] = {"Center", {0.701, -0.7, -0.9}, {-1, 0, 0.17}, {0, 1, 0}};
        rear[] = {"Rear", {0, -2.217, -1.07}, {0, 1, 0.35}, {0.5, 0, 0}};
    };
    class offroad_01_covered_f {
        frontLeft[] = {"Front left", {-0.282, 2.15, -1.15}, {1, 0, 0}, {0, 1, 0}};
        frontRight[] = {"Front right", {0.21, 2.15, -1.15}, {-1, 0, 0}, {0, 1, 0}};
        center[] = {"Center", {0.711, -0.55, -1}, {-1, 0, 0.17}, {0, 1, 0}};
        rear[] = {"Rear", {0, -2.052, -1.17}, {0, 1, 0.35}, {0.5, 0, 0}};
    };
    class offroad_02_f {
        frontLeft[] = {"Front left", {-0.485, 1.8, -0.63}, {1, 0, 0.15}, {0, 1, 0}};
        frontRight[] = {"Front right", {0.397, 1.8, -0.63}, {-1, 0, 0.15}, {0, 1, 0}};
        rearLeft[] = {"Rear left", {-0.665, -0.9, -0.585}, {1, 0, 0}, {0, 1, 0}};
        rearRight[] = {"Rear right", {0.577, -0.9, -0.585}, {-1, 0, 0}, {0, 1, 0}};
    };
    class hatchback_01_f {
        front[] = {"Front", {0.07, 1.85, -0.985}, {0, 0, 1}, {0, -1, 0.5}};
        rearLeft[] = {"Rear left", {-0.35, -2.23, -0.945}, {0, 0, 1}, {1, 0, 0}};
        rearRight[] = {"Rear right", {0.3, -2.23, -0.945}, {0, 0, 1}, {-1, 0, 0}};
    };
    class kart_01_f {
        centerLeft[] = {"Center left", {-0.385, 0, -0.93}, {-1, 0, 0}, {0, 1, 0}};
        centerRight[] = {"Center right", {0.49, -0.079, -0.93}, {1, 0, 0}, {0, -1, 0}};
    };
    class quadbike_01_f {
        centerLeft[] = {"Center left", {-0.221, -0.2, -0.93}, {1, 0, 0}, {-1, 0, 1}};
        centerRight[] = {"Center right", {0.2, -0.2, -0.93}, {-1, 0, 0}, {-1, 0, 1}};
    };
    class suv_01_f {
        front[] = {"Front", {-0.15, 1.7, -1.115}, {0, 0, 1}, {0, -1, 0}};
        centerLeft[] = {"Center left", {-0.45, -0.3, -1.018}, {0, 0, 1}, {1, 0, 0}};
        centerRight[] = {"Center right", {0.45, -0.3, -1.018}, {0, 0, 1}, {-1, 0, 0}};
        rear[] = {"Rear", {-0.221, -2.2, -1.1}, {0, 0, 1}, {0, 1, 0}};
    };
    class tractor_01_f {
        front[] = {"Front", {0, 1.475, -1.13}, {0, 0, 1}, {1, 0, 0}};
        centerRight[] = {"Center right", {0.595, -0.08, -1.058}, {0, 0, 1}, {0, -1, 0}};
        centerLeft[] = {"Center left", {-0.595, -0.08, -1.058}, {0, 0, 1}, {0, -1, 0}};
        rear[] = {"Rear", {0.02, -0.9, -1.173}, {0, 0, 1}, {0, 1, 0}};
    };
};
