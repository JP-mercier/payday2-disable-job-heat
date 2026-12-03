function JobManager:get_job_heat_multipliers(job_id)
	return 1
end
function JobManager:get_heat_color(heat)
	return tweak_data.screen_colors.heat_standard_color
end
function JobManager:current_job_heat_color()
	return tweak_data.screen_colors.heat_standard_color
end