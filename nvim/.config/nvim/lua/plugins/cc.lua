local asksage = {
	name = "asksage",
	formatted_name = "AskSage",

	roles = {
		llm = "assistant",
		user = "user",
		tool = "tool",
	},
	url = "api.asksage.ai/server/query",
	env = {
		api_key = "ASKSAGE_API_KEY"
	},
	headers = {
		["Content-Type"] = "application/json",
		["x-access-token"] = "${api_key}"
	},
	handlers = {
		---@param self CodeCompaion.Adapter
		---@return boolean
		setup = function(self)
			local model = self.schema.model.default
			if type(model) == "function" then
				model = model(self)
			end
			if type(model_opts) == "function" then
				model_opts = model_opts(self)
			end
		end
	}
}

require('codecompanion').setup()
