import 'dart:typed_data';

import 'package:bidan/app/shared/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResultItem extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String phone;
  final VoidCallback? onTap;

  const ResultItem({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.phone,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 155,
        height: 172,
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            width: 2,
            color: whiteColor,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage(
                    imageUrl,
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 13,
            ),
            Text(
              name,
              style: blackTextStyle.copyWith(
                fontSize: 16,
                fontWeight: medium,
              ),
            ),
            const SizedBox(
              height: 2,
            ),
            Text(
              phone,
              style: greyTextStyle.copyWith(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultItemFormPemantauan extends StatelessWidget {
  final ImageProvider widgetImage;
  final String name;
  final String phone;
  final VoidCallback? onTap;

  const ResultItemFormPemantauan({
    super.key,
    required this.widgetImage,
    required this.name,
    required this.phone,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            width: 2,
            color: whiteColor,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(
              height: 5,
            ),
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(image: widgetImage)),
            ),
            const SizedBox(
              height: 13,
            ),
            Text(
              name,
              style: blackTextStyle.copyWith(
                fontSize: 16,
                fontWeight: medium,
              ),
            ),
            const SizedBox(
              height: 2,
            ),
            Text(
              phone,
              style: greyTextStyle.copyWith(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultListKehamilan extends StatelessWidget {
  final int? no;
  final String? hariPertamaHaidTerakhir;
  final String? hariPerkiraanLahir;
  final VoidCallback? onTap;

  const ResultListKehamilan({
    super.key,
    this.no,
    this.hariPertamaHaidTerakhir,
    this.hariPerkiraanLahir,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 155,
        margin: const EdgeInsets.only(
          bottom: 20,
          top: 10,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            width: 2,
            color: whiteColor,
          ),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: 80,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(15),
                  color: getRandomColor(),
                ),
                child: Center(
                    child: Text(
                  '$no',
                  style: whiteTextStyle.copyWith(
                    fontSize: 35,
                    fontWeight: black,
                  ),
                )),
              ),
              const SizedBox(
                width: 20,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'HPHT',
                    style: blackTextStyle.copyWith(
                      fontSize: 16,
                      fontWeight: medium,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    '$hariPertamaHaidTerakhir',
                    style: greyTextStyle.copyWith(fontSize: 15),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'HPL',
                    style: blackTextStyle.copyWith(
                      fontSize: 16,
                      fontWeight: medium,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    '$hariPerkiraanLahir',
                    style: greyTextStyle.copyWith(fontSize: 15),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultKehamilanDetail extends StatelessWidget {
  final String? hariPertamaHaidTerakhir;
  final String? hariPerkiraanLahir;
  final String? riwayatKomplikasiKehamilandanPersalinanSebelumnya;
  final String? riwayatPenyakit;
  final String? riwayatPenyakitKeluarga;
  final String? riwayatPerilakuBerisiko;
  final int? bbSebelumHamil;
  final int? TB;
  final int? IMT;
  final int? Kehamilan;
  final int? persalinan;
  final int? keguguran;
  final int? anakHidup;
  final VoidCallback? onTap;

  const ResultKehamilanDetail({
    super.key,
    this.hariPertamaHaidTerakhir,
    this.hariPerkiraanLahir,
    this.riwayatKomplikasiKehamilandanPersalinanSebelumnya,
    this.riwayatPenyakit,
    this.riwayatPenyakitKeluarga,
    this.riwayatPerilakuBerisiko,
    this.bbSebelumHamil,
    this.TB,
    this.IMT,
    this.Kehamilan,
    this.persalinan,
    this.keguguran,
    this.anakHidup,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 155,
        margin: const EdgeInsets.only(
          bottom: 20,
          top: 10,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            width: 2,
            color: whiteColor,
          ),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hari Pertama Haid Terakhir',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: medium,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  '$hariPertamaHaidTerakhir',
                  style: greyTextStyle.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Hari Perkiraan Lahir',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: medium,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  '$hariPerkiraanLahir',
                  style: greyTextStyle.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Riwayat Komplikasi Kehamilan dan Persalinan Sebelumnya',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: medium,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  '$riwayatKomplikasiKehamilandanPersalinanSebelumnya',
                  style: greyTextStyle.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Riwayat Penyakit',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: medium,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  '$riwayatPenyakit',
                  style: greyTextStyle.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Riwayat Penyakit Keluarga',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: medium,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  '$riwayatPenyakitKeluarga',
                  style: greyTextStyle.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Riwayat Perilaku Berisiko',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: medium,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  '$riwayatPerilakuBerisiko',
                  style: greyTextStyle.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'BB Sebelum Hamil',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: medium,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  '$bbSebelumHamil',
                  style: greyTextStyle.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Tinggi Badan',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: medium,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  '$TB',
                  style: greyTextStyle.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'IMT',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: medium,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  '$IMT',
                  style: greyTextStyle.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Kehamilan',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: medium,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  '$Kehamilan',
                  style: greyTextStyle.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Persalinan',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: medium,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  '$persalinan',
                  style: greyTextStyle.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Keguguran',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: medium,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  '$keguguran',
                  style: greyTextStyle.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Anak Hidup',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: medium,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  '$anakHidup',
                  style: greyTextStyle.copyWith(fontSize: 15),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultListPemantauan extends StatelessWidget {
  final String? kunjungan;
  final VoidCallback? onTap;

  const ResultListPemantauan({
    super.key,
    this.kunjungan,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: getRandomColor(),
              ),
              child: Center(
                  child: Text(
                '$kunjungan',
                style: whiteTextStyle.copyWith(
                  fontSize: 35,
                  fontWeight: black,
                ),
              )),
            ),
          ],
        ));
  }
}
