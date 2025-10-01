if (state == "wait_for_coffee" && !other.has_received_coffee && global.current_npc == id && npc_id == 2) {

    global.score += 15000; // <- Atur skor untuk Macchiatto
    audio_play_sound(Chaching, 1, false);

    // Hancurkan objek Macchiatto yang diseret
    with (other) {
        has_received_coffee = true; // Tandai agar tidak bisa diberi lagi
        instance_destroy();
    }

    // Buat NPC pergi setelah menerima pesanan
    frame     = 0;
    start_x   = x;
    end_x     = x - 960; // Arah pergi (ke kiri)
    duration  = 120;
    state     = "exit_move";
}