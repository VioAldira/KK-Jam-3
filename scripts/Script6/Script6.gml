function change_music(new_music) {
    // 1. Jika musik yang diminta SAMA dengan yang sedang diputar, jangan lakukan apa-apa.
    if (audio_is_playing(global.current_music) && audio_get_name(global.current_music) == audio_get_name(new_music)) {
        exit;
    }

    // 2. Hentikan musik yang sedang berjalan (jika ada).
    if (audio_is_playing(global.current_music)) {
        audio_stop_sound(global.current_music);
    }

    // 3. Putar musik baru dan buat agar berulang (looping).
    global.current_music = audio_play_sound(new_music, 1, true);
}