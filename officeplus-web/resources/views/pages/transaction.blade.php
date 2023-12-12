<x-base title="Transactions" current="transactions">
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
                                        Transaction Id / Mode
                                    </th>
                                    <th
                                        class="px-5 py-3 border-b-2 border-gray-200 bg-red-200 text-left text-xs font-semibold text-red-600 uppercase tracking-wider">
                                        User / Phone Number
                                    </th>
                                    <th
                                        class="px-5 py-3 border-b-2 border-gray-200 bg-red-200 text-left text-xs font-semibold text-red-600 uppercase tracking-wider">
                                        State
                                    </th>
                                    <th
                                        class="px-5 py-3 border-b-2 border-gray-200 bg-red-200 text-left text-xs font-semibold text-red-600 uppercase tracking-wider">
                                        Amount
                                    </th>
                                    <th
                                        class="px-5 py-3 border-b-2 border-gray-200 bg-red-200 text-left text-xs font-semibold text-red-600 uppercase tracking-wider">
                                        Date Created
                                    </th>
                                    <th
                                        class="px-5 py-3 border-b-2 border-gray-200 bg-red-200 text-left text-xs font-semibold text-red-600 uppercase tracking-wider">
                                    </th>
                                </tr>
                            </thead>
                            <tbody>
                                @forelse ($transactions as $transaction)
                                    <tr>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white texCt-sm">
                                            @php
                                                $modeBadge = $transaction->mode->badge();
                                            @endphp
                                            <p class="ml-1 font-bold text-gray-900 whitespace-no-wrap">
                                                {{ $transaction->transaction_code }}
                                            </p>
                                            <p class="my-1 text-gray-900 whitespace-no-wrap">
                                                <span class="text-[0.8em] font-semibold px-3 py-[6px] rounded-full bg-{{ $modeBadge->color }}-200 text-{{ $modeBadge->color }}-600 capitalize">
                                                    <i class="fa-solid fa-{{ $modeBadge->icon }} mr-1"></i>
                                                    <span class="inline-block lowercase first-letter:uppercase">{{ $transaction->mode }}</span>
                                                </span>
                                            </p>
                                        </td>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white text-sm">
                                            <p class="font-bold ml-[4px] text-gray-900 whitespace-no-wrap">
                                                {{ $transaction->subscription->user->name }}
                                            </p>
                                            <p class="my-1 text-gray-900 whitespace-no-wrap">
                                                <span class="text-[0.8em] font-semibold px-3 py-[6px] rounded-full bg-gray-200 text-gray-600 capitalize">
                                                    <i class="fa-solid fa-phone mr-1"></i>
                                                    <span class="inline-block lowercase first-letter:uppercase">{{ $transaction->subscription->user->phone }}</span>
                                                </span>
                                            </p>
                                        </td>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white texCt-sm">
                                            @php
                                                $stateBadge = $transaction->state->badge();
                                            @endphp
                                            <p class="my-1 text-gray-900 whitespace-no-wrap">
                                                <span class="text-[0.8em] font-semibold px-3 py-[6px] rounded-full bg-{{ $stateBadge->color }}-200 text-{{ $stateBadge->color }}-600 capitalize">
                                                    <i class="fa-solid fa-{{ $stateBadge->icon }} mr-1"></i>
                                                    <span class="inline-block lowercase first-letter:uppercase">{{ $transaction->state }}</span>
                                                </span>
                                            </p>
                                        </td>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white text-sm">
                                            <p class="text-gray-900 whitespace-no-wrap">
                                                {{ number_format($transaction->amount) }}
                                            </p>
                                        </td>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white text-sm">
                                            <p class="text-gray-900 whitespace-no-wrap">
                                                {{ $transaction->created_at }}
                                            </p>
                                        </td>
                                        <td class="px-5 py-5 border-b border-gray-200 bg-white text-right font-bold italic">
                                            @if ($transaction->state->text() == 'PENDING')
                                                <a href="#"
                                                    onclick="updateTransaction('paid', {{$transaction->id}})"
                                                    class="inline-block text-gray-500 hover:text-gray-700">
                                                    <i class="fa-solid fa-check"></i>&nbsp;&nbsp;Confirm Payment
                                                </a>
                                            @endif
                                            @if ($transaction->state->text() == 'PAID')
                                                <a href="#"
                                                    onclick="updateTransaction('refunded', {{$transaction->id}})"
                                                    class="inline-block text-gray-500 hover:text-gray-700">
                                                    <i class="fa-solid fa-rotate-left"></i> Refund
                                                </a>
                                            @endif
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
                        {{ $transactions->withQueryString()->links() }}
                    </div>
                </div>
            </div>
        </div>
    </section>
</x-base>
