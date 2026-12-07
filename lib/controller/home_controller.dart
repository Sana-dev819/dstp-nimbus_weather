// import 'dart:convert';
// import 'package:get/get.dart';
// import 'package:nimbus_api/constants/api_constant.dart';
// import 'package:nimbus_api/controller/api_controller.dart';

// class CitiesController extends GetxController {
//   RxList<String> regions = <String>[
//     'All',
//     'Asia',
//     'Europe',
//     'Africa',
//     'North America',
//     'South America',
//     'Oceania',
//     'Antarctica',
//   ].obs;
//   RxInt selectedRegionIndex = 0.obs;
//   RxInt citiesCount = 0.obs;
//   RxBool isRegionsLoading = true.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     getRegions();
//   }

//   getRegions() async {
//     try {
//       var response = await ApiController().get(
//         url: ApiConstant.region,
//       );
//       if (response.$1 == 200 || response.$1 == 201) {
//         var regionResponse = jsonDecode(response.$2);
//         var listOfRegion = regionResponse['data'];
//         citiesCount.value = 0;
//         for (var region in listOfRegion) {
//           citiesCount.value +=
//               int.tryParse(region['count'].toString()) ?? 0;
//         }
//         print("Cities count ${citiesCount.value}");
//       }
//     } catch (e) {
//       print("Region Error: $e");
//     } finally {
//       isRegionsLoading.value = false;

//     }
//   }
//   List<String> cities = [
//     'Auckland',
//     'Bangkok',
//     'Buenos Aires',
//     'Cairo',
//   ];

//   List<String> countries = [
//     'New Zealand · Oceania',
//     'Thailand · Asia',
//     'Argentina · South America',
//     'Egypt · Africa',
//   ];

//   List<String> temperatures = [
//     '15°',
//     '33°',
//     '19°',
//     '27°',
//   ];

// }

import 'dart:convert';
import 'package:get/get.dart';
import 'api_controller.dart';
import 'package:nimbus_api/constants/api_constant.dart';

class HomeController extends GetxController {
  RxList<dynamic> regions = [].obs;
  List<String> citiesWeather = ['All', 'Asia', 'Europe', 'Africa', 'North America', 'South America', 'Middle East'];
  RxInt selectedRegionIndex = 0.obs;
  RxInt citiesCount = 0.obs;
  RxBool isRegionLoading = false.obs;
  RxBool isCitiesCountLoading = false.obs;

  @override
  void onReady() {
    print("On Ready Called");
    getRegions();
    // TODO: implement onReady
    super.onReady();
  }

  @override
  void onInit() {
    print("On Init Called");
    // TODO: implement onInit
    super.onInit();
  }

  void changeRegion(int index) {
    if (selectedRegionIndex.value == index) return;
    selectedRegionIndex.value = index;
  }

  getRegions() async {
    isRegionLoading.value = true;
    isCitiesCountLoading.value = true;
    var response = await ApiController().get(url: ApiConstants.regionApi);
    if (response.$1 == 200 || response.$1 == 201) {
      regions.add('All');
      var regionResponse = jsonDecode(response.$2);
      var listOfRegion = regionResponse['data'];
      for (var region in listOfRegion) {
        citiesCount = citiesCount + region['count'];
        regions.add(region['name']);
      }
      // double doubleValue = 23.45453;
      // print("ROUND OFF ===> ${doubleValue.toStringAsFixed(0)}");
      isRegionLoading.value = false;
      isCitiesCountLoading.value = false;
    }
  }

  
}
