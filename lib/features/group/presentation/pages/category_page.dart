import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:animated_tree_view/animated_tree_view.dart';

import '../../../../core/strings/colors.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../item/presentation/pages/add_product_screen.dart';
import '../bloc/category_state.dart';
import '../bloc/category_bloc.dart';
import '../bloc/category_event.dart';


class CategoryPage extends StatefulWidget {
  const CategoryPage({Key? key}) : super(key: key);

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  @override
  void initState() {
    context.read<CategoryTreeBloc>().add(LoadCategoryTree());

    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Directionality(textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text('عرض المجموعات'),
          actions: [
            IconButton(
              icon: Icon(Icons.refresh),
              onPressed: () {
                context.read<CategoryTreeBloc>().add(LoadCategoryTree());
              },
            ),
          ],
        ),
        body: BlocBuilder<CategoryTreeBloc, CategoryState>(
          builder: (context, state) {
            if (state is CategoryTreeLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (state is CategoryTreeError) {
              return Center(child: Text(state.message));
            } else if (state is CategoryTreeLoaded) {
              return TreeView.simpleTyped(
                tree: state.treeRoot,
                showRootNode: false,
                expansionBehavior: ExpansionBehavior.scrollToLastChild,
                expansionIndicatorBuilder: (context, node) {
                  return PlusMinusIndicator(
                    tree: node,
                    alignment: Alignment.centerLeft,
                    color: Colors.grey[700],
                  );
                },
                indentation: const Indentation(
                  style: IndentStyle.roundJoint,
                  width: 130,
                ),
                builder: (context, node) {
                  final data = node.data;
                  if (data != null && data['type'] == 'category') {
                   return Padding(
                     padding: const EdgeInsets.all(8.0),
                     child: ListTile(leading: Container(
                        width: 130,
                        decoration: BoxDecoration(
                          border: BoxBorder.all(
                              color:colorApp
                          ),

                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "${data['data'].name}",
                            style: TextStyle(
                              fontSize: generaleFontSize,
                              color:colorApp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ), ),
                   );
                  }
                  else if (data != null && data['type'] == 'product') {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListTile(leading: Container(
                        width: 130,
                        decoration: BoxDecoration(
                          border: BoxBorder.all(
                            color:colorApp
                          ),

                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "${data['data'].name}",
                            style: TextStyle(
                              fontSize: generaleFontSize,
                              color:colorApp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ), ),
                    );
                  }  else if (data != null && data['type'] == 'addCatNode'){
                    return GestureDetector( onTap: () async {

                        final TextEditingController controller =
                        TextEditingController();
                        await showDialog<String>(
                          context: context,
                          builder: (context) {
                            return Directionality(
                              textDirection: TextDirection.rtl,
                              child: AlertDialog(backgroundColor: Color(0xFFE8E7E7),clipBehavior: Clip.hardEdge,
                                title: Text("إضافة مجموعة ",style: TextStyle(color: colorApp),),
                                content: CustomTextField(controller:controller, color: colorApp,),
                                actions: [
                                  TextButton(
                                    onPressed:
                                        () => Navigator.pop(
                                      context,
                                    ), // إغلاق بدون نتيجة
                                    child: Text("إلغاء",style: TextStyle(color: colorApp),),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      final name = controller.text.trim();
                                      context.read<CategoryTreeBloc>().add(
                                        AddCategoryTree(
                                          group: name,
                                          parentId: data['id'] ,
                                        ),
                                      );
                                      print("${data['id']}data['id']");
                                      Navigator.pop(context);

                                    },
                                    child: Text("تأكيد",style: TextStyle(color: colorApp)),
                                  ),
                                ],
                              ),
                            );
                          },
                        );

                    },

                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListTile(leading: Container(
                          width: 130,
                          decoration: BoxDecoration(
                            border: BoxBorder.all(
                                color:colorApp
                            ),

                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "اضافة مجموعة",
                              style: TextStyle(
                                fontSize: generaleFontSize,
                                color:colorApp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ), ),
                      ),
                    );
                  }else if (data != null && data['type'] == 'addProductNode'){
                    return GestureDetector(onTap: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddProductScreen(

                          ),
                        ),
                      );
                    },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListTile(leading: Container(
                          width: 130,
                          decoration: BoxDecoration(
                            border: BoxBorder.all(
                                color:colorApp
                            ),

                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              "اضافة منتج",
                              style: TextStyle(
                                fontSize: generaleFontSize,
                                color:colorApp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ), ),
                      ),
                    );
                  }
                  else return ListTile(title: Text('عنصر غير معروف'));
                },
              );
            } else {
              return Center(child: Text('اضغط على تحديث لتحميل البيانات'));
            }
          },
        ),
      ),
    );
  }
}