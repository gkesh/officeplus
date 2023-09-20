@extends("layouts.app")

@section("title")
{{ $title }}
@stop

@section("head")
<script lang="javascript">
    const toggleSlideover = () => {
        document.getElementById('slideover-container').classList.toggle('invisible');
        document.getElementById('slideover-bg').classList.toggle('opacity-0');
        document.getElementById('slideover-bg').classList.toggle('opacity-50');
        document.getElementById('slideover').classList.toggle('translate-x-full');
    };
</script>
@stop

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
