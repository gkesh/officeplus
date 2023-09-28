<x-base title="Invoices" current="invoices">
    @isset($messages)
        <x-messages :messages="$messages" />
    @endisset
    <section class="h-full w-full flex justify-center items-center">
        <h1>Invoices</h1>
        <x-slideover
            title="Create an invoice"
            subtitle="Please make sure to fill the details correctly before submitting, as the submission are final and immutable.">
            Invoice Form
        </x-slideover>
        <x-fab />
    </section>
</x-base>
