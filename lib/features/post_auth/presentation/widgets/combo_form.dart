import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/widgets/naira_text.dart';
import 'package:mealtrips_vendor_v2/features/post_auth/view_models/combo_form_viewmodel.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';

class ComboForm extends ConsumerWidget {
  const ComboForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(comboProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Combo items',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const Gap(10),
        for (final combo in viewModel.items)
          ListTile(
            title: Text(combo.name),
            contentPadding: EdgeInsets.zero,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                NairaText(
                  combo.price.toString(),
                  style: Theme.of(context).textTheme.bodyMedium!,
                ),
                const Gap(20),
                IconButton(
                    onPressed: () {
                      viewModel.removeItem(combo);
                    },
                    icon: const Icon(Icons.close))
              ],
            ),
          ),
        MealTripsOutlinedButtonWidget(
          onPressed: () {
            viewModel.clearItem();
            showDialog(
              context: context,
              builder: (context) {
                return StatefulBuilder(builder: (context, setState) {
                  return Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Card(
                          elevation: 2,
                          color: MealTripsColors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Add item',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            color: MealTripsColors.black,
                                          ),
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        context.pop();
                                      },
                                      icon: const Icon(Icons.close),
                                    ),
                                  ],
                                ),
                                const Gap(10),
                                MealTripsTextFieldWidget(
                                  hintText: 'Enter item name',
                                  onChanged: (value) {
                                    viewModel.populateName(value ?? '');
                                    setState(() {});
                                  },
                                ),
                                if (!viewModel.isRequired) ...[
                                  const Gap(10),
                                  MealTripsTextFieldWidget(
                                    hintText: 'Enter item price',
                                    keyBoardType: TextInputType.number,
                                    prefixIcon: MealTripsCustomContainer(
                                      padding: const EdgeInsets.fromLTRB(
                                          15, 8, 15, 8),
                                      margin: const EdgeInsets.only(right: 10),
                                      color:
                                          MealTripsColors.uploadProductBgColor,
                                      child: const MealTripsImageLoaderWidget(
                                        imagePath:
                                            MealTripsImageStrings.NAIRA_ICON,
                                      ),
                                    ),
                                    onChanged: (value) {
                                      viewModel.populatePrice(value ?? '');
                                      setState(() {});
                                    },
                                  ),
                                ],
                                const Gap(10),
                                CheckboxListTile(
                                  value: viewModel.isRequired,
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  contentPadding: EdgeInsets.zero,
                                  dense: true,
                                  onChanged: (value) {
                                    viewModel.setIsRequired(value ?? false);
                                    setState(() {});
                                  },
                                  title: Text(
                                    'Required',
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                ),
                                const Gap(10),
                                if (viewModel.errorMsg != null) ...[
                                  Text(
                                    viewModel.errorMsg!,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: Colors.red,
                                        ),
                                  ),
                                  const Gap(10),
                                ],
                                MealTripsOutlinedButtonWidget(
                                  onPressed: () {
                                    if (viewModel.addItem()) {
                                      context.pop();
                                    }
                                    setState(() {});
                                  },
                                  buttonTitle: 'Add',
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                });
              },
            );
          },
          buttonTitle: 'Add an item to this combo',
        ),
      ],
    );
  }
}
