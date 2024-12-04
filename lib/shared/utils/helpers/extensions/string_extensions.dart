import 'package:mealtrips_vendor_v2/global_export.dart';

extension StringExtensions on String{

  String get addStartingSlash => MealTripsOtherStrings.FW_SLASH_STRING + this;

  String get capitalize => isEmpty ? this : this[0].toUpperCase() + substring(1).toLowerCase();

  String formatDateTime({bool showDetailed = false}) {
    final inputDate = DateTime.tryParse(this);
    final now = DateTime.now();

    if(inputDate == null){
      return '';
    }

    final difference = now.difference(inputDate).abs();

    if(showDetailed) {
      if (difference.inSeconds < 60) {
        return "${difference.inSeconds} ${difference.inSeconds == 1 ? 'second' : 'seconds'} ago";
      } 
      else if (difference.inMinutes < 60) {
        return "${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'} ago";
      } 
      else if (difference.inHours < 24) {
        return "${difference.inHours} ${difference.inHours == 1 ? 'hour' : 'hours'} ago";
      }
    } 

    else {
      final differenceInDays = difference.inDays;

      if (differenceInDays == 0) {
        return MealTripsOtherStrings.TODAY;
      } else if (differenceInDays == 1) {
        return MealTripsOtherStrings.YESTERDAY;
      } else if (differenceInDays <= 10) {
        return "$differenceInDays days ago";
      } else {
        return DateFormat('dd MMMM, yyyy').format(inputDate);
      }
    }

    return DateFormat('dd MMMM, yyyy').format(inputDate);
  }


  String formatTxnStatus() {
    if(isEmpty){
      return '';
    }
    final words = split('_');

    return words.map(
      (word) => word[0].toUpperCase() + word.substring(1).toLowerCase()
    ).join(' ');
  }



  String formatPrice(){
    final number = int.tryParse(this) ?? 0000;
    final formatter = NumberFormat('#,###');
    return formatter.format(number);
  }
}