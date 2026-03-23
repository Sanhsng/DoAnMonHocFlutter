import 'package:flutter/material.dart';
import 'package:shopgiaydep_flutter/Provider/auth_provider.dart';
import 'package:shopgiaydep_flutter/Provider/danhmucsanpham_provider.dart';
import 'package:shopgiaydep_flutter/Provider/dathang_provider.dart';
import 'package:shopgiaydep_flutter/Provider/diachi_provider.dart';
import 'package:shopgiaydep_flutter/Provider/chitietsanpham_provider.dart';
import 'package:shopgiaydep_flutter/Provider/danhgiasanpham_provider.dart';
import 'package:shopgiaydep_flutter/Provider/favorite_provider.dart';
import 'package:shopgiaydep_flutter/Provider/giamgia_provider.dart';
import 'package:shopgiaydep_flutter/Provider/giohang_provider.dart';
import 'package:shopgiaydep_flutter/Provider/home_provider.dart';
import 'package:shopgiaydep_flutter/Provider/phuongthucthanhtoan_provider.dart';
import 'package:provider/provider.dart';
import 'package:shopgiaydep_flutter/Screen/trangchu_screen.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  final authProvider = AuthProvider();
  await authProvider.loadSaveAuth();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider(create: (_) => HomeScreenProvider()),
        ChangeNotifierProvider(create: (_) => ChiTietSanPhamProvider()),
        ChangeNotifierProvider(create: (_) => DanhGiaProvider()),
        ChangeNotifierProvider(create: (_) => GioHangProvider()),
        ChangeNotifierProvider(create: (_) => DiachiProvider()),
        ChangeNotifierProvider(create: (_) => GiamgiaProvider()),
        ChangeNotifierProvider(create: (_) => PhuongThucThanhToanProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        ChangeNotifierProvider(create: (_) => DanhMucProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider())
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen()
    );
  }
}
