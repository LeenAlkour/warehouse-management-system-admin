import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/strings/colors.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../bloc/supplier/supplier_bloc.dart';
import '../bloc/supplier/supplier_event.dart';
import '../bloc/supplier/supplier_state.dart';
import 'add_supplier_page.dart';
import 'supplier_items_page.dart';

class ProviderListPage extends StatefulWidget {
  const ProviderListPage({Key? key}) : super(key: key);

  @override
  State<ProviderListPage> createState() => _ProviderListPageState();
}

class _ProviderListPageState extends State<ProviderListPage> {
  @override
  void initState() {
    super.initState();
    context.read<SupplierBloc>().add(LoadSuppliersEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: IconButton(
                onPressed: () {
                  showAddProviderDialog(context);
                },
                icon: Icon(Icons.add, color: colorApp, size: 30),
              ),
            )
          ],
          title: const Text('المورّدين'),
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocBuilder<SupplierBloc, SupplierState>(
            builder: (context, state) {
              if (state is Loading) {
                return Center(
                  child: CircularProgressIndicator(color: colorApp),
                );
              } else if (state is Loaded) {
                return GridView.builder(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 280,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1.1, // زيادة النسبة لاستيعاب المحتوى
                  ),
                  itemCount: state.supplier.length,
                  itemBuilder: (context, index) {
                    final supplier = state.supplier[index];
                    return _SupplierCard(
                      id: supplier.id!,
                      name: supplier.name!,
                      phone: supplier.phone!,
                      email: supplier.email!,
                      address: supplier.address!,
                      type: supplier.type!,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SupplierItemsPage(
                              supplierId: supplier.id!,
                              supplierName: supplier.name!,
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              } else if (state is Error) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        state.message,
                        style: const TextStyle(fontSize: 18, color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      CustomElevatedButton(
                        text: 'إعادة المحاولة',
                        icon: Icons.refresh,
                        backgroundColor: colorApp,
                        textColor: Colors.white,
                        onPressed: () => context.read<SupplierBloc>().add(
                          LoadSuppliersEvent(),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return const Center(child: Text('لا يوجد بيانات'));
            },
          ),
        ),
      ),
    );
  }
}

class _SupplierCard extends StatelessWidget {
  final int id;
  final String name;
  final String phone;
  final String email;
  final String address;
  final String type;
  final VoidCallback onTap;

  const _SupplierCard({
    Key? key,
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
    required this.type,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      color: Colors.white,
      elevation: 4,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // توزيع المساحة
            children: [
              // الاسم - الجزء العلوي
              Text(
                name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: colorApp,
                ),
                maxLines: 2, // سطرين كحد أقصى للاسم
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 12),

              // المعلومات - الجزء الأوسط
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // الهاتف
                    _InfoRow(
                      icon: Icons.phone,
                      text: phone,
                    ),
                    const SizedBox(height: 6),

                    // البريد الإلكتروني
                    _InfoRow(
                      icon: Icons.email,
                      text: email,
                    ),
                    const SizedBox(height: 6),

                    // العنوان
                    _InfoRow(
                      icon: Icons.location_on,
                      text: address,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // النوع - الجزء السفلي
              Align(
                alignment: Alignment.bottomLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colorApp.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    type == "company" ? "شركة" : "فردي",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: colorApp,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// مكون مساعد لعرض صف المعلومات
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({
    Key? key,
    required this.icon,
    required this.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: colorApp),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 13,
            ),
            maxLines: 2, // سطرين كحد أقصى لكل معلومة
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}