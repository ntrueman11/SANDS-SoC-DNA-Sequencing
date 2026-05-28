# 2026-04-04T19:15:25.507171600
import vitis

client = vitis.create_client()
client.set_workspace(path="SANDS")

platform = client.get_component(name="fm_search_platform")
status = platform.build()

comp = client.get_component(name="fm_search_app")
comp.build()

status = platform.build()

comp = client.get_component(name="TCP_app")
comp.build()

status = platform.build()

comp = client.get_component(name="fm_search_app")
comp.build()

status = platform.build()

comp.build()

vitis.dispose()

