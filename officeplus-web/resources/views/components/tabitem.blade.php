<a @class([
        "flex flex-row text-gray-400 mx-6 mb-2 rounded-xl",
        "bg-gray-200 text-gray-950" => $active,
        "hover:bg-gray-200 hover:text-gray-950"
    ]) href="{{ $link }}">
    <div class="w-14 h-14 p-4">
        <i class="fa-solid fa-{{ $icon }}"></i>
    </div>
    <div class="my-auto mx-[-4px]">
        <h2 class="font-semibold">{{ $text }}</h2>
    </div>
</a>
