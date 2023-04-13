# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)

User.create(email: "admin@mail.com", password: 123123)

InteriorAndLandscapeCategory.create([{ name: 'Interior'}, { name: 'Landscape'}])

CanopyAndFenceCategory.create([{ name: 'Pagar'}, { name: 'Kanopi'}])

BannerService.create([{ name: 'Desain Arsitektur' }, { name: 'Interior & Landscape' }, { name: 'Pagar & Kanopi' }, { name: 'Bangun & Renovasi' }, { name: 'Servis Tukang' }])

ArchitectureDesignCategory.create([
  { name: 'Arsitektur' },
  { name: 'Struktural' },
  { name: 'Utilitas Bangunan' },
  { name: 'Rancangan Anggaran Biaya' },
])

ArchitectureDesign.create([
  { 
    name: 'Basic',
    description: 'Paket standard dengan harga terjangkau.Cocok digunakan untuk kebutuhan desain rumah yang simple. Misal renovasi fasade rumah,
                  membuat denah rumah sederhana, dan lainnya.',
    price: 10000,
    whatsapp_messages: 'Hai mingun, aku mau pesan paket desain arsitek Basic dong'
  },
  { 
    name: 'Medium',
    description: 'Memiliki kelengkapan gambar yang cukup untuk dasar membangun rumah. Cocok untuk rumah sederhana atau untuk anda yang sudah
                  memiliki tukang dan kemampuan untuk membangun rumah sendiri tanpa kontraktor.',
    price: 15000,
    whatsapp_messages: 'Hai mingun, aku mau pesan paket desain arsitek Medium dong'
  },
  { 
    name: 'Advance',
    description: 'Memiliki gambar yang cukup lengkap. Sangat baik untuk dijadikan acuan membangun rumah saat di lapangan. Paket ini bisa digunakan
                  untuk pegangan tukang, mandor, atau kontraktor.',
    price: 15000,
    whatsapp_messages: 'Hai mingun, aku mau pesan paket desain arsitek Medium dong'
  }
])

ArchitectureDesignItem.create([
  { 
    name: 'Desain Denah, Desain Tampak 3D Eksterior, Gambar Tampak Kerja',
    architecture_design_category_id: 1,
    architecture_design_id: 1
  }, #paket basic

  { 
    name: 'Desain Denah, Desain Tampak 3D Eksterior, Gambar Tampak Kerja, Gambar Potongan',
    architecture_design_category_id: 1,
    architecture_design_id: 2
  }, 
  { 
    name: 'Denah pondasi, Denah sloof, Denah Kolom, Rencana Atap',
    architecture_design_category_id: 2,
    architecture_design_id: 2
  }, 
  { 
    name: 'Gambar plumbing, Detail septictank dan resapan',
    architecture_design_category_id: 3,
    architecture_design_id: 2
  }, #paket medium

  { 
    name: 'Desain Denah, Desain Tampak 3D Eksterior, Detail kusen pintu jendela, Denah pola lantai, Detail kamar mandi, Detail meja dapur, Detail tangga, Gambar Tampak Kerja, Gambar Potongan',
    architecture_design_category_id: 1,
    architecture_design_id: 3
  }, 
  { 
    name: 'Denah pondasi, Denah sloof, Denah Kolom, Denah balok dan dak, Denah ringbalok, Rencana Atap',
    architecture_design_category_id: 2,
    architecture_design_id: 3
  }, 
  { 
    name: 'Instalasi listrik, stopkontak dan lampu, Gambar plumbing, Detail septictank dan resapan',
    architecture_design_category_id: 3,
    architecture_design_id: 3
  },
  
  { 
    name: 'Rincian biaya bangun',
    architecture_design_category_id: 4,
    architecture_design_id: 3
  } #paket Advance
])


HouseRepairmentCategory.create([
  { name: 'Arsitektur' }
])

HouseRepairment.create([
  { 
    name: 'Kosultasi Renovasi',
    description: 'Paket konsultasi renovasi tanpa melibatkan tim kami sebagai kontraktor pembangunan, Paket ini bisa digunakan untuk pegangan tukang,
                  mandor, atau kontraktor.',
    price: 50000,
    whatsapp_messages: 'Hai mingun, aku mau pesan paket Konsultasi Renovasi dong'
  },
])

HouseRepairmentItem.create([
  { 
    name: 'Denah 2D, Desain Tampak 3D Eksterior, Gambar Kerja (Detail Engineering Design), Perhitungan struktur bangunan Anda, Acuan jadwal pengerjaan, Gambar perubahan jalur pipa, gambar jalur listrik dll',
    house_repairment_category_id: 1,
    house_repairment_id: 1
  }
])

HouseDevelopmentCategory.create([
  { name: 'Struktur' },
  { name: 'Dinding' },
  { name: 'Lantai' },
  { name: 'Pintu & Jendela' },
  { name: 'Atap' },
  { name: 'Plafond' },
  { name: 'Sanitair' },
  { name: 'Pengecatan' },
  { name: 'Listrik' },
])

HouseDevelopment.create([
  { 
    name: 'Standart',
    description: 'lorem ipsum',
    price: 3800000,
    whatsapp_messages: 'Hai mingun, aku mau pesan paket Bangun Rumah Standart dong'
  },
  { 
    name: 'Berkualitas',
    description: 'lorem ipsum',
    price: 4200000,
    whatsapp_messages: 'Hai mingun, aku mau pesan paket Bangun Rumah Berkualitas dong'
  },
  { 
    name: 'Istimewa',
    description: 'lorem ipsum',
    price: 500000,
    whatsapp_messages: 'Hai mingun, aku mau pesan paket Bangun Rumah Istimewa dong'
  }
])

HouseDevelopmentItem.create([
  { 
    name: 'Pondasi Batu Kali,
    Sloof Besi SNI,
    Kolom Besi SNI,
    Ring Balok Besi SNI,
    Beton Mutu K175',
    house_development_category_id: 1,
    house_development_id: 1
  },
  { 
    name: 'Bata Merah,
    Plaster/Acian,
    Semen Dynamix',
    house_development_category_id: 2,
    house_development_id: 1
  },
  { 
    name: 'Granit 60×60 Standart,
    Keramik KM 25×25 Standart,
    Dinding Keramik KM 25×40',
    house_development_category_id: 3,
    house_development_id: 1
  },
  { 
    name: 'Pintu Meranti/Setara,
    Jendela Meranti/Setara,
    Pintu KM PVC Standart',
    house_development_category_id: 4,
    house_development_id: 1
  },
  { 
    name: 'Rangka Baja Ringan,
    Genteng Morando/Setara,
    Lisplank 20cm',
    house_development_category_id: 5,
    house_development_id: 1
  },
  { 
    name: 'Gypsum Indoboard/Setara,
    Rangka Besi Hollow,
    Model Flat Ceiling',
    house_development_category_id: 6,
    house_development_id: 1
  },
  { 
    name: 'Kloset Jongkok American St,
    Hand Shower Onda/Setara,
    Keran KM Onda/Setara,
    Pemipaan Air Bersih & Kotor,
    Pipa Wavin/Rucika',
    house_development_category_id: 7,
    house_development_id: 1
  },
  { 
    name: 'Cat Interior Jotun/Setara,
    Cat Eksterior Jotun/Setara',
    house_development_category_id: 8,
    house_development_id: 1
  },
  { 
    name: 'Kabel NYM 3×2.5 & 3×1.5,
    Stop Kontak Brocco/Setara,
    Saklar Lampu Brocco/Setara,
    Panel Listrik Brocco/Setara',
    house_development_category_id: 9,
    house_development_id: 1
  }, #paket biasa

  
  { 
    name: 'Pondasi Batu Kali,
    Cakar Ayam,
    Sloof Besi SNI,
    Kolom Besi SNI,
    Ring Balok Besi SNI,
    Beton Mutu K225',
    house_development_category_id: 1,
    house_development_id: 2
  },
  { 
    name: 'Bata Merah/Hebel,
    Plaster/Acian,
    Semen Dynamix',
    house_development_category_id: 2,
    house_development_id: 2
  },
  { 
    name: 'Granit 60×60 Indogress/Setara,
    Keramik KM 30×30 Kia/setara,
    Dinding KM 30×60 Kia/setara',
    house_development_category_id: 3,
    house_development_id: 2
  },
  { 
    name: 'Pintu Borneo/Setara,
    Jendela Borneo/Alumunium,
    Pintu KM Alumunium/Upvc',
    house_development_category_id: 4,
    house_development_id: 2
  },
  { 
    name: 'Rangka Atap Baja Ringan,
    Genteng Beton Cisangkan,
    Lisplank 30 cm',
    house_development_category_id: 5,
    house_development_id: 2
  },
  { 
    name: 'Gypsum Jayaboard/Setara,
    Rangka Besi Hollow,
    Model Drop Ceiling',
    house_development_category_id: 6,
    house_development_id: 2
  },
  { 
    name: 'Kloset Duduk Toto/Setara,
    Hand Shower Wasser/Setara,
    Keran KM Wasser/Setara,
    Pemipaan Air Bersih & Kotor,
    Pipa Wavin/Rucika',
    house_development_category_id: 7,
    house_development_id: 2
  },
  { 
    name: 'Cat Interior Dulux/Setara,
    Cat Eksterior Dulux/Setara',
    house_development_category_id: 8,
    house_development_id: 2
  },
  { 
    name: 'Kabel NYM Eterna,
    Stop Kontak Philips/Setara,
    Saklar Lampu Philips/Setara,
    Panel Listrik Philips/Setara',
    house_development_category_id: 9,
    house_development_id: 2
  }, #paket berkualitas

  
  { 
    name: 'Pondasi Batu Kali,
    Cakar Ayam,
    Sloof Besi SNI,
    Kolom Besi SNI,
    Ring Balok Besi SNI,
    Beton Mutu K225',
    house_development_category_id: 1,
    house_development_id: 3
  },
  { 
    name: 'Bata Merah/Hebel,
    Plaster/Acian,
    Semen Tigaroda',
    house_development_category_id: 2,
    house_development_id: 3
  },
  { 
    name: 'Granit 60×120 Essenza/Setara,
    Granit KM 60×60 Roman/Setara,
    Dinding KM Roman/Setara',
    house_development_category_id: 3,
    house_development_id: 3
  },
  { 
    name: 'Pintu Kayu Jati/Setara,
    Jendela Jati/Upvc,
    Pintu KM Upvc',
    house_development_category_id: 4,
    house_development_id: 3
  },
  { 
    name: 'Rangka Baja Ringan,
    Genteng Keramik Kenmuri/Setara,
    Lisplank 30cm Exp. Conwood',
    house_development_category_id: 5,
    house_development_id: 3
  },
  { 
    name: 'Pvc/Wpc/Conwood,
    Rangka Besi Hollow,
    Model Custom',
    house_development_category_id: 6,
    house_development_id: 3
  },
  { 
    name: 'Kloset Duduk Kohler/Setara,
    Hand Shower Toto/Setara,
    Keran Toto/Setara,
    Pemipaan Air Bersih & Kotor,
    Pipa Wavin/Rucika',
    house_development_category_id: 7,
    house_development_id: 3
  },
  { 
    name: 'Cat Interior Dulux Premium,
    Cat Eksterior Dulux Premium',
    house_development_category_id: 8,
    house_development_id: 3
  },
  { 
    name: 'Kabel NYM Supreme/Setara,
    Stop Kontak Schneider/Setara,
    Saklar Lampu Schneider/Setara,
    Panel Listrik Schneider/Setara',
    house_development_category_id: 9,
    house_development_id: 3
  }, #paket istimewa


])