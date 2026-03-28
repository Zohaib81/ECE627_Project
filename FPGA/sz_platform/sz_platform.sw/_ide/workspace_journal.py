# 2026-03-23T19:28:55.968613600
import vitis

client = vitis.create_client()
client.set_workspace(path="sz_platform.sw")

platform = client.create_platform_component(name = "sz_design_wrapper",hw_design = "$COMPONENT_LOCATION/../../sz_design_wrapper.xsa",os = "standalone",cpu = "psu_cortexa53_0",domain_name = "standalone_psu_cortexa53_0")

platform = client.get_component(name="sz_design_wrapper")
status = platform.build()

comp = client.create_app_component(name="hello_world",platform = "$COMPONENT_LOCATION/../sz_design_wrapper/export/sz_design_wrapper/sz_design_wrapper.xpfm",domain = "standalone_psu_cortexa53_0",template = "hello_world")

status = platform.build()

comp = client.get_component(name="hello_world")
comp.build()

vitis.dispose()

