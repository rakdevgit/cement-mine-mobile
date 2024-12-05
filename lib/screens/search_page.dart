import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:resize/resize.dart';
import '../Provider/get_trip_date_provider.dart';
import '../SharedPreference/shared_preference.dart';
import '../const/constant.dart';
import '../models/get_trip_by_date_model.dart';
import '../widgets/page.dart';

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  TextEditingController searchController = TextEditingController();
  String? tokenData;
  List<GetTripByDateModelData>? getAllTripDataByDate;
  List<GetTripByDateModelData>? filteredTripData;
  GetTripByDateModelData? listOfTripData;

  @override
  void initState() {
    super.initState();
    _loadLoginToken();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          ref.read(getAllTripByDateProvider);
        });
      }
    });
    searchController.addListener(_filterTrips);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> _loadLoginToken() async {
    final value = await AppSharedPrefrence.appSharedPrefrence.getToken();
    setState(() {
      tokenData = value;
      print("tokenData()()()() $tokenData");
    });
  }

  void _filterTrips() {
    final query = searchController.text.toLowerCase();
    if (query.isNotEmpty) {
      filteredTripData = getAllTripDataByDate
          ?.where((trip) =>
              trip.dumper?.dumperNumber?.toLowerCase().contains(query) ?? false)
          .toList();
    } else {
      filteredTripData = getAllTripDataByDate;
    }
    setState(() {});
  }

  String _extractTime(String dateTimeString) {
    if (dateTimeString.isEmpty) {
      return '';
    }
    try {
      List<String> parts = dateTimeString.split(' ');
      if (parts.length >= 2) {
        return '${parts[parts.length - 2]} ${parts[parts.length - 1]}';
      }
      return '';
    } catch (e) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final getTripByDateData = ref.watch(getAllTripByDateProvider);

    getTripByDateData.when(
      data: (completeDumpersData) async {
        getAllTripDataByDate = completeDumpersData?.data;
        filteredTripData = getAllTripDataByDate;
        setState(() {});
        print('getAllTripDataByDate ${getAllTripDataByDate}');
        _filterTrips();
      },
      loading: () => null,
      error: (error, stack) {
        print(error);
      },
    );

    return SafeArea(
      child: Screen(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          title: Container(
            margin: EdgeInsets.only(top: 10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Icon(Icons.arrow_back),
                ),
                Container(
                  height: 40.h, // Specified height
                  width: 290.w, // Specified width
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      filled: true,
                      isDense: true,
                      prefixIcon: const Icon(Icons.search,
                          color: Color(0xFF666666), size: 25),
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      hintText: 'Search truck id',
                      hintStyle: const TextStyle(
                        color: Color(0xFF666666),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        height: 0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        children: [
          const SizedBox(
            height: 20,
          ),
          Container(
            height: MediaQuery.of(context).size.height,
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: filteredTripData?.length ?? 0,
                    itemBuilder: (context, index) {
                      listOfTripData = filteredTripData![index];
                      print('---------------------------- $listOfTripData');

                      return Container(
                        child: Container(
                          height: 165.h,
                          padding: const EdgeInsets.all(10),
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(
                                  width: 1, color: Color(0xFFEBEBEB)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Column(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          listOfTripData?.material == 'Mineral'
                                              ? SvgPicture.asset(
                                                  'assets/icons/stone.svg',
                                                  width: 20.w,
                                                  height: 20.h)
                                              : SvgPicture.asset(
                                                  'assets/icons/waste.svg',
                                                  width: 17.w,
                                                  height: 17.h),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Text(
                                            listOfTripData
                                                    ?.dumper?.dumperNumber ??
                                                '',
                                            style: const TextStyle(
                                              color: Color(0xFF1E1E1E),
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              height: 0,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Container(
                                        width: 77,
                                        height: 25,
                                        alignment: Alignment.center,
                                        decoration: ShapeDecoration(
                                          color: listOfTripData?.tripStatus ==
                                                  'InProgress'
                                              ? Color(0xFFF49025)
                                              : Colors.green,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(30),
                                          ),
                                        ),
                                        child: Text(
                                          listOfTripData?.tripStatus ?? '',
                                          style: const TextStyle(
                                            color: Color(0xFF1E1E1E),
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            height: 0,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  const Divider(
                                    color: Color(0xFFEBEBEB),
                                    height: 0.5,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: 200,
                                        height: 32,
                                        child: ListTile(
                                          leading: SvgPicture.asset(
                                            'assets/icons/arrow.svg',
                                            width: 14.w,
                                            height: 14.h,
                                          ),
                                          horizontalTitleGap: 2,
                                          contentPadding: EdgeInsets.zero,
                                          title: Text(
                                            listOfTripData?.pit?.pitName ?? '',
                                            style: const TextStyle(
                                              color: Color(0xFF757575),
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                              height: 0,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 130,
                                        height: 32,
                                        child: ListTile(
                                            leading: Icon(
                                                Icons.location_on_outlined,
                                                color: darkGrey,
                                                size: 17),
                                            horizontalTitleGap: 2,
                                            contentPadding: EdgeInsets.zero,
                                            title: Text(
                                              listOfTripData?.destination
                                                      ?.destinationName ??
                                                  '',
                                              style: const TextStyle(
                                                color: Color(0xFF757575),
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                                height: 0,
                                              ),
                                            )),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    width: 200,
                                    height: 32,
                                    child: ListTile(
                                      leading: Icon(
                                          Icons.person_outline_rounded,
                                          color: darkGrey,
                                          size: 16),
                                      horizontalTitleGap: 2,
                                      contentPadding: EdgeInsets.zero,
                                      title: Text(
                                        listOfTripData!
                                            .dumperOperator!.operatorName
                                            .toString(),
                                        style: const TextStyle(
                                          color: Color(0xFF757575),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          height: 0,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 300,
                                    height: 35,
                                    child: ListTile(
                                      leading: Icon(Icons.access_time_outlined,
                                          color: darkGrey, size: 16),
                                      horizontalTitleGap: 2,
                                      contentPadding: EdgeInsets.zero,
                                      title: Text(
                                        '${_extractTime(listOfTripData?.loadingStartTime ?? '')} - ${_extractTime(listOfTripData?.loadingEndTime ?? '')}',
                                        style: const TextStyle(
                                          color: Color(0xFF757575),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          height: 0,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 15.h),
        ],
      ),
    );
  }
}
