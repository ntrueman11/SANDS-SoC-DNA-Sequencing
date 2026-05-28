# 2026-04-09T00:57:49.362336200
import vitis

client = vitis.create_client()
client.set_workspace(path="SANDS")

platform = client.get_component(name="fm_search_platform")
status = platform.build()

comp = client.get_component(name="fm_search_app")
comp.build()

status = platform.build()

status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

comp = client.create_app_component(name="fm_search_appv2",platform = "$COMPONENT_LOCATION/../fm_search_platform/export/fm_search_platform/fm_search_platform.xpfm",domain = "standalone_psu_cortexa53_0")

status = platform.build()

comp = client.get_component(name="fm_search_appv2")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp = client.get_component(name="fm_search_app")
comp.build()

status = comp.clean()

status = platform.build()

comp.build()

status = platform.build()

comp = client.get_component(name="fm_search_appv2")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

vitis.dispose()

