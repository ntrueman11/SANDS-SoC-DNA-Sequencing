# 2026-04-10T20:37:10.804924800
import vitis

client = vitis.create_client()
client.set_workspace(path="SANDS")

platform = client.get_component(name="fm_search_platform")
status = platform.build()

status = platform.build()

comp = client.get_component(name="fm_search_appv2")
comp.build()

vitis.dispose()

