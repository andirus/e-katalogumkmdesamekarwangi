@extends('layouts.app')

@section('content')
   

    {{-- Search --}}
    <div class="container mt-4">
        <form method="GET" action="{{ route('shop') }}" class="mb-4 justify-content-between d-flex">
            <div class="input-group" style="width: 250px">
                <input type="search" name="search" id="searchInput" class="form-control form-control-sm"
                    placeholder="Search" aria-label="Search" value="{{ request('search') }}">
                <button type="button" id="searchButton" class="btn btn-success btn-sm">
                    <i class="fas fa-search"></i>
                </button>
            </div>

            <div class="d-flex align-items-center">
                <span class="me-2">Harga</span>
                <select class="form-select" name="sort" id="sortSelect">
                    <option value="" {{ request('sort') === null ? 'selected' : '' }}>Bawaan</option>
                    <option value="highest" {{ request('sort') === 'highest' ? 'selected' : '' }}>Tertinggi</option>
                    <option value="lowest" {{ request('sort') === 'lowest' ? 'selected' : '' }}>Terendah</option>
                </select>
            </div>
        </form>
    </div>
    {{-- Search --}}

    {{-- Product --}}
    <div class="container">
        <div class="row row-cols-1 row-cols-md-3 g-4">
            @forelse ($products as $product)
                <div class="col">
                    <x-product-card :product="$product" />
                </div>
            @empty
                <div class="mx-auto text-center text-secondary-emphasis">
                    @if (Request::get('Cari'))
                        <h5 class="text-muted">'Produk tidak ada...'</h5>
                        <a href="{{ route('shop') }}" class="btn btn-success btn-sm">'Bersihkan Pencarian'</a>
                    @else
                        <h4>'Produk Belum Tersedia.'</h4>
                    @endif
                </div>
            @endforelse
        </div>

        <div class="mt-5">
            {{ $products->appends(request()->query())->links('pagination::bootstrap-5') }}
        </div>
    </div>
    {{-- Product --}}
@endsection

@section('customJs')
    <script>
        $(document).ready(function() {
            function updateUrl() {
                const search = $('#searchInput').val();
                const sort = $('#sortSelect').val();
                let url = "{{ route('shop') }}";

                const params = [];
                if (search) params.push(`search=${encodeURIComponent(search)}`);
                if (sort) params.push(`sort=${encodeURIComponent(sort)}`);

                if (params.length > 0) {
                    url += '?' + params.join('&');
                }

                window.location.href = url;
            }

            $('#sortSelect').change(function() {
                updateUrl();
            });

            $('#searchButton').click(function() {
                updateUrl();
            });
        });
    </script>
@endsection
