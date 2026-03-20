class Book {
  String name;
  String image;
  String description;
  double rate;
  int page;
  String categoryBook;
  String language;
  String author;

  Book({
    required this.name,
    required this.image,
    required this.description,
    required this.rate,
    required this.page,
    required this.categoryBook,
    required this.language,
    required this.author,
  });
}
List<Book> favoriteBooks = [];

List<Book> listBook = [
  Book(
    name: 'Seporsi Mie Ayam Sebelum Mati',
    image: 'images/1-novel.png',
    description :
    '''
    Ale, seorang pria berusia 37 tahun memiliki tinggi badan 189 cm dan berat 138 kg. Badannya bongsor, berkulit hitam, dan memiliki masalah dengan bau badan. Sejak kecil, Ale hidup di lingkungan keluarga yang tidak mendukungnya. Ia tak memiliki teman dekat dan menjadi korban perundungan di sekolahnya.
    Ale didiagnosis psikiaternya mengalami depresi akut. Bukannya Ale tidak peduli untuk memperbaiki dirinya sendiri, ia peduli. Ale telah berusaha mengatasi masalah-masalah yang timbul dari dirinya agar ia diterima di lingkungan pertemanan. Namun usahanya tidak pernah berhasil. Bahkan keluarganya pun tidak mendukungnya saat Ale membutuhkan sandaran dan dukungan.
    
    Atas itu semua, Ale memutuskan untuk mati. Ia mempersiapkan kematiannya dengan baik. Agar ketika mati pun, Ale tidak banyak merepotkan orang. Dua puluh empat jam dari sekarang, ia akan menelan obat antidepresan yang dia punya sekaligus. Sebelum waktu itu tiba, Ale membersihkan apartemennya yang berantakan, makan makanan mahal yang tak pernah ia beli, pergi berkaraoke dan menyanyi sepuasnya hingga mabuk.
    
    Saat 24 jam itu tiba, Ale telah bersiap dengan kemeja hitam dan celana hitam, bak baju melayat ke pemakamannya sendiri. Ia kenakan topi kecurut ulang tahun dan meletuskan konfeti yang ia beli untuk dirinya sendiri. “Selamat ulang tahun yang terakhir, Ale.”
    
    Ale siap menenggak seluruh obat antidepresan yang ia punya. Saat ia memain-mainkan botolnya, Ale terdiam saat membaca anjuran di kemasan botol itu, dikonsumsi sesudah makan. Seketika perutnya berbunyi. Dan Ale pun memutuskan untuk makan dulu sebelum mengakhiri hidupnya. Setidaknya, itu akan menjadi satu-satunya keputusan yang bisa dia ambil atas kehendaknya sendiri. Setelah selama hidupnya ia tak pernah mampu melakukan hal-hal yang ia inginkan.
    
    Ale akan makan seporsi mie ayam sebelum mati.
    ''',
    rate: 4.5,
    page: 216,
    categoryBook: 'Novel Fiksi Reflektif',
    language: 'IDN',
    author: 'Brian Khrisna',
  ),
  Book(
    name: 'Laut Bercerita',
    image: 'images/2-novel.png',
    description :
    '''
    Buku ini terdiri atas dua bagian. Bagian pertama mengambil sudut pandang seorang mahasiswa aktivis bernama Laut, menceritakan bagaimana Laut dan kawan-kawannya menyusun rencana, berpindah-pindah dalam pelarian, hingga tertangkap oleh pasukan rahasia. Sedangkan bagian kedua dikisahkan oleh Asmara, adik Laut. Bagian kedua mewakili perasaan keluarga korban penghilangan paksa, bagaimana pencarian mereka terhadap kerabat mereka yang tak pernah kembali.

    Buku ini ditulis sebagai bentuk tribute bagi para aktivis yang diculik, yang kembali, dan yang tak kembali dan keluarga yang terus menerus sampai sekarang mencari-cari jawaban.
    
    Novel ini merupakan perwujudan dalam bentuk fiksi bahwa kita sebagai bangsa Indonesia tidak boleh melupakan sejarah yang telah membentuk sekaligus menjadi tumpuan bangsa Ini. Novel ini juga mengajak pembaca menguak misteri-misteri bangsa ini yang mana tidak diajarkan di sekolah. Walaupun novel ini adalah fiksi, laut bercerita menunjukkan kepada pembaca bahwa negeri ini pernah memasuki masa pemerintahan yang kelam.
    ''',
    rate: 4.4,
    page: 400,
    categoryBook: 'Novel Fiksi Sejarah',
    language: 'IDN',
    author: 'Leila Salikkha Chudori',
  ),
  Book(
    name: 'Pukul Setengah Lima',
    image: 'images/3-novel.png',
    description :
    '''
    Alina membenci hidupnya. Ia menciptakan realitas baru dengan menjelma menjadi seseorang bernama Marni ketika berkenalan dengan laki-laki yang ia temui di bus pada petang pukul setengah lima. Apakah kebohongan itu berhasil menyelamatkannya atau malah menambah kesialan dalam hidupnya? Bagaimana nasib laki-laki yang telanjur jatuh hati pada Marni itu? Apakah Alina mampu menjaga identitas rahasianya? Apakah Alina bisa menyukai hidupnya meski dalam sebuah kepalsuan yang sempurna?
    
    Berikut adalah beberapa poin penting dari novel Pukul Setengah Lima:
    Alina adalah seorang gadis yang membenci hidupnya. Ia merasa hidupnya selalu sial dan tidak pernah ada yang berjalan sesuai keinginannya.
    Alina bertemu dengan Bima, seorang laki-laki yang menunjukkan perhatian padanya. Alina pun memutuskan untuk menciptakan realitas baru dengan menjelma menjadi seseorang bernama Marni.
    Alina dan Bima pun mulai menjalin hubungan. Alina pun mulai merasa bahagia dengan kehidupannya sebagai Marni.
    Namun, Alina juga mulai merasa bersalah karena telah membohongi Bima.
    Alina pun harus menghadapi dilema. Ia harus memilih antara melanjutkan kebohongan yang telah ia ciptakan atau mengungkapkan kebenaran kepada Bima.
    ''',
    rate: 4.2,
    page: 208,
    categoryBook: 'Novel Fiksi',
    language: 'IDN',
    author: 'Rintik Sendu-Tsana',
  ),
  Book(
    name: 'Hujan',
    image: 'images/4-novel.png',
    description :
    '''
    Novel Hujan merupakan novel yang mengisahkan kisah cinta serta perjuangan hidup Lail. Saat usianya baru menginjak 13 tahun, Lail menjadi seorang yatim piatu akibat ayah dan ibu Lail yang terkena letusan Gunung Api Purba dan gempa yang membuat kota tempat mereka tinggal hancur.

    Lail yang pada saat itu juga termasuk korban bencana berhasil diselamatkan oleh anak laki-laki bernama Esok. Lail dan Esok akhirnya menjadi sepasang yang tak terpisahkan sampai akhirnya mereka harus berpisah karena tempat pengungsian yang mereka tinggali tutup. Lail akhirnya menetap di sebuah panti sosial dan Esok diangkat menjadi anak salah satu keluarga.
    
    Mereka menjalani kehidupannya masing-masing. Pertemuan mereka untuk melepas rindu dilakukan rutin sebulan sekali meski akhirnya jadwal pertemuan harus diubah akibat Esok yang harus meneruskan pendidikan di Ibu Kota. Pertemuan mereka berubah menjadi setiap Esok berlibur semester. Frekuensi pertemuan keduanya semakin jarang.
    
    Sampai suatu ketika, ayah angkat Esok, wali kota, menemui Lail dan memohon agar Lail menolak tiket yang akan diberikan esok agar tiket tersebut dapat diberikan ke anaknya. Kesalahpahaman pun terjadi. Lail tak kunjung mendapatkan kabar dari Esok. Akhirnya, Lail memutuskan untuk masuk ke ruang modifikasi ingatan. Lail ingin semua memori dan beban yang ada di ingatannya menghilang. Lantas apa yang akan terjadi pada kisah Lail dan Esok?    
    ''',
    rate: 4.5,
    page: 320,
    categoryBook: 'Novel Sci-Fi',
    language: 'IDN',
    author: 'Tere Liye',
  ),
  Book(
    name: 'Tentang Kamu',
    image: 'images/5-novel.png',
    description :
    '''
    Bukan persoalan cinta, novel Tentang Kamu lebih tepatnya digolongkan sebagai novel misteri ataupun seperti detektif. Akan tetapi, selayaknya berbagai karya tulis novel Tere Liye lainnya, novel ini erat dengan berbagai nilai, seperti makna sebuah perjuangan, persahabatan, dan kekeluargaan.

    Cerita dalam novel ini diawali dengan sebuah logika yang bisa dikatakan cukup simpel dan sederhana untuk diikuti oleh sebagian pembacanya. Namun, kisah tersebut beranak-pinak menjadi kisah yang rumit dan terkesan tidak realistis saat menjelang bagian akhir–yang mana muncul seorang tokoh antagonis.
    ''',
    rate: 4.6,
    page: 503,
    categoryBook: 'Novel Drama-Misteri',
    language: 'IDN',
    author: 'Tere Liye',
  ),
  Book(
    name: 'Home Sweet Loan',
    image: 'images/6-novel.png',
    description :
    '''
    Empat orang yang berteman sejak SMA bekerja di perusahaan yang sama meski beda nasib. Di usia 31 tahun, mereka berburu rumah idaman yang minimal nyerempet Jakarta. Kaluna, pegawai Bagian Umum, yang gajinya tak pernah menyentuh dua digit. Gadis ini bekerja sampingan sebagai model bibir, bermimpi membeli rumah demi keluar dari situasi tiga kepala keluarga yang bertumpuk di bawah satu atap. Di tengah perjuangannya menabung, Kaluna dirongrong oleh kekasihnya untuk pesta pernikahan mewah.

    Selain itu, ada juga masalah hutang keluarganya. Masalah-masalah ini menjadikan Kaluna merasa menjadi rakyat jelata saja tidak cukup membuat kepalanya mumet luar biasa. Tanisha, ibu satu anak yang menjalani Long Distance Marriage, mencari rumah murah dekat MRT yang juga bisa menampung mertuanya.

    Kamamiya, yang berambisi menjadi selebgram, mencari apartemen cantik untuk diunggah ke media sosial demi memenuhi gengsinya agar bisa menikah dengan pria kaya. Danan, anak tunggal tanpa beban yang akhirnya berpikir untuk berhenti hura-hura, dan membeli aset agar bisa pensiun dengan tenang. Apakah keempat sahabat ini berhasil menemukan rumah yang mampu mereka cicil? Dan apakah Kaluna bisa membentuk keluarga yang ia impikan?
    ''',
    rate: 4.1,
    page: 312,
    categoryBook: 'Novel Metropop, Drama, dan Slice of Life',
    language: 'IDN',
    author: 'Almira Bastari',
  ),
  Book(
    name: 'Cantik Itu Luka',
    image: 'images/7-novel.jpg',
    description :
    '''
    Hidup di era kolonialisme bagi para wanita dianggap sudah setara seperti hidup di neraka. Terutama bagi para wanita berparas cantik yang menjadi incaran tentara penjajah untuk melampiaskan hasrat mereka. Itu lah takdir miris yang dilalui Dewi Ayu, demi menyelamatkan hidupnya sendiri Dewi harus menerima paksaan menjadi pelacur bagi tentara Belanda dan Jepang selama masa kedudukan mereka di Indonesia.

    Kecantikan Dewi tidak hanya terkenal dikalangan para penjajah saja, seluruh desa pun mengakui pesona parasnya itu. Namun bagi Dewi, kecantikannya ini seperti kutukan, kutukan yang membuat hidupnya sengsara, dan kutukan yang mengancam takdir keempat anak perempuannya yang ikut mewarisi genetik cantiknya.

    Tapi tidak dengan satu anak terakhir Dewi, si Cantik, yang lahir dengan kondisi buruk rupa. Tak lama setelah mendatangkan Cantik ke dunia, Dewi harus berpulang. Tapi di satu sore, dua puluh satu tahun kemudian, Dewi kembali, bangkit dari kuburannya. Kebangkitannya menguak kutukan dan tragedi keluarga.

    Bagaimana takdir yang akan menghampiri si Cantik? Apa yang membuat Dewi harus kembali ke dunia bak neraka ini? Ungkap rahasia dibalik misteri kisah masa kolonial dalam novel Cantik Itu Luka karya Eka Kurniawan.
    ''',
    rate: 4.1,
    page: 508,
    categoryBook: 'Novel Fiksi Sejarah',
    language: 'IDN',
    author: 'Eka Kurniawan',
  ),
  Book(
    name: 'Loneliness',
    image: 'images/8-novel.jpg',
    description :
    '''
    Dan di sinilah kamu, menyentuh buku ini, sendiri saja, trying to feel something, trying to find a friend, dan kamu sudah ada di langkah yang tepat karena dengan buku ini akan membantumu berdamai dengan rasa sepi.
    Isi buku:
    Jujur, aku merasa nggak punya teman.
    Aku cuma butuh teman cerita, satu aja.
    Sekarang, aku seseorang tanpa circle.
    Aku selalu jadi opsi kedua di hidup orang.
    Latihan berteman dengan diri sendiri.
    Jadi dewasa itu sepi, ya.
    Keluargaku nggak sehangat keluarga lain.
    Kayaknya, nggak ada yang sayang sama aku.
    Aku nggak pernah punya kisah cinta.
    Cara paling ampuh berdamai dengan kesepian.
    ''',
    rate: 4.7,
    page: 306,
    categoryBook: 'Novel Fiksi Sastra & Psikologis',
    language: 'IDN',
    author: 'Alvi Syahrin',
  ),
  Book(
    name: 'Naruto Shippuden',
    image: 'images/1-komik.png',
    description : 'Naruto Shippuden mengisahkan Naruto Uzumaki remaja yang kembali ke Konoha setelah 2,5 tahun berlatih bersama Jiraiya. Ia menghadapi ancaman organisasi Akatsuki yang memburu monster berekor, perjuangan menyelamatkan Sasuke Uchiha, serta memikul tanggung jawab besar sebagai ninja terkuat guna melindungi teman dan desanya, Konoha',
    rate: 5.0,
    page: 210,
    categoryBook: 'Komik Fantasi, Petualangan',
    language: 'IDN',
    author: 'Masashi Kishimoto',
  ),
  Book(
    name: 'Black Clover',
    image: 'images/2-komik.jpg',
    description : 'Black Clover berkisah tentang Asta, anak yatim piatu yang lahir tanpa sihir di dunia di mana sihir adalah segalanya. Bersama rival sekaligus sahabatnya, Yuno, yang berbakat sihir, Asta bercita-cita menjadi Kaisar Sihir. Meski tanpa sihir, Asta mendapatkan grimoire semanggi lima daun dengan kekuatan anti-sihir untuk menantang takdir.',
    rate: 4.8,
    page: 210,
    categoryBook: 'Komik Fantasi, Adventure',
    language: 'IDN',
    author: 'Yūki Tabata',
  ),
];
