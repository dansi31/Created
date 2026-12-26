local executor = identifyexecutor()

if table.find({"Xeno", "Solara"}, executor) then
	error("Low UNC executor detected!")
end 

-- soon
