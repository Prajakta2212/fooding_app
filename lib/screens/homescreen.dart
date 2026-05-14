// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:itemlist/bloc/cartbloc.dart';
// import 'package:itemlist/bloc/foodbloc.dart';
// import 'package:itemlist/screens/cart.dart';
// import 'package:itemlist/screens/detailscreen.dart';
// import 'package:itemlist/screens/loginscreen.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class HomeScreen extends StatefulWidget{
//   final String username;
//   HomeScreen(this.username);
// @override
// State<HomeScreen> createState() => HomeScreenstate();
// }
// class HomeScreenstate extends State<HomeScreen> {
//   @override
//  void initState(){
//     super.initState();
// context.read<foodbloc>().add(foodfetch());
//   }
//   @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     appBar: AppBar(title: Text("Welcome to Hotel"),
//     // automaticallyImplyLeading: false,
//     backgroundColor:  Colors.orange,
//     actions: [
//       IconButton(onPressed: (){
//         Navigator.push(context, MaterialPageRoute(builder: (_) => cartscreen()));
//       }, 
//        icon: Icon(Icons.add_shopping_cart),
      
//       )
//     ],),
//     drawer: Drawer(
//     child: Column(
//       children: [

//         UserAccountsDrawerHeader(
//           decoration: BoxDecoration(color: Colors.orange),
//           // accountName: Text(widget.username),
//           accountName: Text(
//   widget.username.split('@')[0],
// ),
//           accountEmail: Text(widget.username),
//           currentAccountPicture: CircleAvatar(
//             backgroundColor: Colors.white,
//             child: Icon(Icons.person, color: Colors.orange),
//           ),
//         ),

//         ListTile(
//           leading: Icon(Icons.person),
//           title: Text("Profile"),
//           onTap: () {
//             Navigator.pop(context);
//             // Navigate to profile screen if needed
//           },
//         ),

//         ListTile(
//           leading: Icon(Icons.logout),
//           title: Text("Logout"),
//           onTap: () async {
//             final prefs = await SharedPreferences.getInstance();
//             await prefs.clear(); // remove login

//             Navigator.pushAndRemoveUntil(
//               context,
//               MaterialPageRoute(builder: (_) => LoginScreen()),
//               (route) => false,
//             );
//           },
//         ),
//       ],
//     ),
//     ),
//     body:BlocBuilder<foodbloc, foodstate>(
//       builder: (context, state) {
//         if(state is foodloading){
//           return Center(child: CircularProgressIndicator(),);
//         }
//          if(state is foodloaded){
//          return ListView.builder(
//           itemCount: state.fooding.length,
         
//           itemBuilder: (context, index){
//              var foods = state.fooding[index];
             
//           return Padding(
//   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

//   child: InkWell(
//     onTap: () {
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => DetailScreen(foods)),
//       );
//     },

//     child: Card(
//       elevation: 4,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//       ),

//       child: Padding(
//         padding: const EdgeInsets.all(12),

//         child: Row(
//           children: [

//             /// 🍔 FOOD IMAGE
//             ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//               child: Image.network(
//                 foods.thumbnail,
//                 height: 80,
//                 width: 80,
//                 fit: BoxFit.cover,
//               ),
//             ),

//             const SizedBox(width: 12),

//             /// 📄 DETAILS
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [

//                   /// TITLE
//                   Text(
//                     foods.title,
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),

//                   const SizedBox(height: 6),

//                   /// CATEGORY
//                   Text(
//                     foods.category,
//                     style: TextStyle(
//                       color: Colors.grey[600],
//                       fontSize: 12,
//                     ),
//                   ),

//                   const SizedBox(height: 6),

//                   /// PRICE
//                   Text(
//                     "₹${foods.price}",
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.orange,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             /// 🛒 ADD BUTTON
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.orange,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               onPressed: () {
//                 context.read<cartbloc>().add(cartAdded(foods));

//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text("Added to cart")),
//                 );
//               },
//               child: const Text("ADD"),
//             ),
//           ],
//         ),
//       ),
//     ),
//   ),
// );
// //            return  ListTile(
           
// //               onTap: () {
// //                 Navigator.push(context,
// //                 MaterialPageRoute(builder: (_) => DetailScreen(foods)));
// //               },
// //                leading: CircleAvatar(
// //                               child: Text(foods.id.toString()),
// //                             ),
// //               title: Text(foods.title),
// //                 trailing: IconButton(
// //   icon: Icon(Icons.add_shopping_cart),
// //   onPressed: () {
// //     context.read<cartbloc>().add(cartAdded(foods)); 

// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(content: Text("Added to cart")),
// //     );
// //   },
// // ),
// //             );
        
        
//           }
//          );
//         }
//    if(state is fooderror){
//           return Center(child: 
//          Text(state.msg));
//         }
//         return Center(
//           child: Text("wrong"),
//         );
//       }

     
//     ),
//   );
// } 
// }


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itemlist/bloc/cartbloc.dart';
import 'package:itemlist/bloc/foodbloc.dart';
import 'package:itemlist/screens/cart.dart';
import 'package:itemlist/screens/detailscreen.dart';
import 'package:itemlist/screens/loginscreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  final String username;
  HomeScreen(this.username);

  @override
  State<HomeScreen> createState() => HomeScreenstate();
}

class HomeScreenstate extends State<HomeScreen> {

  final TextEditingController searchController = TextEditingController();
  String query = "";

  @override
  void initState() {
    super.initState();
    context.read<foodbloc>().add(foodfetch());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // 🔥 APP BAR
      appBar: AppBar(
        title: Text("Welcome to Hotel"),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => cartscreen()),
              );
            },
            icon: Icon(Icons.add_shopping_cart),
          )
        ],
      ),

      // 🔥 DRAWER
      drawer: Drawer(
        child: Column(
          children: [

            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.orange),
              accountName: Text(widget.username.split('@')[0]),
              accountEmail: Text(widget.username),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Colors.orange),
              ),
            ),

            ListTile(
              leading: Icon(Icons.person),
              title: Text("Profile"),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: Icon(Icons.logout),
              title: Text("Logout"),
              onTap: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.clear();

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),

      // 🔥 BODY
      body: Column(
        children: [

          // 🔍 SEARCH BAR
         Padding(
  padding: const EdgeInsets.all(12.0),
  child: TextField(
    controller: searchController,
    cursorColor: Colors.orange,
    decoration: InputDecoration(
      hintText: "Search food...",
      prefixIcon: Icon(Icons.search, color: Colors.orange),

      // 🔥 border when not focused
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.orange),
      ),

      // 🔥 border when focused
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.orange, width: 2),
      ),
    ),
    onChanged: (value) {
      setState(() {
        query = value.toLowerCase();
      });
    },
  ),
),
          // 🍔 FOOD LIST
          Expanded(
            child: BlocBuilder<foodbloc, foodstate>(
              builder: (context, state) {

                if (state is foodloading) {
                  return Center(child: CircularProgressIndicator());
                }

                if (state is foodloaded) {

                  // 🔥 FILTER LIST
                  final filteredList = state.fooding.where((food) {
                    return food.title.toLowerCase().contains(query) ||
                        food.category.toLowerCase().contains(query);
                  }).toList();

                  return RefreshIndicator(
  onRefresh: () async {
    context.read<foodbloc>().add(foodfetch());
  },
  child:
                  
                  ListView.builder(
                    itemCount: filteredList.length,
                    itemBuilder: (context, index) {
                      var foods = filteredList[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),

                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailScreen(foods),
                              ),
                            );
                          },

                          child: Card(
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),

                            child: Padding(
                              padding: const EdgeInsets.all(12),

                              child: Row(
                                children: [

                                  // 🍔 IMAGE
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.network(
                                      foods.thumbnail,
                                      height: 80,
                                      width: 80,
                                      fit: BoxFit.cover,
                                    ),
                                  ),

                                  const SizedBox(width: 12),

                                  // 📄 DETAILS
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [

                                        Text(
                                          foods.title,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 6),

                                        Text(
                                          foods.category,
                                          style: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 12,
                                          ),
                                        ),

                                        const SizedBox(height: 6),

                                        Text(
                                          "₹${foods.price}",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.orange,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // 🛒 BUTTON
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.orange,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8),
                                      ),
                                    ),
                                    onPressed: () {
                                      context
                                          .read<cartbloc>()
                                          .add(cartAdded(foods));

                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                            content:
                                                Text("Added to cart")),
                                      );
                                    },
                                    child: const Text("ADD"),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
             ), );
                }

                if (state is fooderror) {
                  return Center(child: Text(state.msg));
                }

                return Center(child: Text("wrong"));
              },
            ),
          ),
        ],
      ),
    );
  }
}