<x-base title="Devices" current="devices">
    @isset($messages)
        <x-messages :messages="$messages" />
    @endisset
    <section class="h-full w-full">
        <div class="w-full px-4">
            <div class="py-4">
                <div class="px-4 py-4 overflow-x-auto">
                    <div class="inline-block min-w-full shadow-md rounded-lg overflow-hidden">
                        <table class="min-w-full leading-normal">
                            <thead>
                                <tr>
                                    <th
                                        class="px-5 py-3 border-b-2 border-gray-200 bg-red-200 text-left text-xs font-semibold text-red-600 uppercase tracking-wider">
                                        Code / Type
                                    </th>
                                    <th
                                        class="px-5 py-3 border-b-2 border-gray-200 bg-red-200 text-left text-xs font-semibold text-red-600 uppercase tracking-wider">
                                        Location / Type
                                    </th>
                                    <th
                                        class="px-5 py-3 border-b-2 border-gray-200 bg-red-200 text-left text-xs font-semibold text-red-600 uppercase tracking-wider">
                                        Status
                                    </th>
                                    <th
                                        class="px-5 py-3 border-b-2 border-gray-200 bg-red-200 text-left text-xs font-semibold text-red-600 uppercase tracking-wider">
                                        Active
                                    </th>
                                    <th class="px-5 py-3 border-b-2 border-gray-200 bg-red-200"></th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse ($devices as $device)
                                    <tr>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white texCt-sm">
                                            @php
                                                $typeBadge = $device->type->badge();
                                            @endphp
                                            <p class="ml-1 font-bold text-gray-900 whitespace-no-wrap">
                                                {{ $device->code }}
                                            </p>
                                            <p class="my-1 text-gray-900 whitespace-no-wrap">
                                                <span class="text-[0.8em] font-semibold px-3 py-[6px] rounded-full bg-{{ $typeBadge->color }}-200 text-{{ $typeBadge->color }}-600 capitalize">
                                                    <i class="fa-solid fa-{{ $typeBadge->icon }} mr-1"></i>
                                                    <span class="inline-block lowercase first-letter:uppercase">{{ $device->type }}</span>
                                                </span>
                                            </p>
                                        </td>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white texCt-sm">
                                            @php
                                                $locTypeBadge = $device->location->type->badge();
                                            @endphp
                                            <p class="text-[0.8em] italic text-gray-900 whitespace-no-wrap">
                                                {{ $device->location->title }}
                                            </p>
                                            <p class="my-1 text-gray-900 whitespace-no-wrap">
                                                <span class="text-[0.8em] font-semibold px-3 py-[6px] rounded-full bg-{{ $locTypeBadge->color }}-200 text-{{ $locTypeBadge->color }}-600 capitalize">
                                                    <i class="fa-solid fa-{{ $locTypeBadge->icon }} mr-1"></i>
                                                    <span class="inline-block lowercase first-letter:uppercase">{{ $device->location->type }}</span>
                                                </span>
                                            </p>
                                        </td>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white text-sm">
                                            @php
                                                $stateColor = $device->status ? 'green' : 'gray';
                                            @endphp
                                            <p class="text-gray-900 whitespace-no-wrap">
                                                <span class="text-[0.8em] font-semibold px-3 py-[6px] rounded-full bg-{{ $stateColor }}-200 text-{{ $stateColor }}-600 capitalize">
                                                    {{ $device->status ? 'Turned On': 'Turned Off' }}
                                                </span>
                                            </p>
                                        </td>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white text-sm">
                                            <label class="relative inline-flex items-center cursor-pointer">
                                                <input type="checkbox" class="sr-only peer" {{ $device->active ? 'checked': '' }} onchange="location.href='/devices/{{ $device->id }}/toggle-activation'">
                                                <div class="w-11 h-6 bg-gray-200 peer-focus:outline-none peer-focus:ring-4 peer-focus:ring-green-300 dark:peer-focus:ring-green-800 rounded-full peer dark:bg-gray-700 peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-5 after:w-5 after:transition-all dark:border-gray-600 peer-checked:bg-green-600"></div>
                                            </label>
                                        </td>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white text-right">
                                            <a href="#" onclick="del('devices', {{ $device->id }})"
                                                class="mr-4 inline-block text-gray-500 hover:text-gray-700">
                                                <i class="fa-solid fa-trash"></i>
                                            </a>
                                        </td>
                                    </tr>
                                @empty
                                <tr>
                                    <td colspan="5">
                                        <p class="text-center italic text-gray-400 whitespace-no-wrap p-4 bg-white">
                                            No Results
                                        </p>
                                    </td>
                                </tr>
                                @endforelse
                            </tbody>
                        </table>
                    </div>
                    <div class="mt-4">
                        {{ $devices->withQueryString()->links() }}
                    </div>
                </div>
            </div>
        </div>
        <x-slideover title="Add new device"
            subtitle="Please make sure to fill the details correctly before submitting, as the submission are posted as products to the app.">
            <form class="h-auto m-8 pb-36" method="POST" action="/devices">
                @csrf
                <div class="space-y-12">
                    <div class="border-b border-gray-900/10 pb-12">
                        <div class="mt-10 grid grid-cols-1 gap-x-6 gap-y-8 sm:grid-cols-6">
                            <div class="sm:col-span-full">
                                <label for="code"
                                    class="block text-sm font-semibold leading-6 text-gray-900">Code</label>
                                <div class="mt-2">
                                    <input type="text" name="code" id="code"
                                        class="block w-full rounded-xl p-4 border-0 text-gray-900 shadow-sm ring-1 ring-inset ring-gray-300 placeholder:text-gray-400  focus:outline-none focus:ring-2 focus:ring-inset focus:ring-red-400 sm:text-sm sm:leading-6"
                                        required>
                                </div>
                            </div>

                            <div class="col-span-full">
                                <label for="user"
                                    class="block text-sm font-semibold leading-6 text-gray-900">Select a Location</label>
                                <div class="mt-2">
                                    <div class="group">
                                        <input id="locationId" type="hidden" name="locationId">
                                        <button id="dropdown-button-location" type="button" class="w-full flex items-cenline-flex justify-between p-4 text-gray-700 bg-white border border-gray-300 rounded-2xl focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-offset-gray-100 focus:ring-red-200">
                                            <span class="mr-2">Choose Location</span>
                                            <i class="fa-solid fa-chevron-down"></i>
                                        </button>
                                        <div id="dropdown-menu-location" class="hidden z-50 absolute w-11/12 max-h-72 overflow-scroll left-8 mt-2 rounded-2xl shadow-lg bg-white ring-1 ring-black ring-opacity-5 p-4 space-y-1">
                                            <input id="search-input-location" class="block w-full p-4 mb-4 text-sm text-gray-800 border rounded-2xl  border-gray-300 focus:outline-none" type="text" placeholder="Search items" autocomplete="off">
                                            @foreach($locations as $location)
                                                <a href="#" onclick="selectLocation({{ $location->id }}, '{{ $location->title }}')" class="flex flex-row items-center rounded-2xl p-4 hover:bg-gray-100">
                                                    <img class="w-6 h-6 mr-2 rounded-full" src="{{ $location->image ? asset('products/'.$location->image) : asset('products/location_placeholder.png') }}" alt="">
                                                    <div class="ml-2 text-sm">
                                                        <label for="helper-radio-4" class="font-medium text-gray-900">
                                                        <div class="searchable">{{ $location->title }}</div>
                                                        <p class="text-xs font-normal text-gray-500">{{ $location->longitude }}, {{ $location->latitude }}</p>
                                                        </label>
                                                    </div>
                                                </a>
                                            @endforeach
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="sm:col-span-3">
                                <label for="type" class="block text-sm font-semibold leading-6 text-gray-900">Type of
                                    Device</label>
                                <div class="mt-2">
                                    <select id="type" name="type"
                                        class="block w-full rounded-xl p-4 border-0 text-gray-900 shadow-sm ring-1 ring-inset ring-gray-300  focus:outline-none focus:ring-2 focus:ring-inset focus:ring-red-400 sm:max-w-xs sm:text-sm sm:leading-6" required>
                                        <option value="-1" selected>Select a type</option>
                                        <option value="LIGHT">Light</option>
                                        <option value="LOCK">Lock</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="mt-6 flex items-center justify-start gap-x-6">
                    <button type="submit"
                        class="rounded-xl px-8 py-4 bg-red-400 text-sm font-semibold text-white shadow-sm hover:bg-gray-950 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-red-400">Save</button>

                    <button type="reset" onclick="toggleSlideover()" class="text-sm font-semibold leading-6 text-gray-900">Cancel</button>
                </div>
            </form>
        </x-slideover>
        <x-fab />
    </section>
</x-base>
