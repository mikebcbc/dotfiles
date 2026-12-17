-- Workspace rules wiki https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- Numbered workspaces with display names from NAMED_WSPACES in variables.lua
-- (numbered IDs are required for directional workspace slide animations).
hl.workspace_rule({ workspace = "1", default_name = "Gaming", default = false })
for i, ws in ipairs(NAMED_WSPACES) do
	hl.workspace_rule({
		workspace = tostring(i + 1),
		default_name = ws,
		persistent = true,
		default = (ws == "Primary"),
	})
end
