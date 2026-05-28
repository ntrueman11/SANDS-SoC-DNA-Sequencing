# 2026-04-04T11:02:54.119591400
import vitis

client = vitis.create_client()
client.set_workspace(path="SANDS")

platform = client.get_component(name="fm_search_platform")
domain = platform.get_domain(name="standalone_psu_cortexa53_0")

status = domain.set_lib(lib_name="lwip220", path="E:\Xilinx\2025.1\Vitis\data\embeddedsw\ThirdParty\sw_services\lwip220_v1_2")

comp = client.create_app_component(name="TCP_app",platform = "$COMPONENT_LOCATION/../fm_search_platform/export/fm_search_platform/fm_search_platform.xpfm",domain = "standalone_psu_cortexa53_0")

status = platform.build()

vitis.dispose()

