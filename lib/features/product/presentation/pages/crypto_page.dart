import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'dart:convert';
import 'package:flutter/foundation.dart';

class CryptoPage extends StatefulWidget {
  const CryptoPage({super.key});

  @override
  State<CryptoPage> createState() => _CryptoPageState();
}

class _CryptoPageState extends State<CryptoPage> {
  late WebSocketChannel _channel;

  double? previousPrice;
  Color priceColor = Colors.green;

  @override
  void initState() {
    super.initState();

    // ✅ FIX URL (stream, bukan steam)
    _channel = WebSocketChannel.connect(
      Uri.parse('wss://data-stream.binance.vision/ws/btcusdt@trade'),
    );
  }

  @override
  void dispose() {
    _channel.sink.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Harga Bitcoin'),
        backgroundColor: Colors.orange.shade800,
      ),
      body: StreamBuilder(
        stream: _channel.stream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Koneksi Terputus!'));
          }

          if (!snapshot.hasData) {
            return const Center(child: Text('Menunggu data...'));
          }

          try {
            final String dataString = snapshot.data as String;

            // 🔥 DEBUG (lihat di console)
            print("RAW DATA: $dataString");

            final Map<String, dynamic> dataJson = jsonDecode(dataString);

            // ✅ AMBIL HARGA DARI BINANCE
            final String priceString = dataJson['p'] ?? '0.00';

            final double currentPrice = double.tryParse(priceString) ?? 0.0;

            // ✅ LOGIKA WARNA
            if (previousPrice != null) {
              if (currentPrice > previousPrice!) {
                priceColor = Colors.green;
              } else if (currentPrice < previousPrice!) {
                priceColor = Colors.red;
              }
            }

            previousPrice = currentPrice;

            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.currency_bitcoin,
                    size: 100,
                    color: Colors.orange,
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Harga BTC/USDT (Real-Time):',
                    style: TextStyle(fontSize: 18),
                  ),

                  Text(
                    '\$ ${currentPrice.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: priceColor,
                    ),
                  ),

                  const SizedBox(height: 40),
                  const CircularProgressIndicator(),
                  const SizedBox(height: 20),

                  // 🔴 Freeze
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    onPressed: () {
                      int hasil = 0;
                      for (int i = 0; i < 4000000000; i++) {
                        hasil += i;
                      }
                      print("Selesai! $hasil");
                    },
                    child: const Text(
                      'Siksa Main Thread',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // 🟢 Isolate
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    onPressed: () async {
                      print("Mulai Isolate...");
                      int hasil = await compute(
                        tugasMenghitungBerat,
                        4000000000,
                      );
                      print("Isolate selesai: $hasil");
                    },
                    child: const Text(
                      'Gunakan Isolate',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            );
          } catch (e) {
            return Center(child: Text("Error parsing: $e"));
          }
        },
      ),
    );
  }
}

// ✅ TOP LEVEL FUNCTION
int tugasMenghitungBerat(int jumlahLooping) {
  int hasil = 0;
  for (int i = 0; i < jumlahLooping; i++) {
    hasil += i;
  }
  return hasil;
}
