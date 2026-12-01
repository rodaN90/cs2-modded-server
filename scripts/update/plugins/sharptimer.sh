PLUGIN_PATHS=(
    "game/csgo/addons/counterstrikesharp/gamedata"
    "game/csgo/addons/counterstrikesharp/plugins/disabled/SharpTimer"
    "game/csgo/addons/counterstrikesharp/shared/SharpTimerAPI"
)

plugin_assets() {
    echo "RetakesPlugin-${NEW_VERSION}.zip"
}

plugin_preflight() {
    require_dir "game/csgo/addons/counterstrikesharp/gamedata"
    require_dir "game/csgo/addons/counterstrikesharp/plugins/disabled"
    require_dir "game/csgo/addons/counterstrikesharp/shared"
}

plugin_apply() {
    local x
    x=$(extract_asset "SharpTimer-*.zip")

    require_dir "$x/addons/counterstrikesharp/plugins/SharpTimer"
    require_dir "$x/addons/counterstrikesharp/shared/SharpTimerAPI"

    remove_path "game/csgo/addons/counterstrikesharp/plugins/disabled/SharpTimer"
    remove_path "game/csgo/addons/counterstrikesharp/shared/SharpTimerAPI"

    copy_dir "$x/addons/counterstrikesharp/plugins/SharpTimer" \
             "game/csgo/addons/counterstrikesharp/plugins/disabled/SharpTimer"
    copy_dir "$x/addons/counterstrikesharp/shared/SharpTimerAPI" \
             "game/csgo/addons/counterstrikesharp/shared/SharpTimerAPI"

    remove_extracted "$x"
}
