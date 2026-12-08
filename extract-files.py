#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils:../../../hardware/ayn/extract-utils-ext python3
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

import json

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

from extract_utils_ayn import (
    add_generated_mcuapp_firmware_txt,
)

namespace_imports = [
    'vendor/ayn/qcs8550-common',
]



def add_bottom_panel_sdr_color_modes(ctx, file, file_path, *args, **kwargs):
    # The bottom panel's calibration only has NATIVE and HDR modes, but the
    # HDR mode makes the composer advertise DISPLAY_P3, which SurfaceFlinger
    # then picks for SDR content and the lookup fails. Add SDR P3 and sRGB
    # modes built from the panel's own NATIVE mode, the way the top panel's
    # file builds its sRGB mode, so the colours on screen don't change.
    with open(file_path) as f:
        data = json.load(f)

    modes = data['ch13726a_video_mode_dsi_boe_panel_with_DSC']
    for name, primaries in (('P3', 'P3'), ('sRGB', 'sRGB')):
        if name in modes:
            continue
        mode = dict(modes['NATIVE'])
        mode['Applicability'] = {
            'ColorPrimaries': primaries,
            'GammaTransfer': 'sRGB',
            'RenderIntent': 1,
            'RenderIntentName': 'Standard',
        }
        modes[name] = mode

    with open(file_path, 'w') as f:
        json.dump(data, f, indent=4)


blob_fixups: blob_fixups_user_type = {
    'vendor/etc/display/qdcm_calib_data_ch13726a_video_mode_dsi_boe_panel_with_DSC.json': blob_fixup()
        .call(add_bottom_panel_sdr_color_modes, need_tmp_dir=False),
}  # fmt: skip

module = ExtractUtilsModule(
    'odin2thor',
    'ayn',
    blob_fixups=blob_fixups,
    namespace_imports=namespace_imports,
    add_firmware_proprietary_file=True,
)

add_generated_mcuapp_firmware_txt(module)

if __name__ == '__main__':
    utils = ExtractUtils.device_with_common(
        module, 'qcs8550-common', module.vendor
    )
    utils.run()
