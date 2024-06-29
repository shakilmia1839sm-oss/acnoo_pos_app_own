part of '../views/add_parties_view.dart';

class __AddPartiesDrawerSettings extends StatelessWidget {
  const __AddPartiesDrawerSettings({
    super.key,
    required this.controller,
  });

  final AddPartiesController controller;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return SafeArea(
          child: Drawer(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(24),
              ),
            ),
            child: Column(
              children: [
                //Title
                Container(
                  padding: EdgeInsets.all(16.fWidth(_size)),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: AcnooAppColors.kLine,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        LangKeys.partySetting.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.fWidth(_size),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        child: Icon(Icons.close),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12.fHeight(_size)),

                // Setting Items
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 12.fWidth(_size)),
                    child: Column(
                      children: [
                        // Balance Settings
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              color: Color(0xffDFE7FF),
                              padding: EdgeInsets.symmetric(
                                horizontal: 4.fWidth(_size),
                              ),
                              child: Text(
                                LangKeys.balance.tr,
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            SizedBox(height: 4.fHeight(_size)),
                            ...controller.drawerSettings["balance"]!.entries
                                .map(
                              (entry) => BuildToggleRow(
                                title: controller.businessSettings.titleDict
                                        .getSettingsTitle(
                                      ABSettingsType.PARTY.titlePrefix +
                                          entry.key,
                                    ) ??
                                    '',
                                value: entry.value,
                                onChanged: (value) {
                                  controller.drawerSettings["balance"]![
                                      entry.key] = value;
                                  controller.update();
                                },
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 24.fHeight(_size)),

                        // Party Address
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              color: Color(0xffDFE7FF),
                              padding: EdgeInsets.symmetric(
                                horizontal: 4.fWidth(_size),
                              ),
                              child: Text(
                                LangKeys.partyAddress.tr,
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            SizedBox(height: 4.fHeight(_size)),
                            ...controller.drawerSettings["address"]!.entries
                                .map(
                              (entry) => BuildToggleRow(
                                title: controller.businessSettings.titleDict
                                        .getSettingsTitle(
                                      ABSettingsType.PARTY.titlePrefix +
                                          entry.key,
                                    ) ??
                                    '',
                                value: entry.value,
                                onChanged: (value) {
                                  controller.drawerSettings["address"]![
                                      entry.key] = value;
                                  controller.update();
                                },
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 24.fHeight(_size)),

                        // Party Reference
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              color: Color(0xffDFE7FF),
                              padding: EdgeInsets.symmetric(
                                horizontal: 4.fWidth(_size),
                              ),
                              child: Text(
                                LangKeys.reference.tr,
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            SizedBox(height: 4.fHeight(_size)),
                            ...controller.drawerSettings["reference"]!.entries
                                .map(
                              (entry) => BuildToggleRow(
                                title: controller.businessSettings.titleDict
                                        .getSettingsTitle(
                                      ABSettingsType.PARTY.titlePrefix +
                                          entry.key,
                                    ) ??
                                    '',
                                value: entry.value,
                                onChanged: (value) {
                                  controller.drawerSettings["reference"]![
                                      entry.key] = value;
                                  controller.update();
                                },
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 24.fHeight(_size)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
