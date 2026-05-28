# 2026-04-01T13:49:05.789260700
import vitis

client = vitis.create_client()
client.set_workspace(path="SANDS")

advanced_options = client.create_advanced_options_dict(dt_overlay="0")

platform = client.create_platform_component(name = "fm_search_platform",hw_design = "$COMPONENT_LOCATION/../../../Downloads/project_zcu102-20260223T234247Z-1-001/project_zcu102/design_1_wrapper.xsa",os = "standalone",cpu = "psu_cortexa53_0",domain_name = "standalone_psu_cortexa53_0",generate_dtb = False,advanced_options = advanced_options,architecture = "64-bit",compiler = "gcc")

comp = client.create_app_component(name="fm_search_app",platform = "$COMPONENT_LOCATION/../fm_search_platform/export/fm_search_platform/fm_search_platform.xpfm",domain = "standalone_psu_cortexa53_0")

vitis.dispose()

