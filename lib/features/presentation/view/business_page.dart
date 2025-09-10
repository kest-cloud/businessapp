import 'package:businessesapp/core/di_manual.dart';
import 'package:businessesapp/features/presentation/notifier/business_notifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BusinessPage extends StatefulWidget {
  const BusinessPage({super.key});

  @override
  State<BusinessPage> createState() => _BusinessPageState();
}

@override
void initState() {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    getBusinessCards();
  });
}

Future<void> getBusinessCards() async {
  final caller = getIt<BusinessNotifier>();
  await caller.getBusinessCards();
}

class _BusinessPageState extends State<BusinessPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<BusinessNotifier>(
      builder: (context, businessValue, _) {
        return Scaffold(
          body: Container(
            height: 500,
            width: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.teal,
              border: Border.all(color: Colors.black),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 10,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                if (businessValue.withStates.isLoading) ...[
                  CircularProgressIndicator(),
                ] else if (businessValue.withStates.isError) ...[
                  Text("Error loading list"),
                ] else if (businessValue.withStates.isSuccess) ...[
                  ListView.builder(
                    itemCount: businessValue.businessList?.length ?? 0,

                    itemBuilder: (context, i) {
                      final business = businessValue.businessList?[i];
                      return Column(
                        children: [
                          Text(business?.businessName ?? ""),
                          Text(business?.businessLocation ?? ""),
                          Text(business?.contactNumber ?? ""),
                        ],
                      );
                    },
                  ),
                ] else
                  ...[],
              ],
            ),
          ),
        );
      },
    );
  }
}
