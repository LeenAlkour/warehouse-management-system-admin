import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:http/http.dart' as http;

import '../../core/strings/colors.dart';
import '../../core/strings/url.dart';
import '../offers/bloc/offers_event.dart';
import '../offers/bloc/offers_state.dart';
import '../offers/view/add_offers_dialog.dart';
import '../offers/bloc/offers_bloc.dart';
import '../offers/model/offer_model.dart';


class ChartMainScreen extends StatefulWidget {
  const ChartMainScreen({super.key});

  @override
  State<ChartMainScreen> createState() => _ChartMainScreenState();
}

class _ChartMainScreenState extends State<ChartMainScreen> {
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OffersBloc>().add(LoadOffersEvent(type: "showAllOffers"));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: BlocConsumer<OffersBloc, OffersState>(
          listener: (context, state) {
            _handleStateNotifications(context, state);
          },
          builder: (context, state) {
            return _buildBody(state);
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showAddOfferDialog(context),
          backgroundColor: colorApp,
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: Row(
        children: [
          const Text(
            'إدارة العروض',
            style: TextStyle(fontSize: 20),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'ابحث في العروض...',
                  hintStyle: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    size: 22,
                    color: colorApp,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  isDense: true,
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: colorApp,
                      width: 1.5,
                    ),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                  context.read<OffersBloc>().add(SearchOffersEvent(value));
                },
              ),
            ),
          ),
          const SizedBox(width: 16),
          PopupMenuButton(
            icon: Icon(Icons.filter_list, color: colorApp, size: 30),
            itemBuilder: (context) => [
              PopupMenuItem(
                child: const Text("الكل"),
                onTap: () {
                  context.read<OffersBloc>().add(LoadOffersEvent(type: "showAllOffers"));

                },
              ),
              PopupMenuItem(
                child: const Text("مفعل"),
                onTap: () {
                  context.read<OffersBloc>().add(LoadOffersEvent(type: "showActiveOffers"));

                },
              ),
              PopupMenuItem(
                child: const Text("غير مفعل"),
                onTap: () {
                  context.read<OffersBloc>().add(LoadOffersEvent(type: "showInactiveOffers"));

                },
              ),
            ],
          )
        ],
      ),
      elevation: 2,
    );
  }

  Widget _buildBody(OffersState state) {
    if (state is OffersLoading) {
      return const Center(child: CircularProgressIndicator());
    } else if (state is OffersLoaded) {
      return _buildOffersGrid(state.filteredOffers);
    } else if (state is OffersEmpty) {
      return Center(
        child: Text(
          'لا توجد عروض متاحة',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
      );
    } else if (state is OffersError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              state.message,
              style: const TextStyle(fontSize: 16, color: Colors.red),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.read<OffersBloc>().add(LoadOffersEvent(type: "showAllOffers"));
              },
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      );
    } else {
      return const Center(child: CircularProgressIndicator());
    }
  }

  Widget _buildOffersGrid(List<Offer> offers) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.6,
      ),
      itemCount: offers.length,
      itemBuilder: (context, index) {
        return _buildOfferCard(offers[index]);
      },
    );
  }

  Widget _buildOfferCard(Offer offer) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          _showOfferDetails(offer);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      offer.description ?? 'بدون وصف',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  _buildStatusBadge(offer),
                ],
              ),
              const SizedBox(height: 12),

              // Discount Info
              Row(
                children: [
                  Icon(
                    offer.discountType == 'fixed_price'
                        ? Icons.attach_money
                        : Icons.percent,
                    size: 20,
                    color: colorApp,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    offer.discountValue.toString(),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Dates
              Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    size: 14,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatDate(offer.startsAt),
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  const Text(' - ', style: TextStyle(color: Colors.grey)),
                  Text(
                    _formatDate(offer.endsAt),
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Products Count
              Row(
                children: [
                  const Icon(Icons.inventory, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    '${offer.offerItems.length} منتج',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),

              // Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: Icon(
                      offer.isValid ? Icons.toggle_off_rounded : Icons.toggle_on_outlined,
                      size: 40,
                    ),
                    onPressed: () {
                      _showEditStatusDialog(offer, context);
                    },
                    color:colorApp,
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, size: 18),
                    onPressed: () {
                      _deleteOffer(offer.offerId!, context);
                    },
                    color: Colors.red,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(Offer offer) {
    Color color;
    String text;

    if (offer.isValid) {
      color = Colors.green;
      text = 'مفعل';
    } else {
      color = Colors.grey;
      text = 'غير مفعل';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _showOfferDetails(Offer offer) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(20),
          child: Directionality(textDirection: TextDirection
            .rtl,
            child: Container(
              padding: const EdgeInsets.all(24),
              width: 600,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'تفاصيل العرض #${offer.offerId}',
                        style:  TextStyle(color: colorApp,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const Divider(),
                  const SizedBox(height: 16),
                  // تفاصيل العرض هنا
                  Text('نوع الخصم: ${offer.discountType}'),
                  Text('قيمة الخصم: ${offer.discountValue}'),
                  if (offer.description != null)
                    Text('الوصف: ${offer.description}'),
                  Text('يبدأ في: ${_formatDate(offer.startsAt)}'),
                  Text('ينتهي في: ${_formatDate(offer.endsAt)}'),
                  const SizedBox(height: 16),
                  const Text(
                    'المنتجات المشمولة:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  ...offer.offerItems
                      .map(
                        (item) => ListTile(
                      title: Text(item.item),
                      subtitle: Text(
                        'الكمية المطلوبة: ${item.requiredQuantity}',
                      ),
                    ),
                  )
                      .toList(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showEditStatusDialog(Offer offer, BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(offer.isValid ? "تعطيل العرض" : "تفعيل العرض"),
          content: Text(
            offer.isValid
                ? "هل أنت متأكد من تعطيل هذا العرض؟"
                : "هل أنت متأكد من تفعيل هذا العرض؟",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("إلغاء"),
            ),
            ElevatedButton(
              onPressed: () {
                final updatedOffer = offer.copyWith(isValid: !offer.isValid);
                context.read<OffersBloc>().add(UpdateOfferEvent( offerId:updatedOffer.offerId!, status: updatedOffer.isValid));
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: colorApp,
              ),
              child: const Text("تأكيد"),
            ),
          ],
        );
      },
    );
  }

  void _deleteOffer(int offerId, BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("تأكيد الحذف"),
          content: const Text("هل أنت متأكد من أنك تريد حذف هذا العرض؟"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("إلغاء"),
            ),
            TextButton(
              onPressed: () {
                context.read<OffersBloc>().add(DeleteOfferEvent(offerId));
                Navigator.of(context).pop();
              },
              child: const Text("حذف", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _showAddOfferDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Dialog(
            insetPadding: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 10,
            child: AddOfferDialogContent(

            ),
          ),
        );
      },
    );
  }

  void _handleStateNotifications(BuildContext context, OffersState state) {
    if (state is OfferAdded) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("تم إضافة العرض بنجاح")),
      );
    } else if (state is OfferUpdated) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("تم تحديث العرض بنجاح")),
      );
    } else if (state is OfferDeleted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("تم حذف العرض بنجاح")),
      );
    } else if (state is OffersError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.message)),
      );
    }
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('yyyy/MM/dd').format(date);
    } catch (e) {
      return dateString;
    }
  }
}
