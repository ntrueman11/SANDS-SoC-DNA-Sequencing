# 2026-04-04T19:08:12.922116500
import vitis

client = vitis.create_client()
client.set_workspace(path="Vitis")

platform = client.get_component(name="fm_search_platform")
status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../../../Downloads/project_zcu102-20260223T234247Z-1-001/project_zcu102/design_1_wrapper.xsa")

vitis.dispose()

