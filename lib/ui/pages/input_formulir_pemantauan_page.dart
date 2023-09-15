import 'package:bidan/shared/pref_pasien.dart';
import 'package:bidan/shared/theme.dart';
import 'package:bidan/ui/widgets/buttons.dart';
import 'package:bidan/ui/widgets/forms.dart';
import 'package:flutter/material.dart';

class InputFormulirPemantauanPage extends StatefulWidget {
  const InputFormulirPemantauanPage({Key? key}) : super(key: key);

  @override
  State<InputFormulirPemantauanPage> createState() =>
      _InputFormulirPemantauanPagePageState();
}

class _InputFormulirPemantauanPagePageState
    extends State<InputFormulirPemantauanPage> {
  final formKey = GlobalKey<FormState>();
  final nomorRekamMedisController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    var nomorRekamMedis = await PrefPasien.readNomorRekamMedis();

    nomorRekamMedisController.text = nomorRekamMedis;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('INPUT FORMULIR PEMANTAUAN'),
        leading: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, '/input-kehamilan');
          },
          icon: Icon(
            Icons.arrow_back,
            color: blackColor,
          ),
        ),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
          ),
          children: [
            const SizedBox(
              height: 30,
            ),
            Container(
              padding: const EdgeInsets.all(22),
              margin: const EdgeInsets.only(bottom: 30),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: whiteColor,
              ),
              child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFormField(
                        title: 'ID Ibu',
                        controller: nomorRekamMedisController,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveNomorRekamMedis(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFillButton(
                        title: 'Continue',
                        onPressed: () {
                          Navigator.pushNamed(context, "/input-kehamilan");

                          // if (kategori.isEmpty &&
                          //     tanggalControl.text.isEmpty &&
                          //     jumlahControl.text.isEmpty &&
                          //     catatanControl.text.isEmpty) {
                          //   CustomSnackBar.showToast(
                          //       context, 'Inputan masih kosong!');
                          // } else {
                          // save(
                          //     context,
                          //     tanggalControl.text,
                          //     kategori,
                          //     group.toString().split('.').last,
                          //     int.parse(jumlahControl.text),
                          //     catatanControl.text);
                          // Navigator.pop(context);
                          // }
                        },
                      ),
                    ],
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
