path_timer -= 1;

if (path_timer <= 0) {
    path_timer = repath_time;

    if (instance_exists(oPlayer)) {
        if (mp_grid_path(global.grid, path, x, y, oPlayer.x, oPlayer.y, true)) {
            path_start(path, move_speed, path_action_stop, true);
        }
    }
}

var sep_radius = 24;
var push_x = 0;
var push_y = 0;

with (oEnemy) {
    if (id != other.id) {
        var dist = point_distance(x, y, other.x, other.y);
        if (dist < sep_radius && dist > 0) {
            var dir = point_direction(x, y, other.x, other.y);
            push_x += lengthdir_x(0.3, dir);
            push_y += lengthdir_y(0.3, dir);
        }
    }
}

x += push_x;
y += push_y;