import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsSelectCategoriesWidget extends ConsumerWidget {
  const MealTripsSelectCategoriesWidget({super.key});

  @override
  Widget build(context, ref) {
    final showCategories = ref.watch(
      globalBooleanProvider(MealTripsOtherStrings.SELECT_CATEGORIES_4_VOUCHER));

    final data = ref.read(businesDetailsProvider.notifier).getActiveCategories ?? [];
    final categoriesData = List<CategoryData>.from(data);
    if(categoriesData.length != 11){
      categoriesData..insert(
        0,
        CategoryData(
          id: 0, uuid: '', isActive: true,
          categoryName: MealTripsOtherStrings.ALL,
          categoryDescription: '',
        )
      )..insert(
        categoriesData.length,
        CategoryData(
          id: 20, uuid: '', isActive: true,
          categoryName: MealTripsOtherStrings.DONE,
          categoryDescription: '',
        )
      );
    }

    return MealTripsAnimatedCrossFadeWidget(
      condition: showCategories ?? false,
      secondChild: const SizedBox.shrink(),
      firstChild: MealTripsCustomContainer(
        radius: 6.r,
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        color: MealTripsColors.darkGreenBgColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: categoriesData.map(
            (data) {
              
              ref.listen(
                globalBooleanProvider(data.categoryName ?? ''),
                (_, next){
                  final listOfSelectCat = ref.read(
                    globalObjectProvider(MealTripsOtherStrings.DISPLAY_CATS)) as List?;
    
                  if(next != null && next){   
                    if(data.categoryName == MealTripsOtherStrings.ALL){
                      final data = ref.read(businesDetailsProvider.notifier).getActiveCategories ?? [];
                      MealTripsHelperFunctions.setAProvider(
                        provider: globalObjectProvider(MealTripsOtherStrings.DISPLAY_CATS),
                        value: List.generate(data.length, (index) => data.elementAt(index).categoryName),
                        widgetRef: ref
                      );
                    }
                    else{
                      MealTripsHelperFunctions.setAProvider(
                        provider: globalObjectProvider(MealTripsOtherStrings.DISPLAY_CATS), 
                        value: List<String>.from(listOfSelectCat ?? [])..add(data.categoryName ?? ''),
                        widgetRef: ref
                      );
                    }
                  }
    
                  else if(next != null && !next){
                    if(data.categoryName == MealTripsOtherStrings.ALL){
                      ref.invalidate(globalObjectProvider(MealTripsOtherStrings.DISPLAY_CATS));
                    }
                    else{
                      MealTripsHelperFunctions.setAProvider(
                        provider: globalObjectProvider(MealTripsOtherStrings.DISPLAY_CATS), 
                        value: List<String>.from(listOfSelectCat ?? [])..remove(data.categoryName),
                        widgetRef: ref
                      );
                    }
                  }
                }
              );

              if(data.categoryName == MealTripsOtherStrings.DONE){
                return MealTripsCustomContainer(
                  onTap: () => ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.SELECT_CATEGORIES_4_VOUCHER)),
                  radius: 5,
                  margin: const EdgeInsets.fromLTRB(0, 5, 10, 10),
                  padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
                  border: Border.all(color: MealTripsColors.white),
                  child: Text(
                    data.categoryName ?? '',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: MealTripsColors.white
                    ),
                  ),
                );
              }
    
              return MealTripsRowOfCategoryAndCheckBox(categoryName: data.categoryName ?? '');
            }
          ).toList(),
        ),
      ),
    );
  }
}