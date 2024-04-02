part of '../views/loan_list_view.dart';

class __TBCTab extends StatelessWidget {
  const __TBCTab({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return Column(
          children: [
            // Search Field
            AcnooSearchInputField(
              showFilterSuffix: false,
            ).marginSymmetric(
              horizontal: 20.fWidth(_size),
              vertical: 16.fHeight(_size),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: 20,
                shrinkWrap: true,
                addAutomaticKeepAlives: false,
                itemBuilder: (context, index) {
                  return __LoanTile();
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class __LoanTile extends StatelessWidget {
  const __LoanTile({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Shaidul Islam',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        '#21546',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      )
                    ],
                  ),
                  SizedBox(height: 4.fWidth(_size)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Installment : ${AcnooUtils.businessCurrency}50,000/10',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AcnooAppColors.kParagraphColor,
                            ),
                      ),
                      Text(
                        'Weekly',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AcnooAppColors.kParagraphColor,
                            ),
                      )
                    ],
                  ),
                ],
              ).marginOnly(
                left: 20.fWidth(_size),
                right: 20.fWidth(_size),
                top: 16.fWidth(_size),
              ),
            )
          ],
        );
      },
    );
  }
}
