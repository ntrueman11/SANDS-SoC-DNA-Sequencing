# 2026-04-10T13:54:38.257641
import vitis

client = vitis.create_client()
client.set_workspace(path="SANDS")

platform = client.get_component(name="fm_search_platform")
status = platform.build()

comp = client.get_component(name="fm_search_appv2")
comp.build()

vitis.dispose()

