import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsPersonalDetailsTabVIew extends HookWidget {
  final GlobalKey<FormState> globalKey;
  const MealTripsPersonalDetailsTabVIew({super.key, required this.globalKey});

  @override
  Widget build(context) {
    final ref = MealTripsHelperFunctions.getRef(context);
    final vendorProfile =
        ref.read(homeDetailsProvider.notifier).getVendorProfile;
    final data = vendorProfile?.data;

    final firstNameCntrl = useTextEditingController(text: data?.firstname);
    final lastNameCntrl = useTextEditingController(text: data?.lastname);
    final userNameCntrl = useTextEditingController(text: data?.username);
    final phoneCntrl = useTextEditingController(text: (data?.phone as String?));
    final acctNoCntrl =
        useTextEditingController(text: data?.bank?.accountNumber);
    final acctNameCntrl =
        useTextEditingController(text: data?.bank?.accountName);

    const personalDetails = MealTripsOtherStrings.PERSONAL_DETAILS;
    final validator = Validator();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Form(
        key: globalKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Consumer(builder: (_, ref, __) {
                  final imageFile = ref.watch(globalImageFileProvider(
                      MealTripsOtherStrings.UPLOAD_IMAGE));
                  return MealTripsCustomContainer(
                      radius: 50.r,
                      clipBehavior: Clip.hardEdge,
                      width: 60.h,
                      height: 60.h,
                      color: MealTripsColors.uploadProductBgColor,
                      child: imageFile == null
                          ? MealTripsImageLoaderWidget(
                              imagePath: data?.photo ?? '',
                              boxFit: BoxFit.cover,
                            )
                          : FittedBox(
                              fit: BoxFit.cover, child: Image.file(imageFile)));
                }),
                Gap(10.w),
                MealTripsCustomContainer(
                  onTap: () async {
                    ref.invalidate(globalImageFileProvider(
                        MealTripsOtherStrings.UPLOAD_IMAGE));
                    await MealTripsHelperFunctions.pickImage(context);
                  },
                  padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
                  color: MealTripsColors.vendorSideBgColor.withOpacity(0.1),
                  radius: 5,
                  child: Row(
                    children: [
                      const Icon(
                        Icons.add_photo_alternate_outlined,
                        size: 15,
                      ),
                      Gap(5.h),
                      Text(
                        MealTripsOtherStrings.UPDATE,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: MealTripsColors.vendorSideBgColor,
                            fontWeight: MealTripsFontWeights.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Gap(20.h),
            const MealTripsTextFieldHeaderText(
                text: MealTripsOtherStrings.FIRST_NAME),
            MealTripsTextFieldWidget(
                validator: (value) =>
                    validator.validateField(textString: value),
                controller: firstNameCntrl,
                onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                    provider: globalStringProvider(
                        personalDetails + MealTripsOtherStrings.FIRST_NAME),
                    context: context,
                    value: value),
                hintText: MealTripsOtherStrings.SAMPLE_FIRST_NAME),
            Gap(20.h),
            const MealTripsTextFieldHeaderText(
                text: MealTripsOtherStrings.LAST_NAME),
            MealTripsTextFieldWidget(
              controller: lastNameCntrl,
              validator: (value) => validator.validateField(textString: value),
              hintText: MealTripsOtherStrings.SAMPLE_LAST_NAME,
              onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                  provider: globalStringProvider(
                      personalDetails + MealTripsOtherStrings.LAST_NAME),
                  context: context,
                  value: value),
            ),
            Gap(20.h),
            const MealTripsTextFieldHeaderText(
                text: MealTripsOtherStrings.USERNAME),
            MealTripsTextFieldWidget(
              controller: userNameCntrl,
              validator: (value) => validator.validateField(textString: value),
              hintText: MealTripsOtherStrings.SAMPLE_USERNAME,
              onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                  provider: globalStringProvider(
                      personalDetails + MealTripsOtherStrings.USERNAME),
                  context: context,
                  value: value),
            ),
            Gap(20.h),
            const MealTripsTextFieldHeaderText(
                text: MealTripsOtherStrings.PHONE),
            MealTripsTextFieldWidget(
              contentPadding: EdgeInsets.zero,
              controller: phoneCntrl,
              validator: (value) => validator.validateField(
                textString: value,
              ),
              maxLength: 11,
              keyBoardType: TextInputType.number,
              onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                  provider: globalStringProvider(
                      personalDetails + MealTripsOtherStrings.PHONE),
                  context: context,
                  value: value),
              prefixIcon: IntrinsicWidth(
                child: AnimatedContainer(
                  height: 43,
                  duration: const Duration(milliseconds: 500),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  margin: const EdgeInsets.only(right: 20),
                  decoration: BoxDecoration(
                      color: MealTripsColors.darkGreenBgColor.withOpacity(0.1),
                      borderRadius: BorderRadius.only(
                        bottomLeft: const Radius.circular(3.94).r,
                        topLeft: const Radius.circular(3.94).r,
                      )),
                  child: Text(
                    '+234',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: MealTripsColors.brandBlack),
                  ),
                ),
              ),
              hintText: MealTripsOtherStrings.SAMPLE_PHONE_NO,
            ),
            Gap(20.h),
            const MealTripsTextFieldHeaderText(
                text: MealTripsOtherStrings.ACCT_NO),
            MealTripsTextFieldWidget(
              controller: acctNoCntrl,
              validator: (value) => validator.validateBankAcctNo(value),
              hintText: MealTripsOtherStrings.SAMPLE_PHONE_NO,
              keyBoardType: TextInputType.number,
              onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                  provider: globalStringProvider(
                      personalDetails + MealTripsOtherStrings.ACCT_NO),
                  context: context,
                  value: value),
            ),
            Gap(20.h),
            const MealTripsTextFieldHeaderText(
                text: MealTripsOtherStrings.BANK_NAME),
            Consumer(builder: (_, ref, __) {
              final banksData =
                  ref.read(businesDetailsProvider.notifier).getBanksData ?? [];
              return MealTripsBanksAndLocationDropDown(
                populatingData: banksData,
                providerIdentity: MealTripsOtherStrings.SELECT_BANK,
                child: const MealtripsBanksAndLocationSelectionFieldWidget(),
              );
            }),
            Gap(20.h),
            const MealTripsTextFieldHeaderText(
                text: MealTripsOtherStrings.ACCT_NAME),
            MealTripsTextFieldWidget(
              controller: acctNameCntrl,
              validator: (value) => validator.validateField(textString: value),
              hintText: MealTripsOtherStrings.SAMPLE_FULL_NAME,
              onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                  provider: globalStringProvider(
                      personalDetails + MealTripsOtherStrings.ACCT_NAME),
                  context: context,
                  value: value),
            ),
            Gap(100.h),
          ],
        ),
      ),
    );
  }
}
