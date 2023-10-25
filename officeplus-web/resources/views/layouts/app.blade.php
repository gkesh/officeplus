<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <title>OfficePlus | @yield('title')</title>

        <!-- Fonts -->
        <link rel="preconnect" href="https://fonts.bunny.net">
        <link href="https://fonts.bunny.net/css?family=figtree:400,600&display=swap" rel="stylesheet" />

        <!-- Favicon -->
        <link rel="icon" type="image/x-icon" href="/favicon.ico" />

        <!-- Font Awesome -->
        <script src="https://kit.fontawesome.com/91da3ec797.js" crossorigin="anonymous"></script>

        <!-- Vite Resources -->
        @vite(['resources/css/app.css', 'resources/js/app.js'])

        <script lang="javascript">
            const closeMessage = (id) => document.querySelector(id)?.remove();
        </script>

        @yield('head')
    </head>

    <body class="antialiased">
        @if (session('messages'))
            <x-messages :messages="session('messages')" />
        @endif

        @yield('body')

        @yield('events')
    </body>
</html>
