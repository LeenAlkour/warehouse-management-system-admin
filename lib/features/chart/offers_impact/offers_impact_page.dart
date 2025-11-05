import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'offers_impact_bloc/offers_impact_bloc.dart';
import 'offers_impact_bloc/offers_impact_event.dart';
import 'offers_impact_bloc/offers_impact_state.dart';
import 'offers_impact_chart.dart';

class OffersImpactPage extends StatelessWidget {
  const OffersImpactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تأثير العروض على المبيعات'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<OffersImpactBloc>().add(RefreshOffersImpactEvent());
            },
          ),
        ],
      ),

    );
  }
}