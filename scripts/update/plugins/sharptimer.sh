PLUGIN_PATHS=(
    "game/csgo/addons/counterstrikesharp/gamedata"
    "game/csgo/addons/counterstrikesharp/plugins/disabled/SharpTimer"
    "game/csgo/addons/counterstrikesharp/shared/SharpTimerAPI"
    "game/csgo/cfg/SharpTimer"
)

plugin_assets() {
    echo "SharpTimer-v${NEW_VERSION}.zip"
}

plugin_preflight() {
    require_dir "game/csgo/addons/counterstrikesharp/gamedata"
    require_dir "game/csgo/addons/counterstrikesharp/plugins/disabled"
    require_dir "game/csgo/addons/counterstrikesharp/shared"
}

plugin_apply() {
    local x src_root f
    x=$(extract_asset "SharpTimer-*.zip")

    if [ -d "$x/addons" ]; then
        src_root="$x"
    else
        src_root=$(find "$x" -mindepth 1 -maxdepth 1 -type d | head -n 1)
    fi

    require_dir "$src_root/addons/counterstrikesharp/gamedata"
    require_dir "$src_root/addons/counterstrikesharp/plugins/SharpTimer"
    require_dir "$src_root/addons/counterstrikesharp/shared/SharpTimerAPI"
    require_dir "$src_root/cfg/SharpTimer"

    # Nur die .json-Datei(en) aus gamedata kopieren, ohne fremde gamedata-Dateien zu löschen
    for f in "$src_root/addons/counterstrikesharp/gamedata/"*.json; do
        [ -f "$f" ] && cp -f "$f" "game/csgo/addons/counterstrikesharp/gamedata/"
    done

    remove_path "game/csgo/addons/counterstrikesharp/plugins/disabled/SharpTimer"
    remove_path "game/csgo/addons/counterstrikesharp/shared/SharpTimerAPI"

    copy_dir "$src_root/addons/counterstrikesharp/plugins/SharpTimer" \
             "game/csgo/addons/counterstrikesharp/plugins/disabled/SharpTimer"
    copy_dir "$src_root/addons/counterstrikesharp/shared/SharpTimerAPI" \
             "game/csgo/addons/counterstrikesharp/shared/SharpTimerAPI"
    copy_dir "$src_root/cfg/SharpTimer" \
             "game/csgo/cfg/SharpTimer"

    remove_extracted "$x"
}
