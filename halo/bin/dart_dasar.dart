void main(List<String> args) {
  //LIST
  List<String> fruits = ['apel', 'pukat', 'nanas', 'mangga', 'pisang'];
  print(fruits);

  //Manupulasi LIST
  fruits.add('jeruk'); //menambah list
  print(fruits);

  fruits.remove('pukat'); //menghapus list
  print(fruits);

  fruits[0] = 'semangka'; //menambah list di indeks-ke
  print(fruits);

  fruits.sort(); //Menyusun list sesuai abjad (jika string)
  print(fruits);

  fruits.shuffle(); //mengacak isi dari list termasuk indeksnya
  print(fruits);

  print(fruits.length); //melihat ukuran list

  print(fruits.first); //melihat indeks pertama di list

  print(fruits.last); //melihat indeks terkahir dari list

  print(fruits.contains('mangga')); //bernilai true jika ada dalam list

  print(fruits.indexOf('pisang')); //melihat indeks ke- dari kata "pisang"

  print(fruits.isEmpty); //berilai true jika list kosong

  print(fruits.isNotEmpty); //bernilau true jika list ada isi

  //SET
  Set<String> animal = {'kucing', 'ayam'};
  print(animal);

  //MANIPULASI SET
  animal.add('kambing');
  print(animal);
  animal.remove('kambing');
  print(animal.length);
  print(animal.contains('ayam'));
  print(animal.isEmpty);
  print(animal.isNotEmpty);

  //MAP
  Map<String, String> produk = {
    'laptop': '10.000',
    'mouse': '20.000',
    'monitor': '40.000',
  };
  print(produk);

  //manipulasi map
  produk['printer'] = '1.500.000';
  print(produk);

  produk.remove('monitor');
  print(produk);

  produk['laptop'] = '60.000';
  print(produk);

  print([produk.keys]);
  print(produk.values);

  print(produk.containsValue('40.000'));

  //Perulangan
}
