local tiniest = require(game.ReplicatedStorage.Modules.TiniestLibrary.tiniest_for_roblox).configure({
	snapshot_path = "./test/__snapshots__",
	save_snapshots = true
}) 

local function my_test_suite()
	local describe = tiniest.describe
	local test = tiniest.test
	local expect = tiniest.expect

	describe("some cool features", function()
		
		test("Sum to 5", function()
			expect(1 + 4).is(5)
		end)
		
		test("Sum to 5", function()
			expect(2 + 3).is(5)
		end)
	end)
end

local tests = tiniest.collect_tests(my_test_suite)
tiniest.run_tests(tests, {})