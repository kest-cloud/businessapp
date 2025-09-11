import 'package:businessesapp/core/di_manual.dart';
import 'package:businessesapp/features/data/repository/business_repo.dart';
import 'package:businessesapp/features/data/repository/entity/business_model.dart';
import 'package:businessesapp/features/presentation/notifier/business_notifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BusinessPage extends StatefulWidget {
  const BusinessPage({super.key});

  @override
  State<BusinessPage> createState() => _BusinessPageState();
}

final callerValue = getIt<BusinessRepository>();

@override
void initState() {
  getBusinessCards();
}

Future<void> getBusinessCards() async {
  final caller = getIt<BusinessNotifier>();
  await caller.getBusinessCards();
}

class _BusinessPageState extends State<BusinessPage> {
  @override
  Widget build(BuildContext context) {
    // getBusinessCards();
    return Consumer<BusinessNotifier>(
      builder: (context, businessValue, _) {
        print(businessValue.businessList);
        return RefreshIndicator(
          onRefresh: () async {
            await getBusinessCards();
          },
          child: Scaffold(
            appBar: AppBar(
              title: InkWell(
                onTap: () {
                  getBusinessCards();
                },
                child: Text("Business Cards"),
              ),
            ),
            body: Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,

              child: Column(
                children: [
                  SizedBox(height: 30),
                  if (businessValue.withStates.isLoading) ...[
                    CircularProgressIndicator(),
                  ] else if (businessValue.withStates.isError) ...[
                    Text("Error loading list"),
                  ] else if (businessValue.withStates.isSuccess &&
                      (businessValue.businessList ?? []).isNotEmpty) ...[
                    Container(
                      height: 400,
                      width: 360,
                      child: ListView.separated(
                        padding: EdgeInsets.all(16),
                        itemCount: businessValue.businessList?.length ?? 0,
                        separatorBuilder:
                            (context, index) => SizedBox(height: 16),
                        itemBuilder: (context, i) {
                          final business = businessValue.businessList?[i];

                          print(business);
                          return ReUsaableCard(business: business);
                        },
                      ),
                    ),
                  ] else if ((businessValue.businessList ?? []).isNotEmpty) ...[
                    Text("no"),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class ReUsaableCard extends StatelessWidget {
  const ReUsaableCard({super.key, required this.business});

  final Business? business;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.teal,
        border: Border.all(color: Colors.black),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.5),
            blurRadius: 10,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              business?.businessName ?? "",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  business?.businessLocation ?? "",
                  style: TextStyle(color: Colors.black),
                ),
                Text(
                  business?.contactNumber ?? "",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 33, 28, 28),
                    fontWeight: FontWeight.w600,

                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
