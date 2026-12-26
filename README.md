\# Dikejar Laury - Typing Run



> \*\*Status: masih dalam pengembangan (belum final).\*\*



Game \*endless runner\* 3D yang dibuat dengan Processing (Java Mode) untuk tugas kuliah. Pemain berlari menghindari rintangan sambil dikejar babi bernama Laury, dan harus mengetik kalimat dengan cepat di setiap gerbang.



\## Fitur

\- 3 jalur lari, lompat, dan meluncur

\- 6 jenis rintangan: batu, batang kayu, tembok bata, gerobak, palang kayu, dan gapura batu

\- Gerbang ketik (3 nyawa)

\- 4 power-up: Magnet, Skor 2X, Perisai, dan Nyawa +1

\- Menu utama, efek suara, dan penyimpanan highscore



\## Cara Menjalankan

1\. Instal \[Processing](https://processing.org/download).

2\. Instal library \*\*Sound\*\* lewat \*Sketch > Import Library > Manage Libraries\*.

3\. Buka `DikejarLaury.pde` (nama folder harus `DikejarLaury`).

4\. Tekan \*\*Run\*\*.



\## Kontrol

| Aksi | Keyboard | Mouse |

|---|---|---|

| Pindah jalur | A / D atau panah kiri / kanan | Geser kiri / kanan |

| Lompat | W, Spasi, atau panah atas | Geser atas |

| Meluncur | S atau panah bawah | Geser bawah |

| Mengetik di gerbang | Keyboard | Klik keyboard di layar |



\## Aturan

\- Menabrak rintangan langsung \*game over\*, kecuali sedang memakai Perisai.

\- Gagal mengetik di gerbang mengurangi 1 nyawa. Nyawa habis berarti \*game over\*.

\- Perisai tidak berlaku di gerbang ketik.



\## Power-up

| Power-up | Efek |

|---|---|

| Magnet | Menarik koin selama 10 detik |

| 2X | Skor koin dan bonus ketik dua kali lipat selama 15 detik |

| Perisai | Menahan 1 tabrakan, berlaku 20 detik |

| Nyawa +1 | Menambah nyawa, atau skor +200 jika nyawa penuh |



\## Struktur File

| File | Isi |

|---|---|

| `DikejarLaury.pde` | Variabel global, `setup()`, dan `draw()` |

| `GameLogic.pde` | Alur permainan |

| `Player.pde`, `Pig.pde` | Gerakan dan gambar karakter |

| `Obstacles.pde`, `Coins.pde`, `PowerUps.pde` | Rintangan, koin, dan power-up |

| `Typing.pde`, `WordBank.pde` | Gerbang ketik dan daftar kalimat |

| `Controls.pde` | Input keyboard dan mouse |

| `Menu.pde`, `HUD.pde` | Menu dan tampilan layar |

| `World.pde`, `Shapes.pde` | Lingkungan dan bentuk 3D |

| `Sound.pde` | Efek suara |



\## Rencana Selanjutnya

\- \[ ] Versi p5.js

\- \[ ] Bisa dimainkan di Android

\- \[ ] Pengujian dan penyeimbangan tingkat kesulitan

