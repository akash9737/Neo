import 'package:flutter/material.dart';

class IpoPage extends StatefulWidget {
  @override
  _IpoPageState createState() => _IpoPageState();
}

class _IpoPageState extends State<IpoPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override

  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('IPOs'),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'Open & Upcoming'),
            Tab(text: 'Your Application'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          OpenUpcomingIpos(),
          Center(child: Text('IPO Orders Page')),
        ],
      ),
    );
  }
}

class OpenUpcomingIpos extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Open IPOs',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          _buildIpoCard(
              context,
              'Ganesh Infraworld Ltd',
              'Closes on 03 Dec 2024',
              '₹1,24,800.00',
              '23.37x',
              CircleAvatar()
          ),



          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Upcoming IPOs',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          _buildUpcomingIpoCard(
              context,
              'Reliance Jio Infocomm Ltd.',
              'MAINBORD',
              '--',
              'To be Announced'
          ),
          _buildUpcomingIpoCard(
              context,
              'Ather Engery Ltd',
              'MAINBORD',
              '--',
              'To be Announced'
          ),
          _buildUpcomingIpoCard(
              context,
              'Hero Fincorp Ltd',
              'MAINBORD',
              '--',
              'To be Announced'
          ),
          _buildUpcomingIpoCard(
              context,
              'Nisus Finance Services Ltd',
              'SME ',
              '--',
              'To be Announced',
          ),




          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(onPressed: () {}, child:
              Text('SEE RECENTLY CLOSED IPOs',),
              ),
              Icon(Icons.arrow_forward_ios_rounded)
            ],
          )


        ],
      ),
    );
  }

  Widget _buildIpoCard(BuildContext context, String title, String date, String minInv, String status,CircleAvatar cp) {
    return Card(
      margin: EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(),
                // Replace with the actual icon
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(fontSize:14, fontWeight: FontWeight.bold)),
                    Text(date,style: TextStyle(fontSize: 10)),
                    Text('Min. Inv $minInv',style: TextStyle(fontSize: 10),),

                  ],
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('DAY 3'),
                Text('Subscription Status: $status', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),



              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUpcomingIpoCard(BuildContext context, String title, String Seg ,String Price, String Date) {
    return Card(
      margin: EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(),
                // Replace with the actual icon
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(fontSize:15, fontWeight: FontWeight.bold)),
                    Text(Seg,style: TextStyle(fontSize: 11)),
                    Text(Price,style: TextStyle(fontSize: 13),),

                  ],
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(Date),
                //Text('Subscription Status: $status', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),



              ],
            ),
          ],
        ),
      ),
    );
  }
}
