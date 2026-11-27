vim.pack.add({
	{
		src = "https://github.com/JavaHello/spring-boot.nvim",
		version = "218c0c26c14d99feca778e4d13f5ec3e8b1b60f0",
	},
	{ src = "https://github.com/MunifTanjim/nui.nvim" },
	{ src = "https://github.com/mfussenegger/nvim-dap" },
	{ src = "https://github.com/nvim-java/nvim-java", version = "v4.1.2" },
})

require("java").setup({
	-- jdtls 1.54 (shipped by nvim-java) needs Java 25. Point it at the same
	-- sdkman JDK the Gradle build uses instead of letting nvim-java download one.
	jdk = {
		path = vim.fn.expand("~/.sdkman/candidates/java/25.0.2.0+10-open"),
		auto_install = false,
	},
})
