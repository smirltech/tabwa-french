import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tabwa_french/app/services/words_service.dart';
import 'package:tabwa_french/system/configs/configs.dart';
import 'package:tabwa_french/system/helpers/sizes.dart';

import '../../../main.dart';
import '../../models/buggy.dart';

class ContributionsScreen extends StatelessWidget {
  ContributionsScreen({Key? key}) : super(key: key);
  final WordsService _wordsService = Get.find<WordsService>();

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Text('contributions'.tr),
      ),
      body: Center(
        child: Column(
          children: [
            Text(
                    "We are grateful to announce the list of people who have contributed passionately to this community dictionary"
                        .tr,
                    textAlign: TextAlign.justify,
                    style: TextStyle(fontSize: getTextSize(20)))
                .paddingOnly(bottom: getShortSide(10.0)),
            Expanded(child: Obx(() {
              // Built-in DataTable replaces the discontinued easy_table package.
              final List<Buggy> rows = _wordsService.contributions.value;
              DataCell num(int v) => DataCell(Center(child: Text('$v')));
              DataColumn col(String label) => DataColumn(
                    label: Expanded(
                        child: Text(label.tr, textAlign: TextAlign.center)),
                    numeric: true,
                  );
              return SingleChildScrollView(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columnSpacing: getShortSide(16),
                    columns: [
                      DataColumn(label: Text('name'.tr)),
                      col('words'),
                      col('edition'),
                      col('translations'),
                      col('edition'),
                    ],
                    rows: [
                      for (final row in rows)
                        DataRow(cells: [
                          DataCell(Text(row.name)),
                          num(row.wa),
                          num(row.wm),
                          num(row.ta),
                          num(row.tm),
                        ]),
                    ],
                  ),
                ),
              );
            })),
            SizedBox(height: getShortSide(10)),
          ],
        ),
      ).paddingAll(10.0),
    );
  }
}
