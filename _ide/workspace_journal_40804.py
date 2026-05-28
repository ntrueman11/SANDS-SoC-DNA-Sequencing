# 2026-04-02T18:13:24.425931400
import vitis

client = vitis.create_client()
client.set_workspace(path="SANDS")

platform = client.get_component(name="fm_search_platform")
status = platform.build()

comp = client.get_component(name="fm_search_app")
comp.build()

status = platform.build()

comp.build()

comp = client.create_app_component(name="zynqmp_pmufw",platform = "$COMPONENT_LOCATION/../fm_search_platform/export/fm_search_platform/fm_search_platform.xpfm",domain = "standalone_psu_cortexa53_0")

client.delete_component(name="zynqmp_pmufw")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

domain = platform.add_domain(cpu = "psu_pmu_0",os = "standalone",name = "pmufw_domain",display_name = "pmufw_domain",generate_dtb = False,compiler = "gcc")

domain = platform.add_domain(cpu = "psu_pmu_0",os = "standalone",name = "pmufw",display_name = "pmufw",support_app = "zynqmp_pmufw",generate_dtb = False)

comp = client.create_app_component(name="zynqmp_pmufw",platform = "$COMPONENT_LOCATION/../fm_search_platform/export/fm_search_platform/fm_search_platform.xpfm",domain = "pmufw",template = "zynqmp_pmufw")

status = platform.build()

comp = client.get_component(name="zynqmp_pmufw")
comp.build()

status = platform.build()

comp = client.get_component(name="fm_search_app")
comp.build()

client.delete_component(name="zynqmp_pmufw")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

client.delete_component(name="componentName")

status = platform.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

domain = platform.get_domain(name="standalone_psu_cortexa53_0")

status = domain.set_lib(lib_name="xilffs", path="E:\Xilinx\2025.1\Vitis\data\embeddedsw\lib\sw_services\xilffs_v5_4")

status = platform.build()

status = domain.regenerate()

status = platform.build()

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

vitis.dispose()

