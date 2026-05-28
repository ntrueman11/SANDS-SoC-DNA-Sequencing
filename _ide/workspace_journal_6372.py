# 2026-04-04T12:19:22.923579900
import vitis

client = vitis.create_client()
client.set_workspace(path="SANDS")

platform = client.get_component(name="fm_search_platform")
status = platform.build()

comp = client.get_component(name="TCP_app")
comp.build()

vitis.dispose()

vitis.dispose()

