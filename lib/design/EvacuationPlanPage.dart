import 'package:admin/design/status/complete_status_bloc.dart';
import 'package:admin/design/status/complete_status_event.dart';
import 'package:admin/design/status/complete_status_state.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:web/web.dart' as web;
import 'dart:ui_web' as ui;


class EvacuationPage extends StatefulWidget {
  const EvacuationPage({super.key});

  @override
  State<EvacuationPage> createState() => _EvacuationPageState();
}

class _EvacuationPageState extends State<EvacuationPage> {
  final String _viewType = 'iframe-html-view';
  bool _initialCheckDone = false;

  @override
  void initState() {

    super.initState();

  }

  void _checkStatusAndNavigate(BuildContext context) {
    if (!_initialCheckDone) {
      _initialCheckDone = true;
      // Trigger status check
      context.read<StatusBloc>().add(FetchStatusEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<StatusBloc, StatusState>(
      listener: (context, state) {
        if (state is StatusLoaded) {
          if (kIsWeb) {
            ui.platformViewRegistry.registerViewFactory(
              _viewType,
                  (int viewId) {
                final iframe = web.HTMLIFrameElement()
                  ..src = state.status.complete ? 'show.html' : 'add_coordinators.html'
                  ..style.border = 'none'
                  ..width = '100%'
                  ..height = '100%'
                  ..allowFullscreen = true;
                return iframe;
              },
            );
            // Force rebuild
            setState(() {});
          }
        } else if (state is StatusError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: ${state.message}')),
          );
        }
      },
      child: _buildContent(context),
    );
  }

  Widget _buildContent(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkStatusAndNavigate(context);
    });

    if (kIsWeb) {
      return BlocBuilder<StatusBloc, StatusState>(
        builder: (context, state) {
          if (state is StatusLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return SizedBox.expand(
            child: HtmlElementView(viewType: _viewType),
          );
        },
      );
    } else {
      return const Scaffold(
        body: Center(child: Text("هذه الصفحة تعمل فقط على الويب")),
      );
    }
  }
}