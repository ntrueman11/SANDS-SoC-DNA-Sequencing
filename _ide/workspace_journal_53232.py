# 2026-04-10T14:10:48.873923500
import vitis

client = vitis.create_client()
client.set_workspace(path="SANDS")

client.delete_component(name="fm_search_app")

client.delete_component(name="TCP_app")

client.delete_component(name="TCP_app")

client.delete_component(name="fm_search_app")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

platform = client.get_component(name="fm_search_platform")
status = platform.build()

status = platform.build()

comp = client.get_component(name="fm_search_appv2")
comp.build()

status = platform.build()

comp.build()

domain = platform.get_domain(name="standalone_psu_cortexa53_0")

status = domain.set_config(option = "lib", param = "lwip220_tcp_snd_buf", value = "65535", lib_name="lwip220")

status = domain.set_config(option = "lib", param = "lwip220_tcp_wnd", value = "65535", lib_name="lwip220")

status = domain.set_config(option = "lib", param = "lwip220_pbuf_pool_size", value = "512", lib_name="lwip220")

status = platform.build()

status = domain.set_config(option = "lib", param = "lwip220_memp_n_tcp_seg", value = "1024", lib_name="lwip220")

status = platform.build()

status = platform.build()

comp.build()

status = platform.build()

status = platform.build()

comp.build()

vitis.dispose()

