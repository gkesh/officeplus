<a @class([
        "flex flex-row text-gray-400 mx-6 mb-2 rounded-xl",
        "text-gray-950 bg-gray-200" => $active,
        "hover:bg-red-200 hover:text-red-950"
    ]) href="{{ $link }}">
    <div class="w-14 h-14 p-4">
        <i class="fa-solid fa-{{ $icon }}"></i>
    </div>
    <div class="my-auto mx-[-4px]">
        <h2 class="font-semibold">{{ $text }}</h2>
    </div>
</a>
