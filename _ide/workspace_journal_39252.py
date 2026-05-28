# 2026-04-09T18:10:20.064607700
import vitis

client = vitis.create_client()
client.set_workspace(path="SANDS")

platform = client.get_component(name="fm_search_platform")
status = platform.build()

comp = client.get_component(name="fm_search_appv2")
comp.build()

status = platform.build()

comp.build()

vitis.dispose()

vitis.dispose()

