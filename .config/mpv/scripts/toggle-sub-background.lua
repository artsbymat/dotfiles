local state = {
	active = false,
	original_override = nil,
	original_style = nil,
}

function toggle_sub_background()
	if state.active then
		mp.set_property("sub-visibility", "no")
		mp.set_property("sub-ass-override", state.original_override or nil)
		mp.set_property("sub-ass-style", state.original_style or nil)
		state.active = false
		mp.osd_message("Subtitle Background: Off")
	else
		state.original_override = mp.get_property("sub-ass-override")
		state.original_style = mp.get_property("sub-ass-style")
		mp.set_property("sub-ass-override", "force")
		mp.set_property("sub-ass-style", "PrimaryColour=&H00FFFFFF,BackColour=&H80000000,BorderStyle=4")
		mp.set_property("sub-visibility", "yes")
		state.active = true
		mp.osd_message("Subtitle Background: On")
	end
end
