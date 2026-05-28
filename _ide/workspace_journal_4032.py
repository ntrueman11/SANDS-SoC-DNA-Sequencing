# 2026-04-10T03:19:29.509860
import vitis

client = vitis.create_client()
client.set_workspace(path="SANDS")

platform = client.get_component(name="fm_search_platform")
status = platform.build()

comp = client.get_component(name="fm_search_appv2")
comp.build()

client.delete_component(name="TCP_app")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="fm_search_app")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

vitis.dispose()

