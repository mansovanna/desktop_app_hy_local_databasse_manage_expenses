// ignore_for_file: annotate_overrides, deprecated_member_use, override_on_non_overriding_member, file_names

import 'package:flutter/material.dart';

class Sidebar extends StatefulWidget {
  const Sidebar({super.key});

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  @override
  final List pages = [
    {'title': 'Dashbaord', 'icon': Icons.dashboard_sharp},
    {'title': 'Categories', 'icon': Icons.category_rounded},
    {'title': 'Invoice', 'icon': Icons.edit_document},
    {'title': 'Settings', 'icon': Icons.settings},
  ];
  int isSelectedIndex = 0;
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: size.width / 7,
      height: size.height,
      color: const Color.fromARGB(255, 0, 6, 56),
      child: Column(
        children: [
          // ------------------------
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Icon(Icons.edit_document, color: Colors.white),
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "InvoiceHub",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      "Business Manager",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade400,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Divider(color: Colors.grey.shade800, height: 1),

          //=---------------------
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: List.generate(pages.length, (index) {
                final page = pages[index];
                return ElevatedButton(
                  onPressed: () {
                    isSelectedIndex = index;
                    setState(() {
                      //
                    });
                  },

                  style: ButtonStyle(
                    overlayColor: MaterialStateProperty.resolveWith<Color?>((
                      Set<MaterialState> states,
                    ) {
                      if (states.contains(MaterialState.hovered)) {
                        return Colors.blue.withOpacity(
                          0.5,
                        ); // A light blue overlay for hover
                      }
                      if (states.contains(MaterialState.pressed)) {
                        return Colors.blue.withOpacity(0.3);
                      }

                      return null;
                    }),

                    // Define the button's main background color (for all states)
                    backgroundColor: MaterialStateProperty.all<Color>(
                      index == isSelectedIndex
                          ? Colors.blue.shade300
                          : Colors.transparent,
                    ),
                    // Define the elevation (shadow) for the button
                    elevation: MaterialStateProperty.all<double>(0),
                    padding: MaterialStateProperty.all<EdgeInsetsGeometry>(
                      EdgeInsets.symmetric(vertical: 20, horizontal: 15),
                    ),
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(page['icon'], color: Colors.white),
                      const SizedBox(width: 8),
                      Text(
                        " ${page['title']}",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
