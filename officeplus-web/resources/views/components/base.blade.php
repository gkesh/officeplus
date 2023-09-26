@extends("layouts.app")

@section("title")
{{ $title }}
@stop

@if($current == "locations" || $current == "invoices")
    @section("head")
    <script lang="javascript">
        const toggleSlideover = () => {
            document.getElementById('slideover-container').classList.toggle('invisible');
            document.getElementById('slideover-bg').classList.toggle('opacity-0');
            document.getElementById('slideover-bg').classList.toggle('opacity-50');
            document.getElementById('slideover').classList.toggle('translate-x-full');
        };

        const toggleRateFields = () => {
            const type = document.querySelector("#type")?.value;
            if (!type) return;

            const hourly = document.querySelector("#hourly");
            if (!hourly) return;

            if (type !== "DESK") {
                hourly.style.display = "none";
                hourly.required = false;
                return;
            }

            hourly.style.display = "block";
            hourly.required = true;
        };
    </script>
    @stop
@endif

@section("body")
<div class="wrapper flex flex-row">
    <header class="min-h-screen flex-none w-64 shadow-sm">
        <x-sidebar :active="$current" />
    </header>
    <main class="min-h-screen w-full bg-gray-100">
        {{ $slot }}
    </main>
</div>
@stop
