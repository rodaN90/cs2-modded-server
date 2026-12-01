PLUGIN_PATHS=(
    "game/csgo/addons/counterstrikesharp/configs/plugins/GG1MapChooser"
    "game/csgo/addons/counterstrikesharp/configs/plugins/MenuManagerCore"
    "game/csgo/addons/counterstrikesharp/configs/plugins/PMM_GG1MapChooser"
    "game/csgo/addons/counterstrikesharp/plugins/GameModeManager"
    "game/csgo/addons/counterstrikesharp/plugins/GG1MapChooser"
    "game/csgo/addons/counterstrikesharp/plugins/MenuManagerCore"
    "game/csgo/addons/counterstrikesharp/plugins/PMM_GG1MapChooser"
    "game/csgo/addons/counterstrikesharp/shared/GameModeManager.Shared"
    "game/csgo/addons/counterstrikesharp/shared/ggmcAPI"
    "game/csgo/addons/counterstrikesharp/shared/MenuManagerAPI"
    "game/csgo/cfg/actions/"
    "game/csgo/cfg/settings/"
    "game/csgo/cfg/warmup/"
)

plugin_assets() {
    echo "GameModeManager_v${NEW_VERSION}.zip"
}

plugin_preflight() {
    require_dir "game/csgo/addons/counterstrikesharp/configs/plugins/GG1MapChooser"
    require_dir "game/csgo/addons/counterstrikesharp/configs/plugins/MenuManagerCore"
    require_dir "game/csgo/addons/counterstrikesharp/configs/plugins/PMM_GG1MapChooser"
    require_dir "game/csgo/addons/counterstrikesharp/plugins/GameModeManager"
    require_dir "game/csgo/addons/counterstrikesharp/plugins/GG1MapChooser"
    require_dir "game/csgo/addons/counterstrikesharp/plugins/MenuManagerCore"
    require_dir "game/csgo/addons/counterstrikesharp/plugins/PMM_GG1MapChooser"
    require_dir "game/csgo/addons/counterstrikesharp/shared/GameModeManager.Shared"
    require_dir "game/csgo/addons/counterstrikesharp/shared/ggmcAPI"
    require_dir "game/csgo/addons/counterstrikesharp/shared/MenuManagerAPI"
}

plugin_apply() {
    local x
    x=$(extract_asset "GameModeManager_*.zip")

    # Configs
    copy_dir "$x/addons/counterstrikesharp/configs/plugins/GG1MapChooser" \
             "game/csgo/addons/counterstrikesharp/configs/plugins/GG1MapChooser"
    copy_dir "$x/addons/counterstrikesharp/configs/plugins/MenuManagerCore" \
             "game/csgo/addons/counterstrikesharp/configs/plugins/MenuManagerCore"
    copy_dir "$x/addons/counterstrikesharp/configs/plugins/PMM_GG1MapChooser" \
             "game/csgo/addons/counterstrikesharp/configs/plugins/PMM_GG1MapChooser"

    # Plugins
    copy_dir "$x/addons/counterstrikesharp/plugins/GameModeManager" \
             "game/csgo/addons/counterstrikesharp/plugins/GameModeManager"
    copy_dir "$x/addons/counterstrikesharp/plugins/GG1MapChooser" \
             "game/csgo/addons/counterstrikesharp/plugins/GG1MapChooser"
    copy_dir "$x/addons/counterstrikesharp/plugins/MenuManagerCore" \
             "game/csgo/addons/counterstrikesharp/plugins/MenuManagerCore"
    copy_dir "$x/addons/counterstrikesharp/plugins/PMM_GG1MapChooser" \
             "game/csgo/addons/counterstrikesharp/plugins/PMM_GG1MapChooser"

    # Shared
    copy_dir "$x/addons/counterstrikesharp/shared/GameModeManager.Shared" \
             "game/csgo/addons/counterstrikesharp/shared/GameModeManager.Shared"
    copy_dir "$x/addons/counterstrikesharp/shared/ggmcAPI" \
             "game/csgo/addons/counterstrikesharp/shared/ggmcAPI"
    copy_dir "$x/addons/counterstrikesharp/shared/MenuManagerAPI" \
             "game/csgo/addons/counterstrikesharp/shared/MenuManagerAPI"

    # CFG-Ordner
    copy_dir "$x/cfg/actions" \
             "game/csgo/cfg/actions"
    copy_dir "$x/cfg/settings" \
             "game/csgo/cfg/settings"
    copy_dir "$x/cfg/warmup" \
             "game/csgo/cfg/warmup"

    remove_extracted "$x"
}
