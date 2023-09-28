<x-base title="Home" current="home">
    @isset($messages)
        <x-messages :messages="$messages" />
    @endisset
    <section class="h-full w-full">
        <div class="w-full px-4 py-8">
                <div class="px-4 py-4 overflow-x-auto">
                    <div class="flex items-center">
                        <div class="w-fit bg-white p-4 rounded-2xl shadow-md">
                            <img src="{{ Vite::asset('resources/img/icon.png') }}" alt="OfficePlus" class="w-20 h-20">
                        </div>
                        <div class="h-full flex flex-col justify-center pl-4">
                            <h1 class="text-4xl font-bold ml-2">Hi,</h1>
                            <h3 class="text-lg font-semibold ml-2">{{ Auth::user()->name }}</h3>
                            <p class="text-sm rounded-full px-3 py-1 font-semibold bg-red-200 text-red-900 mt-2">{{ Auth::user()->phone }}</p>
                        </div>
                    </div>
                </div>
            </div>
    </section>
</x-base>
