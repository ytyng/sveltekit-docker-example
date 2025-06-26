<div class="min-h-screen flex items-center justify-center p-8 bg-gradient-to-br from-purple-600 via-blue-600 to-indigo-800">
	<div class="relative max-w-4xl w-full text-center">
		<!-- Floating background animation -->
		<div class="absolute -top-1/2 -left-1/2 w-full h-full opacity-10 animate-pulse"></div>
		
		<!-- Main content card -->
		<div class="relative bg-white/95 backdrop-blur-xl p-12 rounded-3xl shadow-2xl border border-white/20">
			<h1 class="text-6xl font-bold bg-gradient-to-r from-purple-600 to-blue-600 bg-clip-text text-transparent mb-4 animate-bounce" data-annotate="title-hello">
				Hello, World! 🌍
			</h1>
			<p class="text-xl text-gray-600 mb-10 leading-relaxed">
				SvelteKit で作られたおしゃれなダミーページです ✨
			</p>
			
			<!-- Feature cards -->
			<div class="grid grid-cols-1 md:grid-cols-3 gap-8 mb-12">
				<div class="group p-6 bg-gradient-to-br from-blue-50 to-indigo-100 rounded-2xl border border-white/30 transition-all duration-300 hover:-translate-y-2 hover:shadow-xl">
					<div class="text-4xl mb-4 group-hover:scale-110 transition-transform duration-300">🚀</div>
					<h3 class="text-xl font-semibold text-gray-800 mb-2">高速</h3>
					<p class="text-gray-600 text-sm leading-relaxed">SvelteKit の SSR で超高速レンダリング</p>
				</div>
				
				<div class="group p-6 bg-gradient-to-br from-cyan-50 to-blue-100 rounded-2xl border border-white/30 transition-all duration-300 hover:-translate-y-2 hover:shadow-xl">
					<div class="text-4xl mb-4 group-hover:scale-110 transition-transform duration-300">🐳</div>
					<h3 class="text-xl font-semibold text-gray-800 mb-2">Docker 対応</h3>
					<p class="text-gray-600 text-sm leading-relaxed">本番環境でもコンテナで安全に動作</p>
				</div>
				
				<div class="group p-6 bg-gradient-to-br from-purple-50 to-indigo-100 rounded-2xl border border-white/30 transition-all duration-300 hover:-translate-y-2 hover:shadow-xl">
					<div class="text-4xl mb-4 group-hover:scale-110 transition-transform duration-300">🎨</div>
					<h3 class="text-xl font-semibold text-gray-800 mb-2">モダン</h3>
					<p class="text-gray-600 text-sm leading-relaxed">最新の Web 技術を使った美しい UI</p>
				</div>
			</div>
			
			<!-- CTA Button -->
			<button 
				class="bg-gradient-to-r from-purple-600 to-blue-600 text-white px-10 py-4 rounded-full font-semibold text-lg transition-all duration-300 hover:-translate-y-1 hover:shadow-2xl hover:shadow-purple-500/25 active:translate-y-0 focus:outline-none focus:ring-4 focus:ring-purple-300" 
				data-annotate="button-get-started"
			>
				Get Started 🎉
			</button>
		</div>
	</div>
</div>
