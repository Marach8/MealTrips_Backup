import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsUploadMealsScreen extends HookConsumerWidget {
  const MealTripsUploadMealsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mealCategoryController = useTextEditingController();
    final mealNameController = useTextEditingController();
    final mealDescController = useTextEditingController();
    final priceController = useTextEditingController();

    final validator = Validator();
    
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrow(
          titleText: MealTripsOtherStrings.UPLOAD_MEAL,
          leadingWidth: 25,
        ),
        
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Consumer(
                    builder: (_, ref, __) {
                      final imageFile = ref.watch(globalImageFileProvider(MealTripsOtherStrings.CONGRATS_UPLOAD_FIRST_PRODUCT));
                      return MealTripsCustomContainer(
                        radius: 6,
                        clipBehavior: Clip.hardEdge,
                        width: 178, height: 169,
                        color: MealTripsColors.uploadProductBgColor,
                        child: imageFile == null ? const SizedBox()
                          : FittedBox( fit: BoxFit.fill, child: Image.file(imageFile,)
                          )
                      );
                    }
                  ),
                ),
                Gap(10.h),

                Align(
                  alignment: Alignment.center,
                  child: GestureDetector(
                    onTap: () async => await MealTripsHelperFunctions.pickImage(context),
                    child: MealTripsCustomContainer(
                      radius: 6,
                      width: 178, height: 48,
                      alignment: Alignment.center,
                      color: MealTripsColors.uploadProductBgColor,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const MealTripsImageLoaderWidget(
                            imagePath: MealTripsImageStrings.UPLOAD_ICON,
                          ),
                          Gap(10.w),
                          Text(
                            MealTripsOtherStrings.UPLOAD_IMAGE,
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontSize: MealTripsFontSizes.size14
                            ),
                          )
                        ],
                      )
                    ),
                  ),
                ),

                Gap(30.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.MEAL_CAT),
                MealTripsTextFieldWidget(
                  controller: mealCategoryController,
                  hintText: MealTripsOtherStrings.SAMPLE_MEAL_CAT,
                  validator: (text) => validator.validateField(textString: text,),
                ),

                Gap(40.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.MEAL_NAME),
                MealTripsTextFieldWidget(
                  controller: mealNameController,
                  hintText: MealTripsOtherStrings.SAMPLE_MEAL_NAME,
                  validator: (text) => validator.validateField(textString: text,),
                ),

                Gap(40.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.DESCRIPTION),
                MealTripsTextFieldWidget(
                  maxLines: 5,
                 // maxLength: 500,
                  controller: mealDescController,
                  hintText: MealTripsOtherStrings.SAMPLE_MEAL_DESC,
                  validator: (text) => validator.validateField(textString: text,),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    MealTripsOtherStrings.MAX_500_CHAR,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: MealTripsFontWeights.regular
                    )
                  ),
                ),

                Gap(20.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PRICE),
                MealTripsTextFieldWidget(
                  contentPadding: EdgeInsets.zero,
                  prefixIcon: MealTripsCustomContainer(
                    padding: const EdgeInsets.fromLTRB(20, 13, 20, 13),
                    margin: const EdgeInsets.only(right: 10),
                    color: MealTripsColors.uploadProductBgColor,
                    child: const MealTripsImageLoaderWidget(
                      imagePath: MealTripsImageStrings.NAIRA_ICON,
                    ),
                  ),
                  controller: priceController,
                  hintText: MealTripsOtherStrings.SAMPLE_PRICE,
                  validator: (text) => validator.validateField(textString: text,),
                ),
                const Gap(5),
                const MealTripsRowOfCheckBoxAndText(
                  text: MealTripsOtherStrings.PRICE_PER_SERVING,
                ),
                Gap(25.h),

                Text(
                  MealTripsOtherStrings.UPLOAD_MEAL_AS_TOPPING,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: MealTripsColors.black
                  ),
                ),
                Gap(10.h),
                const MealTripsRowOfCheckBoxAndText(
                  text: MealTripsOtherStrings.UPLOAD_AS_TOPPING,
                ),
                

                GestureDetector(
                  onTap: (){},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        Icons.add_circle_outline_rounded, size: 20,
                        color: MealTripsColors.darkGreenBgColor,
                      ),
                      Text(
                        MealTripsOtherStrings.ADD_TOPPING,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: MealTripsColors.darkGreenBgColor
                        ),
                      )
                    ],
                  ),
                ),
                const Gap(100),
              ],
            ),
          ),
        ),

        bottomSheet: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: MealTripsElevatedButtonWidget(
            onPressed: (){},
            buttonTitle: MealTripsOtherStrings.POST_PRODUCT,
          ),
        ),
      ),
    );
  }
}
