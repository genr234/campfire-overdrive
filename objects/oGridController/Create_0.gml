var cell_size = 16; 
var h_cells = room_width / cell_size;
var v_cells = room_height / cell_size;

global.grid = mp_grid_create(0, 0, h_cells, v_cells, cell_size, cell_size);

var map_id = layer_tilemap_get_id(layer_get_id("Collidables"));

for (var i = 0; i < h_cells; i++) {
    for (var j = 0; j < v_cells; j++) {
		
        var check_x = (i * cell_size) + (cell_size / 2);
        var check_y = (j * cell_size) + (cell_size / 2);
        
        var tile_data = tilemap_get_at_pixel(map_id, check_x, check_y);
        
        if (tile_data > 0) {
            mp_grid_add_cell(global.grid, i, j);
        }
    }
}
