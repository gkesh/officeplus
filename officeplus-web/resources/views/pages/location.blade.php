<x-base title="Locations" current="locations">
    <section class="h-full w-full flex justify-center items-center">
        <h1>Locations</h1>
        <x-slideover title="Add new location"
            subtitle="Please make sure to fill the details correctly before submitting, as the submission are posted as products to the app.">
            <form class="h-auto m-8 pb-36" method="POST" action="/locations">
                @csrf
                <div class="space-y-12">
                    <div class="border-b border-gray-900/10 pb-12">
                        <div class="mt-10 grid grid-cols-1 gap-x-6 gap-y-8 sm:grid-cols-6">
                            <div class="sm:col-span-full">
                                <label for="title"
                                    class="block text-sm font-semibold leading-6 text-gray-900">Title</label>
                                <div class="mt-2">
                                    <input type="text" name="title" id="title"
                                        class="block w-full rounded-xl p-4 border-0 text-gray-900 shadow-sm ring-1 ring-inset ring-gray-300 placeholder:text-gray-400  focus:outline-none focus:ring-2 focus:ring-inset focus:ring-red-400 sm:text-sm sm:leading-6"
                                        required>
                                </div>
                            </div>

                            <div class="col-span-full">
                                <label for="description"
                                    class="block text-sm font-semibold leading-6 text-gray-900">Description</label>
                                <p class="mt-3 text-sm leading-6 text-gray-600">Write a few details about the location.</p>
                                <div class="mt-2">
                                    <textarea id="description" name="description" rows="3"
                                        class="block w-full rounded-xl p-4 border-0 text-gray-900 shadow-sm ring-1 ring-inset ring-gray-300 placeholder:text-gray-400  focus:outline-none focus:ring-2 focus:ring-inset focus:ring-red-400 sm:text-sm sm:leading-6"></textarea>
                                </div>
                            </div>

                            <div class="col-span-full">
                                <label for="cover-photo"
                                    class="block text-sm font-semibold leading-6 text-gray-900">Location Picture</label>
                                <div
                                    class="mt-2 flex justify-center rounded-xl p-4 border border-dashed border-gray-900/25 px-6 py-10">
                                    <div class="text-center">
                                        <h1 class="text-2xl text-gray-500"><i class="fa-solid fa-camera-retro"></i></h1>
                                        <div class="mt-4 flex text-sm leading-6 text-gray-600">
                                            <label for="image"
                                                class="relative cursor-pointer rounded-xl bg-white font-semibold text-red-300 focus-within:outline-none hover:text-red-400">
                                                <span>Upload a file</span>
                                                <input id="image" name="image" type="file" class="sr-only">
                                            </label>
                                            <p class="pl-1">or drag and drop</p>
                                        </div>
                                        <p class="text-xs leading-5 text-gray-600">PNG, JPG, GIF up to 10MB</p>
                                    </div>
                                </div>
                            </div>

                            <div class="sm:col-span-3">
                                <label for="type" class="block text-sm font-semibold leading-6 text-gray-900">Type of
                                    Location</label>
                                <div class="mt-2">
                                    <select id="type" name="type"
                                        class="block w-full rounded-xl p-4 border-0 text-gray-900 shadow-sm ring-1 ring-inset ring-gray-300  focus:outline-none focus:ring-2 focus:ring-inset focus:ring-red-400 sm:max-w-xs sm:text-sm sm:leading-6"
                                        onchange="toggleRateFields(event)"
                                        required>
                                        <option value="-1" selected>Select a type</option>
                                        <option value="DESK">Desk</option>
                                        <option value="STORAGE">Storage</option>
                                        <option value="ROOM">Room</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="border-b border-gray-900/10 pb-12">
                        <h2 class="text-base font-semibold leading-7 text-gray-900">Geographical Information</h2>
                        <p class="mt-1 text-sm leading-6 text-gray-600">Please give the permanent address of the
                            location.</p>

                        <div class="col-span-full mt-4">
                            <label for="address" class="block text-sm font-semibold leading-6 text-gray-900">Street
                                address</label>
                            <div class="mt-2">
                                <input type="text" name="address" id="address"
                                    class="block w-full rounded-xl p-4 border-0 text-gray-900 shadow-sm ring-1 ring-inset ring-gray-300 placeholder:text-gray-400  focus:outline-none focus:ring-2 focus:ring-inset focus:ring-red-400 sm:text-sm sm:leading-6"
                                    required>
                            </div>
                        </div>

                        <div class="col-span-full flex flex-row xs:flex-col gap-6 mt-6">
                            <div class="flex-1">
                                <label for="latitude"
                                    class="block text-sm font-semibold leading-6 text-gray-900">Latitude</label>
                                <div class="mt-2">
                                    <input type="text" name="latitude" id="latitude"
                                        class="block w-full rounded-xl p-4 border-0 text-gray-900 shadow-sm ring-1 ring-inset ring-gray-300 placeholder:text-gray-400  focus:outline-none focus:ring-2 focus:ring-inset focus:ring-red-400 sm:text-sm sm:leading-6" placeholder="1.008802">
                                </div>
                            </div>

                            <div class="flex-1">
                                <label for="longitude"
                                    class="block text-sm font-semibold leading-6 text-gray-900">Longitude</label>
                                <div class="mt-2">
                                    <input type="text" name="longitude" id="longitude"
                                        class="block w-full rounded-xl p-4 border-0 text-gray-900 shadow-sm ring-1 ring-inset ring-gray-300 placeholder:text-gray-400  focus:outline-none focus:ring-2 focus:ring-inset focus:ring-red-400 sm:text-sm sm:leading-6"  placeholder="-0.002002">
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="border-b border-gray-900/10 pb-12">
                        <h2 class="text-base font-semibold leading-7 text-gray-900">Pricing</h2>
                        <p class="mt-1 text-sm leading-6 text-gray-600">Let us set the pricing for the location which will
                            be set in terms of hourly or daily usage. <br><i>All the rates will be in Rupiyah (Rp).</i></p>

                        <div class="col-span-full flex flex-row xs:flex-col gap-6 mt-6">
                            <div id="hourly" class="flex-1">
                                <label for="rate_hourly" class="block text-sm font-semibold leading-6 text-gray-900">Hourly
                                    Rate</label>
                                <div class="mt-2">
                                    <div
                                        class="flex rounded-xl p-4 shadow-sm ring-1 ring-inset ring-gray-300 focus-within:ring-2 focus-within:ring-inset focus-within:ring-red-400 sm:max-w-md">
                                        <span
                                            class="flex select-none items-center px-3 font-semibold text-gray-500 sm:text-sm">Rp.</span>
                                        <input type="number" name="rate_hourly" id="rate_hourly"
                                            class="block flex-1 border-0 bg-transparent text-gray-900 placeholder:text-gray-400 focus:outline-none focus:ring-0 sm:text-sm sm:leading-6" placeholder="10000">
                                    </div>
                                </div>
                            </div>
                            <div id="daily" class="flex-1">
                                <label for="rate_daily" class="block text-sm font-semibold leading-6 text-gray-900">Daily
                                    Rate</label>
                                <div class="mt-2">
                                    <div
                                        class="flex rounded-xl p-4 shadow-sm ring-1 ring-inset ring-gray-300 focus-within:ring-2 focus-within:ring-inset focus-within:ring-red-400 sm:max-w-md">
                                        <span
                                            class="flex select-none items-center px-3 font-semibold text-gray-500 sm:text-sm">Rp.</span>
                                        <input type="number" name="rate_daily" id="rate_daily"
                                            class="block flex-1 border-0 bg-transparent text-gray-900 placeholder:text-gray-400 focus:outline-none focus:ring-0 sm:text-sm sm:leading-6" placeholder="200000">
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="mt-6 flex items-center justify-start gap-x-6">
                    <button type="submit"
                        class="rounded-xl px-8 py-4 bg-red-400 text-sm font-semibold text-white shadow-sm hover:bg-gray-950 focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-red-400">Save</button>

                    <button type="button" class="text-sm font-semibold leading-6 text-gray-900">Cancel</button>
                </div>
            </form>
        </x-slideover>
        <x-fab />
    </section>
</x-base>
