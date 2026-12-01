PLUGIN_PATHS=(
    "game/csgo/addons/counterstrikesharp/plugins/disabled/Advertisement"
)

plugin_assets() {
    echo "Advertisement.zip"
}

plugin_preflight() {
    require_dir "game/csgo/addons/counterstrikesharp/plugins/disabled"
}

plugin_apply() {
    local x
    x=$(extract_asset "Advertisement.zip")

    require_dir "$x/addons/counterstrikesharp/plugins/Advertisement"

    remove_path "game/csgo/addons/counterstrikesharp/plugins/disabled/Advertisement"

    copy_dir "$x/addons/counterstrikesharp/plugins/Advertisement" \
             "game/csgo/addons/counterstrikesharp/plugins/disabled/Advertisement"

    remove_extracted "$x"
}
