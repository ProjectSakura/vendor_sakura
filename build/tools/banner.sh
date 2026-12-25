# Print final build artifacts first, before the ProjectSakura banner.
artifact_dir="${ANDROID_PRODUCT_OUT:-}"
if [ -d "${artifact_dir}" ]; then
    echo "Build artifacts:"
    for f in \
        "${artifact_dir}"/ProjectSakura-*.zip \
        "${artifact_dir}"/lineage_*-ota.zip \
        "${artifact_dir}"/boot.img \
        "${artifact_dir}"/init_boot.img \
        "${artifact_dir}"/vendor_boot.img \
        "${artifact_dir}"/dtbo.img \
        "${artifact_dir}"/recovery.img \
        "${artifact_dir}"/vbmeta.img \
        "${artifact_dir}"/vbmeta_system.img \
        "${artifact_dir}"/system.img \
        "${artifact_dir}"/system_ext.img \
        "${artifact_dir}"/product.img \
        "${artifact_dir}"/vendor.img \
        "${artifact_dir}"/odm.img \
        "${artifact_dir}"/system_dlkm.img \
        "${artifact_dir}"/vendor_dlkm.img; do
        [ -f "${f}" ] && printf '  %s (%s)\n' "${f}" "$(du -h "${f}" | cut -f1)"
    done
    for f in "${artifact_dir}"/ProjectSakura-*.zip.sha256sum; do
        [ -f "${f}" ] || continue
        echo "ROM SHA256:"
        cat "${f}"
    done
fi
echo

# Specify colors utilized in the terminal
ppl='\033[0;35m'   # magenta
pnk='\033[1;35m'   # bright pink
wht='\033[1;37m'   # bold white
cya='\033[0;36m'   # cyan
rst='\033[0m'

echo -e "${ppl}=========================================================================="
echo -e "${ppl}* ╔═╗ ╦═╗ ╔═╗   ╦ ╔═╗ ╔═╗ ╔╦╗"
echo -e "${ppl}* ╠═╝ ╠╦╝ ║ ║   ║ ║╣  ║    ║ "
echo -e "${ppl}* ╩   ╩╚═ ╚═╝ ╚═╝ ╚═╝ ╚═╝  ╩ "
echo -e "${pnk}*   ╔═╗ ╔═╗ ╦╔═ ╦ ╦ ╦═╗ ╔═╗"
echo -e "${pnk}*   ╚═╗ ╠═╣ ╠╩╗ ║ ║ ╠╦╝ ╠═╣"
echo -e "${pnk}*   ╚═╝ ╩ ╩ ╩ ╩ ╚═╝ ╩╚═ ╩ ╩"
echo -e "${wht}* by ${pnk}ArmSM"
echo -e "${ppl}* THANK YOU FOR BUILDING PROJECT SAKURA ${pnk}✿ ❀ ✿"
echo -e "${ppl}=========================================================================="
# OTA JSON is only available for official builds.
if grep -qx 'ro.sakura.display.version=OFFICIAL' "${OUT:-}/system/build.prop" 2>/dev/null; then
    echo -e "${cya}You can execute the createjson.sh in vendor/lineage/build/tools to generate an OTA json for pushing OTA updates.${rst}"
fi
