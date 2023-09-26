@php
    use App\Models\UserType;

    function badge(UserType $type): array
    {
        return match ($type) {
            UserType::MEMBER => [
                'color' => 'gray',
                'icon' => 'money-bills',
            ],
            UserType::STAFF => [
                'color' => 'purple',
                'icon' => 'helmet-safety',
            ],
            UserType::ADMIN => [
                'color' => 'red',
                'icon' => 'toolbox',
            ],
        };
    }
@endphp

<x-base title="Users" current="users">
    <section class="h-full w-full">
        <div class="w-full px-4">
            <div class="py-8">
                <div class="px-4 py-4 overflow-x-auto">
                    <div class="inline-block min-w-full shadow-md rounded-lg overflow-hidden">
                        <table class="min-w-full leading-normal">
                            <thead>
                                <tr>
                                    <th
                                        class="px-5 py-3 border-b-2 border-gray-200 bg-red-200 text-left text-xs font-semibold text-red-600 uppercase tracking-wider">
                                        Name / Phone Number
                                    </th>
                                    <th
                                        class="px-5 py-3 border-b-2 border-gray-200 bg-red-200 text-left text-xs font-semibold text-red-600 uppercase tracking-wider">
                                        Type / Email
                                    </th>
                                    <th
                                        class="px-5 py-3 border-b-2 border-gray-200 bg-red-200 text-left text-xs font-semibold text-red-600 uppercase tracking-wider">
                                        Date Joined
                                    </th>
                                    <th
                                        class="px-5 py-3 border-b-2 border-gray-200 bg-red-200 text-left text-xs font-semibold text-red-600 uppercase tracking-wider">
                                        Status
                                    </th>
                                    <th class="px-5 py-3 border-b-2 border-gray-200 bg-red-200"></th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($users as $user)
                                    <tr>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white text-sm">
                                            <div class="flex">
                                                <div class="flex-shrink-0 w-10 h-10">
                                                    <img class="w-full h-full rounded-full"
                                                        src="https://images.unsplash.com/photo-1494790108377-be9c29b29330?ixlib=rb-1.2.1&ixid=eyJhcHBfaWQiOjEyMDd9&auto=format&fit=facearea&facepad=2.2&w=160&h=160&q=80"
                                                        alt="" />
                                                </div>
                                                <div class="ml-3">
                                                    <p class="text-gray-900 whitespace-no-wrap">
                                                        {{ $user->name }}
                                                    </p>
                                                    <p class="text-gray-600 whitespace-no-wrap">{{ $user->phone }}</p>
                                                </div>
                                            </div>
                                        </td>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white text-sm">
                                            @php
                                                $color = badge($user->type)['color'];
                                                $icon = badge($user->type)['icon'];
                                            @endphp
                                            <p class="my-1 text-gray-900 whitespace-no-wrap">
                                                <span class="text-[0.8em] font-semibold px-3 py-[6px] rounded-full bg-{{ $color }}-200 text-{{ $color }}-600 capitalize">
                                                    <i class="fa-solid fa-{{ $icon }} mr-1"></i>
                                                    <span class="inline-block lowercase first-letter:uppercase">{{ $user->type }}</span>
                                                </span>
                                            </p>
                                            <p class="text-[0.8em] ml-[4px] italic text-gray-400 whitespace-no-wrap">
                                                {{ $user->email }}</p>
                                        </td>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white text-sm">
                                            @php
                                                $interval = (new DateTime($user->created_at))->diff(new DateTime('now'));
                                            @endphp
                                            <p class="text-gray-900 whitespace-no-wrap">
                                                {{ date('M d, Y', strtotime($user->created_at)) }}</p>
                                            <p class="text-gray-600 whitespace-no-wrap">{{ $interval->d }} days ago</p>
                                        </td>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white text-sm">
                                            <span
                                                class="relative inline-block px-3 py-1 text-{{ $user->active ? 'green' : 'red' }}-900 leading-tight">
                                                <span aria-hidden
                                                    class="absolute inset-0 bg-{{ $user->active ? 'green' : 'red' }}-200 opacity-50 rounded-full"></span>
                                                <span class="relative">{{ $user->active ? 'Active' : 'Inactive' }}</span>
                                            </span>
                                        </td>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white text-sm text-right">
                                            <button type="button"
                                                class="inline-block text-gray-500 hover:text-gray-700">
                                                <svg class="inline-block h-6 w-6 fill-current" viewBox="0 0 24 24">
                                                    <path
                                                        d="M12 6a2 2 0 110-4 2 2 0 010 4zm0 8a2 2 0 110-4 2 2 0 010 4zm-2 6a2 2 0 104 0 2 2 0 00-4 0z" />
                                                </svg>
                                            </button>
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                    <div class="mt-4">
                        {{ $users->links() }}
                    </div>
                </div>
            </div>
        </div>
        </div>
    </section>
</x-base>
