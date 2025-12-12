<?php

namespace Database\Seeders;

use App\Models\Comment;
use App\Models\News;
use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class NewsSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $categories = ['Teknologi', 'Politik', 'Olahraga', 'Ekonomi', 'Hiburan'];
        
        $newsData = [
            [
                'title' => 'Teknologi AI Terbaru Mengubah Cara Kerja Developer',
                'content' => 'Kecerdasan Buatan (AI) terus berkembang pesat dan mengubah landscape industri teknologi. Para developer kini dapat memanfaatkan berbagai tools AI untuk meningkatkan produktivitas mereka. Dari code completion hingga debugging otomatis, AI telah menjadi partner yang tak terpisahkan dalam pengembangan software modern. Banyak perusahaan besar seperti Google, Microsoft, dan OpenAI berlomba-lomba mengembangkan teknologi AI yang lebih canggih. Hal ini membuka peluang baru sekaligus tantangan bagi para developer untuk terus beradaptasi dengan perubahan yang sangat cepat ini.',
                'category' => 'Teknologi',
                'image_url' => 'https://images.unsplash.com/photo-1677442136019-21780ecad995?w=800',
            ],
            [
                'title' => 'Pemilu 2024: Kandidat Unggulan Paparkan Visi Misi',
                'content' => 'Menjelang pemilihan umum 2024, para kandidat calon pemimpin negara telah memaparkan visi dan misi mereka kepada publik. Debat publik yang digelar beberapa waktu lalu menjadi ajang bagi para kandidat untuk menunjukkan kapasitas dan program-program unggulan mereka. Isu-isu yang menjadi fokus utama antara lain ekonomi, pendidikan, kesehatan, dan pemberantasan korupsi. Masyarakat diharapkan dapat menentukan pilihan dengan bijak berdasarkan track record dan program kerja yang ditawarkan.',
                'category' => 'Politik',
                'image_url' => 'https://images.unsplash.com/photo-1541872703-74c5e44368f9?w=800',
            ],
            [
                'title' => 'Timnas Indonesia Raih Kemenangan Gemilang',
                'content' => 'Tim nasional sepak bola Indonesia berhasil meraih kemenangan gemilang dalam pertandingan persahabatan melawan tim kuat dari Asia Tenggara. Dengan skor 3-1, Garuda mendominasi jalannya pertandingan dari awal hingga akhir. Pelatih tim menyatakan bahwa persiapan matang dan semangat tinggi para pemain menjadi kunci kesuksesan ini. Kemenangan ini menjadi modal penting menjelang turnamen regional yang akan digelar bulan depan.',
                'category' => 'Olahraga',
                'image_url' => 'https://images.unsplash.com/photo-1579952363873-27f3bade9f55?w=800',
            ],
            [
                'title' => 'Bursa Saham Mengalami Kenaikan Signifikan',
                'content' => 'Indeks Harga Saham Gabungan (IHSG) mengalami kenaikan signifikan pada perdagangan hari ini. Sentimen positif dari pasar global dan data ekonomi domestik yang membaik menjadi pendorong utama penguatan bursa. Sektor perbankan dan teknologi mencatat kinerja terbaik dengan kenaikan hingga 5%. Para analis memperkirakan tren positif ini akan berlanjut dalam beberapa minggu ke depan, didukung oleh kebijakan moneter yang akomodatif dan pemulihan ekonomi yang terus berlanjut.',
                'category' => 'Ekonomi',
                'image_url' => 'https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?w=800',
            ],
            [
                'title' => 'Festival Film Internasional Digelar di Jakarta',
                'content' => 'Festival film internasional bergengsi akan digelar di Jakarta bulan depan. Event tahunan ini menghadirkan berbagai film berkualitas dari berbagai negara. Tidak hanya pemutaran film, festival ini juga mengadakan workshop, talkshow dengan filmmaker ternama, dan kompetisi film pendek. Para pecinta film dari seluruh Indonesia diharapkan dapat hadir dan merasakan pengalaman sinematik yang luar biasa.',
                'category' => 'Hiburan',
                'image_url' => 'https://images.unsplash.com/photo-1478720568477-152d9b164e26?w=800',
            ],
            [
                'title' => 'Revolusi Energi Terbarukan di Indonesia',
                'content' => 'Pemerintah Indonesia terus mendorong pengembangan energi terbarukan sebagai bagian dari komitmen pengurangan emisi karbon. Berbagai proyek pembangkit listrik tenaga surya dan angin sedang dibangun di berbagai daerah. Target pemerintah adalah mencapai 23% energi terbarukan dalam bauran energi nasional pada tahun 2025. Investasi besar-besaran sedang dilakukan untuk mencapai target ambisius ini.',
                'category' => 'Teknologi',
                'image_url' => 'https://images.unsplash.com/photo-1509391366360-2e959784a276?w=800',
            ],
            [
                'title' => 'Startup Lokal Raih Pendanaan Miliaran Rupiah',
                'content' => 'Sebuah startup teknologi lokal berhasil mendapatkan pendanaan tahap awal (seed funding) sebesar 50 miliar rupiah dari investor venture capital ternama. Startup yang bergerak di bidang fintech ini memiliki misi untuk meningkatkan inklusi keuangan bagi masyarakat Indonesia. Dana yang diperoleh akan digunakan untuk pengembangan produk, ekspansi tim, dan penetrasi pasar yang lebih luas.',
                'category' => 'Ekonomi',
                'image_url' => 'https://images.unsplash.com/photo-1559526324-4b87b5e36e44?w=800',
            ],
            [
                'title' => 'Atlet Indonesia Berprestasi di Olimpiade',
                'content' => 'Kontingen Indonesia meraih prestasi membanggakan di ajang Olimpiade dengan membawa pulang beberapa medali. Para atlet yang berlaga di berbagai cabang olahraga menunjukkan dedikasi dan kerja keras mereka. Pemerintah memberikan apresiasi tinggi dan berjanji akan terus mendukung pengembangan olahraga prestasi di tanah air.',
                'category' => 'Olahraga',
                'image_url' => 'https://images.unsplash.com/photo-1461896836934-ffe607ba8211?w=800',
            ],
        ];

        $users = User::all();
        
        if ($users->isEmpty()) {
            echo "Please create users first!\n";
            return;
        }

        foreach ($newsData as $data) {
            $news = News::create([
                'user_id' => $users->random()->id,
                'title' => $data['title'],
                'content' => $data['content'],
                'category' => $data['category'],
                'image_url' => $data['image_url'],
                'author' => $users->random()->name,
                'views' => rand(100, 5000),
            ]);

            // Add some comments to each news
            $commentCount = rand(2, 5);
            for ($i = 0; $i < $commentCount; $i++) {
                Comment::create([
                    'user_id' => $users->random()->id,
                    'news_id' => $news->id,
                    'content' => $this->getRandomComment(),
                ]);
            }
        }
    }

    private function getRandomComment()
    {
        $comments = [
            'Artikel yang sangat informatif, terima kasih!',
            'Saya setuju dengan pendapat ini.',
            'Berita yang menarik untuk dibaca.',
            'Kapan akan ada update selanjutnya?',
            'Terima kasih atas informasinya!',
            'Sangat bermanfaat sekali.',
            'Ditunggu artikel berikutnya.',
            'Informasi yang sangat berguna!',
            'Saya kurang setuju dengan poin ini.',
            'Perlu penjelasan lebih lanjut.',
        ];

        return $comments[array_rand($comments)];
    }
}
