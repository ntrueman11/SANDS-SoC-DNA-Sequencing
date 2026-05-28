# 2026-04-02T19:54:36.648536800
import vitis

client = vitis.create_client()
client.set_workspace(path="SANDS")

platform = client.get_component(name="fm_search_platform")
status = platform.build()

comp = client.get_component(name="fm_search_app")
comp.build()

status = client.export_projects(components = ["fm_search_app", "fm_search_platform", "hls_component"], system_projects = [], include_build_dir = False, dest = "C:\Users\Nathan\Documents\SANDS\archive.zip")

status = platform.build()

comp.build()

