// ignore_for_file: file_names

import 'package:app_local/app/constants/colors.dart';
import 'package:app_local/app/core/widgets/Sidebar.dart';
import 'package:flutter/material.dart';

class DesktopApp extends StatefulWidget {
  const DesktopApp({super.key});

  @override
  State<DesktopApp> createState() => _DesktopAppState();
}

class _DesktopAppState extends State<DesktopApp> {
  DateTime? _selectedDate;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Row(
          children: [
            // Block Sidebar ------------------------------
            Sidebar(),
            // Block main Contents ========================
            Expanded(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    // height: size.height / 10,
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),

                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Block Title in.....
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Expense Manager",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    "Track and manage your daily expenses",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.normal,
                                      color: Colors.grey.shade500,
                                    ),
                                  ),
                                ],
                              ),

                              // End -----------
                              // Start info...........
                              Row(
                                children: [
                                  _buildButton(
                                    icon: Icons.upload,
                                    title: 'Import CSV',
                                    onPressed: () {
                                      //
                                    },
                                  ),
                                  const SizedBox(width: 10),
                                  _buildButton(
                                    icon: Icons.download,
                                    title: 'Export CSV',
                                    onPressed: () {
                                      //
                                    },
                                  ),
                                  const SizedBox(width: 10),
                                  _buildButton(
                                    icon: Icons.add,
                                    title: 'Add Invoice',
                                    color: AppColors.primary,
                                    onPressed: () {
                                      //
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),

                          // End --------------------
                          const SizedBox(height: 20),
                          _buildBlockSearch(),

                          // // End ----------------------------------------------------
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: GridView(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 20,
                        mainAxisExtent: 200,
                      ),
                      children: [_buildBox(), _buildBox(), _buildBox()],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton({
    IconData? icon,
    required String title,
    required onPressed,
    Color? color,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        elevation: 0,
        backgroundColor: color ?? Colors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1, color: color ?? Colors.grey.shade300),
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
        shadowColor: Colors.transparent,
      ),

      icon: icon != null
          ? Icon(
              icon,
              color: color != null ? Colors.white : Colors.grey.shade600,
            )
          : null,
      label: Text(
        title,
        style: TextStyle(
          color: color != null ? Colors.white : Colors.grey.shade600,
        ),
      ),
    );
  }

  // ---------------------
  Widget _buildBlockSearch() {
    return Row(
      children: [
        // 🔍 Search Box
        Expanded(
          flex: 2,
          child: TextFormField(
            decoration: InputDecoration(
              hintText: 'Search...',
              prefixIcon: Icon(Icons.search, color: Colors.grey),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.blue),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        // 📅 Today Filter (Fixed width)
        _fixedFilterButton(
          label: "Today",
          icon: Icons.today,
          width: 100,
          onTap: () {},
        ),

        const SizedBox(width: 10),

        // 🗓 Month Range Filter (Fixed width)
        _fixedFilterButton(
          label: "Month",
          icon: Icons.date_range,
          width: 120,
          onTap: () {},
        ),

        const SizedBox(width: 10),

        // 🧩 Category Dropdown with Filter Icon
        _categoryDropdown(),
      ],
    );
  }

  Widget _fixedFilterButton({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
    required double width,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: Colors.grey),
            const SizedBox(width: 6),
            Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }

  // ✅ Category Dropdown Component
  Widget _categoryDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          icon: Icon(Icons.filter_list, color: Colors.grey),
          hint: Text("Category"),
          items: [
            DropdownMenuItem(value: "All", child: Text("All")),
            DropdownMenuItem(value: "Food", child: Text("Food")),
            DropdownMenuItem(value: "Drink", child: Text("Drink")),
            DropdownMenuItem(value: "Snacks", child: Text("Snacks")),
          ],
          onChanged: (value) {
            // TODO: handle category change
          },
        ),
      ),
    );
  }

  Widget _buildBox() {
    return Container(
      width: double.infinity,
      height: 30,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(width: 1, color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            spreadRadius: 0,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
    );
  }
}
