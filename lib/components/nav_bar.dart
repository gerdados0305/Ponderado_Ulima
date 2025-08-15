import 'package:flutter/material.dart';

class NavBar extends StatelessWidget {
  final int selectIndex;

  const NavBar({
    super.key, 
    required this.selectIndex, 

  });

  void _Navegador(BuildContext context , int index){
    final routes = [
      '/carreras',
      '/historial',
    ];

    if (index != selectIndex) {
      Navigator.pushNamed(context, routes[index]);
    }
  }


  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectIndex,
      onTap: (index) => _Navegador(context, index),
      backgroundColor: Colors.orange,
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.white,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.book),
          label: 'Carreras',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bar_chart),
          label: 'Promedios',
        ),
      ],
    );
  }
}