class Movie {
  String title;
  String director;
  String description;
  String genre;
  String releaseDate;
  String duration;
  String posterAsset;
  List<Map<String, String>> cast;
  double rating;

  Movie({
    required this.title,
    required this.director,
    required this.description,
    required this.genre,
    required this.releaseDate,
    required this.duration,
    required this.posterAsset,
    required this.cast,
    required this.rating,
  });
}

var movieList = [
  Movie(
    title: 'Vincenzo',
    director: 'Hee-won',
    description:
        'Seorang pengacara mafia kembali ke Korea Selatan dan memberantas kejahatan dengan cara unik.',
    genre: 'Crime, Comedy, Drama',
    releaseDate: '2021-02-20',
    duration: '20 eps (70 min/ep)',
    posterAsset: 'images/vincenzo.jpg',
    cast: [
      {
        'name': 'Song Joong-ki',
        'photo': 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/25/Song_Joong-ki_in_2016.jpg/800px-Song_Joong-ki_in_2016.jpg',
      },
      {
        'name': 'Jeon Yeo-been',
        'photo': 'https://upload.wikimedia.org/wikipedia/commons/thumb/d/dc/Jeon_Yeo-been_at_the_Vanishing_press_conference%2C_February_2022_02.jpg/800px-Jeon_Yeo-been_at_the_Vanishing_press_conference%2C_February_2022_02.jpg',
      },
      {
        'name': 'Ok Taec-yeon',
        'photo': 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Ok_Taec-yeon_at_20th_BIFF_Opening_Ceremony.jpg/800px-Ok_Taec-yeon_at_20th_BIFF_Opening_Ceremony.jpg',
      },
    ],

    rating: 8.5,
  ),
  Movie(
    title: 'The Glory',
    director: 'Gil-ho',
    description:
        'Seorang wanita merancang balas dendam terhadap para perundung yang menghancurkan hidupnya.',
    genre: 'Drama, Thriller',
    releaseDate: '2022-12-30',
    duration: '16 eps (60 min/ep)',
    posterAsset: 'images/the_glory.jpg',
    cast: [
      {'name': 'Song Hye-kyo', 'photo': 'https://photos.hancinema.net/photos/largephoto1603117.jpg'},
      {'name': 'Lee Do-hyun', 'photo': 'https://photos.hancinema.net/photos/largephoto1603116.jpg'},
      {'name': 'Lim Ji-yeon', 'photo': 'https://cdn.mos.cms.futurecdn.net/x8vj4hHPUEKgJ4EWWuJKuU-1920-80.jpg'},
    ],
    rating: 8.1,
  ),

  Movie(
    title: 'Crash Landing on You',
    director: 'Jung-hyo',
    description:
        'Seorang pewaris Korea Selatan terdampar di Korea Utara dan jatuh cinta dengan perwira militer.',
    genre: 'Romance, Drama',
    releaseDate: '2019-12-14',
    duration: '16 eps (70 min/ep)',
    posterAsset: 'images/crash.jpg',
    cast: [
      {'name': 'Hyun Bin', 'photo': 'https://tse3.mm.bing.net/th/id/OIP.J3lwLnJjoQG9cBTKbaHpPwHaE8?pid=Api&P=0&h=180'},
      {'name': 'Son Ye-jin', 'photo': 'https://assets-metrostyle.abs-cbn.com/prod/metro.style/media/assets/hyun-bin-crash-landing-on-you-banner_1.jpg?ext=.jpg'},
      {'name': 'Seo Ji-hye', 'photo': 'https://inquirersuper.com.ph/wp-content/uploads/2020/02/crash-landing-on-you-hair-makeup-nm.jpg'},
    ],
    rating: 8.7,
  ),

  Movie(
    title: 'Goblin',
    director: 'Eung-bok',
    description:
        'Seorang jenderal dari masa lalu yang dikutuk menjadi goblin, mencari pengantinnya untuk mengakhiri hidup abadi.',
    genre: 'Fantasy, Romance, Drama',
    releaseDate: '2016-12-02',
    duration: '16 eps (70 min/ep)',
    posterAsset: 'images/goblin.jpg',
    cast: [
      {'name': 'Lee Dong-wook', 'photo': 'https://0.soompi.io/wp-content/uploads/2017/02/07005951/Lee-Dong-Wook-Goblin-2.jpg'},
      {'name': 'Gong Yoo', 'photo': 'https://i.pinimg.com/originals/ef/57/69/ef576950a4e1993714ee965e2bfc90cc.jpg'},
      {'name': 'Kim Go-eun', 'photo': 'https://i.pinimg.com/originals/13/74/9c/13749c3fe7bf238912ea34bbd5dbf5d4.jpg'},
    ],
    rating: 8.7,
  ),
  Movie(
    title: 'Itaewon Class',
    director: 'Sung-yoon',
    description:
        'Seorang mantan narapidana membuka restoran di Itaewon demi membalas dendam dan meraih kesuksesan.',
    genre: 'Drama, Romance',
    releaseDate: '2020-01-31',
    duration: '16 eps (70 min/ep)',
    posterAsset: 'images/itaewon.jpg',
    cast: [
      {'name': 'Park Seo-joon', 'photo': 'https://tse3.mm.bing.net/th/id/OIP.RWC4ETLsVEo3ywS1_yfb3gHaEK?pid=Api&P=0&h=180'},
      {'name': 'Kwon Nara', 'photo': 'https://0.soompi.io/wp-content/uploads/2020/01/30002146/kwon-nara-xpn.jpg'},
      {'name': 'Kim Da-mi', 'photo': 'https://inikpop.com/wp-content/uploads/2020/03/Itaewon-Class-1.png'},
    ],
    rating: 8.2,
  ),

  Movie(
    title: 'Joker',
    director: 'Phillips',
    description:
        'Kisah awal musuh bebuyutan Batman, tentang bagaimana Arthur Fleck menjadi Joker.',
    genre: 'Crime, Drama, Thriller',
    releaseDate: '2019-10-04',
    duration: '2h 2m',
    posterAsset: 'images/joker.jpg',
    cast: [
      {'name': 'Joaquin Phoenix', 'photo': 'https://www.comicbasics.com/wp-content/uploads/2018/09/Joaquin-Phoenix-as-The-Joker-Movie.jpg'},
      {'name': 'Robert De Niro', 'photo': 'https://tse4.mm.bing.net/th/id/OIP.PhSg3KZ54_lTUpBOW3gI7gHaEK?pid=Api&P=0&h=180'},
      {'name': 'Lady Gaga', 'photo': 'https://static1.srcdn.com/wordpress/wp-content/uploads/2024/03/joker-folie-deux-lady-gaga.jpg'},
    ],
    rating: 8.4,
  ),
  Movie(
    title: 'Avengers: Endgame',
    director: 'Anthony',
    description:
        'Para Avengers bersatu kembali untuk mengalahkan Thanos dan mengembalikan keseimbangan alam semesta.',
    genre: 'Action, Adventure, Sci-Fi',
    releaseDate: '2019-04-26',
    duration: '3h 1m',
    posterAsset: 'images/avenger.jpg',
    cast: [
      {'name': 'Robert Downey Jr.', 'photo': 'https://www.themoviedb.org/t/p/original/i4gdramwEU2ilqqwp1iyA5uP3wq.jpg'},
      {'name': 'Scarlett Johansson', 'photo': 'https://i.pinimg.com/originals/c6/43/12/c64312b14dfd1d8ad96aa2e0f0757327.jpg'},
      {'name': 'Chris Evans', 'photo': 'https://c8.alamy.com/comp/2E6CF07/cast-member-chris-evans-arrives-at-the-captain-america-the-first-avenger-film-premiere-in-hollywood-california-july-19-2011-reutersjason-redmond-united-states-tags-entertainment-headshot-2E6CF07.jpg'},
    ],
    rating: 8.4,
  ),
  Movie(
    title: 'Inception',
    director: 'C.Nolan',
    description:
        'Seorang pencuri yang memiliki kemampuan memasuki mimpi orang lain harus melakukan "inception" untuk menanamkan ide.',
    genre: 'Sci-Fi, Thriller',
    releaseDate: '2010-07-16',
    duration: '2h 28m',
    posterAsset: 'images/inception.jpg',
    cast: [
      {'name': 'Tom Hardy', 'photo': 'https://static1.srcdn.com/wordpress/wp-content/uploads/2023/02/tom-hardy-in-inception.jpg'},
      {'name': 'Leonardo DiCaprio', 'photo': 'https://tse1.mm.bing.net/th/id/OIP.uwrZlQ3qrAfja0FoKVEV0wHaE7?pid=Api&P=0&h=180'},
      {'name': 'Joseph Gordon-Levitt', 'photo': 'https://cdn.mos.cms.futurecdn.net/wkaHGp9Kxt7rLBTkHUnqxg.jpg'},
    ],
    rating: 8.8,
  ),
  Movie(
    title: 'Spiderman',
    director: 'Jon Watts',
    description:
        'Peter Parker menghadapi tantangan terbesar ketika identitasnya terbongkar, dan multiverse mulai kacau.',
    genre: 'Action, Adventure, Sci-Fi',
    releaseDate: '2021-12-17',
    duration: '2h 28m',
    posterAsset: 'images/spiderman.jpg',
    cast: [
      {'name': 'Tom Holland', 'photo': 'https://tse1.mm.bing.net/th/id/OIP.RTybNEtvZzFTc-zeQHDCowHaEo?pid=Api&P=0&h=180'},
      {'name': 'Zendaya', 'photo': 'https://tse3.mm.bing.net/th/id/OIP.9fI0LjW9HOmhljiw68mF6gHaDs?pid=Api&P=0&h=180'},
      {'name': 'Andrew Garfield', 'photo': 'https://s-media-cache-ak0.pinimg.com/736x/bd/77/bc/bd77bc136d79aea72fe841c99f3c26ad.jpg'},
    ],
    rating: 8.2,
  ),
  Movie(
    title: 'Interstellar',
    director: 'C.Nolan',
    description:
        'Sebuah misi luar angkasa dilakukan untuk menyelamatkan umat manusia dari kepunahan.',
    genre: 'Adventure, Drama, Sci-Fi',
    releaseDate: '2014-11-07',
    duration: '2h 49m',
    posterAsset: 'images/interstellar.jpg',
    cast: [
      {'name': 'Matthew McConaughey', 'photo': 'https://a.ltrbxd.com/resized/sm/upload/r4/0u/oq/0i/interstellar-1200-1200-675-675-crop-000000.jpg?k=d5d987477d'},
      {'name': 'Anne Hathaway', 'photo': 'https://m.media-amazon.com/images/M/MV5BMTg4MTY3MDUyNl5BMl5BanBnXkFtZTgwMDMyODgxMzE@._V1_.jpg'},
      {'name': 'Michael Caine', 'photo': 'https://static1.srcdn.com/wordpress/wp-content/uploads/2023/03/michael_caine_on_a_farm_in_interstellar.jpg'},
    ],
    rating: 8.6,
  ),
];
