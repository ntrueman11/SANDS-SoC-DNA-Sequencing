# 2026-04-09T22:11:18.741452300
import vitis

client = vitis.create_client()
client.set_workspace(path="SANDS")

platform = client.get_component(name="fm_search_platform")
status = platform.build()

comp = client.get_component(name="fm_search_appv2")
comp.build()

status = platform.build()

comp.build()

status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../../Downloads/project_zcu102-20260223T234247Z-1-001/project_zcu102/design_1_wrapper.xsa")

status = platform.build()

comp.build()

status = platform.build()

status = platform.build()

comp.build()

status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../../Downloads/project_zcu102-20260223T234247Z-1-001/project_zcu102/design_1_wrapper_2HPD.xsa")

status = platform.build()

status = platform.build()

comp.build()

status = platform.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../../Downloads/project_zcu102-20260223T234247Z-1-001/project_zcu102/design_1_wrapper.xsa")

status = platform.build()

status = comp.clean()

status = platform.build()

comp.build()

status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../../Downloads/project_zcu102-20260223T234247Z-1-001/project_zcu102/design_1_wrapper.xsa")

vitis.dispose()

