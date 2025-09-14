import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Etf extends StatefulWidget {
  const Etf({super.key});

  @override
  State<Etf> createState() => _EtfState();
}

class _EtfState extends State<Etf> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title: Text("ETF"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search for a ETF',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
              ),
            ),
            Card(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      TextButton(onPressed: () {

                      },
                        child: CollectionEtfItem(icon: FontAwesomeIcons.share, label: 'Equity'),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(),

                        ),
                      ),
                      TextButton(onPressed: () {

                      },
                        child: CollectionEtfItem(icon: FontAwesomeIcons.chartBar, label: 'Sector'),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(),

                        ),
                      ),
                      TextButton(onPressed: () {

                      },
                        child:CollectionEtfItem(icon:FontAwesomeIcons.plantWilt, label: 'Smart Beta'),
                        style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder()
                        ),
                      ),

                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      TextButton(onPressed: () {

                      },
                        child: CollectionEtfItem(icon: FontAwesomeIcons.earth, label: 'Global'),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(),

                        ),
                      ),
                      TextButton(onPressed: () {

                      },
                        child: CollectionEtfItem(icon: FontAwesomeIcons.golfBall, label: 'Gold & Silver'),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(),

                        ),
                      ),
                      TextButton(onPressed: () {

                      },
                        child:CollectionEtfItem(icon: FontAwesomeIcons.debian, label: 'Debt'),
                        style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder()
                        ),
                      ),
                    ],
                  )
                ],
              ),

            )


          ],
        ),

      ),
    );
  }
}
class CollectionEtfItem extends StatelessWidget {
  final IconData icon;
  final String label;

  CollectionEtfItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(height: 15),
        Icon(icon, size: 40,color: Colors.black,),
        SizedBox(height: 5),
        Text(label, style: TextStyle(fontSize: 12,color: Colors.black)),
      ],
    );
  }
}
