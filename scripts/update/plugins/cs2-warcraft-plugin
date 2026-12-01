PLUGIN_PATHS=(
    "game/csgo/addons/counterstrikesharp/plugins/disabled/WarcraftPlugin"
)

plugin_assets() {
    echo "warcraft-plugin-${NEW_VERSION}-win-x64.zip"
}

plugin_preflight() {
    require_dir "game/csgo/addons/counterstrikesharp/plugins/disabled/WarcraftPlugin"
}

plugin_apply() {
    local x
    x=$(extract_asset "warcraft-plugin-*-win-x64.zip")

    require_file "$x/WarcraftPlugin/WarcraftPlugin.dll"

    remove_path "game/csgo/addons/counterstrikesharp/plugins/disabled/WarcraftPlugin"
    copy_dir "$x/WarcraftPlugin" "game/csgo/addons/counterstrikesharp/plugins/disabled/WarcraftPlugin"

    remove_extracted "$x"
}
