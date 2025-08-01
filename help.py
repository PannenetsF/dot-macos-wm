import os
import json

# exec "system_profiler SPDisplaysDataType -json" the output to a temp str

dist_str = os.popen("system_profiler SPDisplaysDataType -json").read()
dist_dict = json.loads(dist_str)

as_str = os.popen("aerospace list-monitors --json").read()
as_dict = json.loads(as_str)
name2aid = {d["monitor-name"]: d["monitor-id"] for d in as_dict}

aid2did = {}

_SPEC_DEFAULT_SCREEN = "spdisplays_built-in-liquid-retina-xdr"
displays = dist_dict["SPDisplaysDataType"][0]["spdisplays_ndrvs"]
for did, d in enumerate(displays, 1):
    name = (
        "Built-in Retina Display"
        if d.get("spdisplays_display_type", "") == "spdisplays_built-in-liquid-retina-xdr"
        else d["_name"]
    )
    aid = name2aid.get(name, None)
    assert aid is not None, f"Cannot find {name} in aerospace list-monitors"
    aid2did[aid] = did

# print(aid2did)

# then write a bash func that takes an aid and returns the did
# do it like
# if xx == yy: return zz
script = """
function get_did() {
"""
for aid, did in aid2did.items():
    script += f'    if [ "$1" = "{aid}" ]; then\n'
    script += f"        echo {did}\n"
    script += "        return\n"
    script += "    fi\n"
script += "}\n"
print(script)


# to use this func in bash
# do it like
# python help.py | bash
