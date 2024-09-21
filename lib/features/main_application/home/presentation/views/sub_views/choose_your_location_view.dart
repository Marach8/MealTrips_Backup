
import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsChooseLocationScreen extends StatefulWidget {
  const MealTripsChooseLocationScreen({super.key});

  @override
  State<MealTripsChooseLocationScreen> createState() => _MealTripsChooseLocationScreenState();
}

class _MealTripsChooseLocationScreenState extends State<MealTripsChooseLocationScreen> {
  late PageController _pageController;
  late TextEditingController _textEditingController1, _textEditingController2;

  @override 
  void initState(){
    super.initState();
    _pageController = PageController();
    _textEditingController1 = TextEditingController();
    _textEditingController2 = TextEditingController();

    WidgetsBinding.instance.addPostFrameCallback(
      (_){

      }
    );
  }

  @override 
  void dispose(){
    _pageController.dispose();
    _textEditingController1.dispose();
    _textEditingController2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        body: Container(color: Colors.teal,),
        bottomSheet: MealTripsCustomContainer(
          height: MealTripsHelperFunctions.getScreenHeight(context) * 0.4,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: PageView(
            controller: _pageController,
            children: [
              MealTripsRequestDispatcherWidget(
                controller: _textEditingController1,
                buttonOnpressed: () => _pageController.nextPage(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeIn
                ),
                headerText: MealTripsOtherStrings.UR_LOCATION,
              ),
              MealTripsRequestDispatcherWidget(
                controller: _textEditingController1,
                headerText: MealTripsOtherStrings.DELIVERY_DEST,
                buttonOnpressed: () async{
                  showDispatcherComingDialog(
                    context: context,
                    pageController: _pageController
                  );
                  await Future.delayed(const Duration(seconds: 5)).then(
                    (_){
                      if(context.mounted){
                        MealTripsHelperFunctions.setAProvider(
                          context: context,
                          provider: globalBooleanProvider(MealTripsOtherStrings.DISPATCHER_ARRIVED),
                          value: true
                        );
                      }
                    }
                  );
                  // await showLoadingDialog(context).then(
                  //   (_){
                  //     if(context.mounted){
                  //       showDispatcherComingDialog(
                  //         context: context,
                  //         pageController: _pageController
                  //       );
                  //     }
                  //   }
                  // );
                },
              ),
            ],
          ),
        )
      ),
    );
  }
}