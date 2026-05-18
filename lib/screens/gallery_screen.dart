import 'package:flutter/material.dart';
import '../widgets/gallery_item.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final List<String> imagePaths = [
      'https://encrypted-tbn0.gstatic.com/shopping?q=tbn:ANd9GcQ3xpulTuW-UjgLBNadruTYPDIyeqcaQFoWBiH6KYDzXx3eB1KfZSZ1ztY-dFMRwma0mD3d7KpxZpzPlqqCrCWDuajaRlGGq10eefLZPmZEEITi7o5b8VSdfluul-pFyc2QCsqCI88&usqp=CAc',
      'https://encrypted-tbn1.gstatic.com/shopping?q=tbn:ANd9GcQpGTrT0sB_qTzPYCOU_qnoTl0h41mfBiis0Z47Eb8wYmbxaeg3CNGSvp456djix-o2_QWtfG-XnP2InHB-Xe3yFsQRTnm2wjtxkS6UCnJXPConMghNGcgh&usqp=CAc',
      'https://encrypted-tbn2.gstatic.com/shopping?q=tbn:ANd9GcSaoSmL3bvos_2l-IJCjhx-Hzk-oRIOiycOeGsKb-ZGi7fGKEk0GnnTy4y9bvwTGoSsHLzw3oLjRS8wt5ZY-1RZFPdPu1Y9NRlDgkCc4lHbR9PtvkvyLU1lcog693UwEmFNIAsqVuM&usqp=CAc',
      'https://encrypted-tbn3.gstatic.com/shopping?q=tbn:ANd9GcSfdFgudb2PQyGvwxeltoWUSZ_kIoF2HNTNAN_fpGtTxAwNCt797imCXlSIZ7x9D2bZGtTqJ3Fmb5SGNVjaXA3yYg9DW7JWes_OfOpulx-Q5NzjwGRW2OtMtrU3-lUTrx9RlIu1Rw&usqp=CAc',
      'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=600',
      'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?q=80&w=600',
      // -------------------------------------------------------------------------------
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQg8hel695HSZIyvwlCrjgpbG6MSAw4H755Tw&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRkjIjFSjXXLEO5ZCRk9S1EkNCCWBgtzVfG1g&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT2FaK-aV6nY5Vq1TpdJjhFj8nInVhd793gcA&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFlrHpsorNnChPDmqI-MOthHrCMyhvs1JVyA&s'
    ];


    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text(
          'Image Gallery',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: imagePaths.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.0,
            mainAxisSpacing: 12.0,
            childAspectRatio: 0.85,
          ),
          itemBuilder: (context, index) {
            return GalleryItem( imageUrl: imagePaths[index]);
          },
        ),
      ),
    );
  }
}