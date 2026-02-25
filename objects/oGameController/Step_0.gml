global.game_time++;

if (global.game_time mod (room_speed * 10) == 0) {
    with (oEnemy) {
        move_speed += 0.05;
    }
}

if (global.game_time >= global.win_time) {
    show_message("You Survived!");
    room_restart();
}

if (!global.game_over) {

    global.game_time++;

    spawn_timer++;
    difficulty_timer++;

    if (spawn_timer >= spawn_interval) {
        spawn_timer = 0;
        instance_create_depth(room_width/2, room_height/2, 0, oEnemy);
    }

    if (difficulty_timer >= room_speed * 10) {
        difficulty_timer = 0;

        if (spawn_interval > 30)
            spawn_interval -= 10;

        with (oEnemy) {
            move_speed += 0.1;
        }
    }
}