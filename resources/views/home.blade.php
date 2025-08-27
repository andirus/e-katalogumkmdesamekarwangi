@extends('layouts.app')

@section('content')
    <div class="container-fluid p-0">
        <div class="position-relative" 
            style="background-image: url('{{ asset('customer-assets/4.jpg') }}');
                   background-size: cover;
                   background-position: center;
                   height: 500px;">
            <div class="position-absolute top-0 start-0 w-100 h-100" 
                 style="background-color: rgba(0,0,0,0.6);"></div>

            <div class="position-relative h-100 d-flex flex-column justify-content-center align-items-center text-center text-white px-3">
                <h1 class="fw-bold mb-3" style="font-size: 3rem; color: yellow;">
                    Selamat Datang di E-Katalog <br> UMKM Desa Mekarwangi
                </h1>
                <p class="mb-4" style="max-width: 800px;">
                    Temukan produk unggulan dari pelaku UMKM lokal kami. 
                    Jadilah bagian dari transformasi ekonomi kerakyatan berbasis digital.
                </p>
                <div>
                    <a href="{{ route('shop') }}" class="btn btn-warning btn-lg me-2 fw-bold px-4">
                        Lihat Produk
                    </a>
                    <a href="https://wa.me/081311143254" target="_blank" class="btn btn-success btn-lg fw-bold px-4">
                        <i class="fab fa-whatsapp"></i> WhatsApp
                    </a>
                </div>
            </div>
        </div>
    </div>
@endsection
