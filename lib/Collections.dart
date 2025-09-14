import 'package:flutter/material.dart';
class Highreturn extends StatefulWidget {
  const Highreturn({super.key});

  @override
  State<Highreturn> createState() => _HighreturnState();
}

class _HighreturnState extends State<Highreturn> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('High Return', style: TextStyle(fontSize: 18)),
              Row(
                children: [
                  Text('Funds with high return in the lasr 3 years', style: TextStyle(color: Colors.black,fontSize: 12)),

                ],
              ),
            ],

          ),
          backgroundColor: Colors.grey,
        ),
        body: Column(
          children: [
            SizedBox(height: 8),


            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Mutual Funds', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('3Y Return', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            _buildListTile("ICICI MidCap Fund", "Equity Sectoral/Thematic", "44.02%", avatarText: "S",imageUrl: 'assets/images/icici.png'),
            Divider(),
            _buildListTile("HSBC MidCap Fund", "Equity", "27.35%", avatarText: "H",imageUrl: 'assets/images/hsbc.jpg'),
            Divider(),
            _buildListTile("JM Flexicap Cap Fund", "Equity", "27.04%",avatarText: "Q",imageUrl: 'assets/images/jm.jpg'),
            Divider(),
            _buildListTile("LIC Small Cap Fund", "Equity Small Cap","29.41%",avatarText: "N",imageUrl: 'assets/images/lic.png'),
            Divider(),
            _buildListTile("Bandhan Small Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/bandhan.jpg'),
            Divider(),
            _buildListTile("Parag Parikh Flexi Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/Pp.jpg'),
            Divider(),
            _buildListTile("360 ONE FlexiCap Fund", "Equity Felxi Cap","NA",avatarText: "P",imageUrl: 'assets/images/360one.png'),
            Divider(),

          ],

        )
    );
  }
  Widget _buildListTile(
      String fundname,
      String mu,
      String mfreturn,
      {String? avatarText, String? imageUrl}
      ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey, // Background color for fallback
        backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
        child: imageUrl == null
            ? (avatarText != null
            ? Text(
          avatarText,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        )
            : Icon(Icons.account_balance))
            : null, // Avoid child if image is set
      ),
      title: Text(fundname),
      subtitle: Text(mu),
      trailing: Text(mfreturn),
    );
  }
}

class SIPwith extends StatefulWidget {
  const SIPwith({super.key});

  @override
  State<SIPwith> createState() => _SIPwithState();
}

class _SIPwithState extends State<SIPwith> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SIP with ₹100', style: TextStyle(fontSize: 18)),
            Row(
              children: [
                Text('Funds with min investment of just 100 every month', style: TextStyle(color: Colors.black,fontSize: 12)),
              ],
            ),
          ],

        ),
        backgroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Mutual Funds', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('3Y Return', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          _buildListTile("SBI PSU Fund", "Equity Sectoral/Thematic", "44.02%", avatarText: "S",imageUrl: 'assets/images/sbi.jpg'),
          Divider(),
          _buildListTile("HSBC MidCap Fund", "Equity", "27.35%", avatarText: "H",imageUrl: 'assets/images/hsbc.jpg'),
          Divider(),
          _buildListTile("JM Flexicap Cap Fund", "Equity", "27.04%",avatarText: "Q",imageUrl: 'assets/images/jm.jpg'),
          Divider(),
          _buildListTile("LIC Small Cap Fund", "Equity Small Cap","29.41%",avatarText: "N",imageUrl: 'assets/images/lic.jpg'),
          Divider(),
          _buildListTile("Bandhan Small Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/bandhan.jpg'),
          Divider(),
          _buildListTile("Parag Parikh Flexi Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/Pp.jpg'),
          Divider(),
          _buildListTile("360 ONE FlexiCap Fund", "Equity Felxi Cap","NA",avatarText: "P",imageUrl: 'assets/images/360one.png'),
          Divider(),
        ],
      ),
    );
  }
  Widget _buildListTile(
      String fundname,
      String mu,
      String mfreturn,
      {String? avatarText, String? imageUrl}
      ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey, // Background color for fallback
        backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
        child: imageUrl == null
            ? (avatarText != null
            ? Text(
          avatarText,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        )
            : Icon(Icons.account_balance))
            : null, // Avoid child if image is set
      ),
      title: Text(fundname),
      subtitle: Text(mu),
      trailing: Text(mfreturn),
    );
  }


}


class Indexfunds extends StatefulWidget {
  const Indexfunds({super.key});

  @override
  State<Indexfunds> createState() => _IndexfundsState();
}

class _IndexfundsState extends State<Indexfunds> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SIP with ₹100', style: TextStyle(fontSize: 18)),
            Row(
              children: [
                Text('Funds with min investment of just 100 every month', style: TextStyle(color: Colors.black,fontSize: 12)),
              ],
            ),
          ],

        ),
        backgroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Mutual Funds', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('3Y Return', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          _buildListTile("SBI PSU Fund", "Equity Sectoral/Thematic", "44.02%", avatarText: "S",imageUrl: 'assets/images/sbi.jpg'),
          Divider(),
          _buildListTile("HSBC MidCap Fund", "Equity", "27.35%", avatarText: "H",imageUrl: 'assets/images/hsbc.jpg'),
          Divider(),
          _buildListTile("JM Flexicap Cap Fund", "Equity", "27.04%",avatarText: "Q",imageUrl: 'assets/images/jm.jpg'),
          Divider(),
          _buildListTile("LIC Small Cap Fund", "Equity Small Cap","29.41%",avatarText: "N",imageUrl: 'assets/images/lic.jpg'),
          Divider(),
          _buildListTile("Bandhan Small Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/bandhan.jpg'),
          Divider(),
          _buildListTile("Parag Parikh Flexi Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/Pp.jpg'),
          Divider(),
          _buildListTile("360 ONE FlexiCap Fund", "Equity Felxi Cap","NA",avatarText: "P",imageUrl: 'assets/images/360one.png'),
          Divider(),
        ],
      ),
    );
  }
  Widget _buildListTile(
      String fundname,
      String mu,
      String mfreturn,
      {String? avatarText, String? imageUrl}
      ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey, // Background color for fallback
        backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
        child: imageUrl == null
            ? (avatarText != null
            ? Text(
          avatarText,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        )
            : Icon(Icons.account_balance))
            : null, // Avoid child if image is set
      ),
      title: Text(fundname),
      subtitle: Text(mu),
      trailing: Text(mfreturn),
    );
  }
}

class Largecap extends StatefulWidget {
  const Largecap({super.key});

  @override
  State<Largecap> createState() => _LargecapState();
}

class _LargecapState extends State<Largecap> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Large cap funds', style: TextStyle(fontSize: 18)),
            Row(
              children: [
                Text('Invest in top 100 companies for stability', style: TextStyle(color: Colors.black,fontSize: 12)),
              ],
            ),
          ],

        ),
        backgroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Mutual Funds', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('3Y Return', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          _buildListTile("SBI PSU Fund", "Equity Sectoral/Thematic", "44.02%", avatarText: "S",imageUrl: 'assets/images/sbi.jpg'),
          Divider(),
          _buildListTile("HSBC MidCap Fund", "Equity", "27.35%", avatarText: "H",imageUrl: 'assets/images/hsbc.jpg'),
          Divider(),
          _buildListTile("JM Flexicap Cap Fund", "Equity", "27.04%",avatarText: "Q",imageUrl: 'assets/images/jm.jpg'),
          Divider(),
          _buildListTile("LIC Small Cap Fund", "Equity Small Cap","29.41%",avatarText: "N",imageUrl: 'assets/images/lic.jpg'),
          Divider(),
          _buildListTile("Bandhan Small Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/bandhan.jpg'),
          Divider(),
          _buildListTile("Parag Parikh Flexi Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/Pp.jpg'),
          Divider(),
          _buildListTile("360 ONE FlexiCap Fund", "Equity Felxi Cap","NA",avatarText: "P",imageUrl: 'assets/images/360one.png'),
          Divider(),
        ],
      ),
    );
  }
  Widget _buildListTile(
      String fundname,
      String mu,
      String mfreturn,
      {String? avatarText, String? imageUrl}
      ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey, // Background color for fallback
        backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
        child: imageUrl == null
            ? (avatarText != null
            ? Text(
          avatarText,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        )
            : Icon(Icons.account_balance))
            : null, // Avoid child if image is set
      ),
      title: Text(fundname),
      subtitle: Text(mu),
      trailing: Text(mfreturn),
    );
  }
}

class Miscap extends StatefulWidget {
  const Miscap({super.key});

  @override
  State<Miscap> createState() => _MiscapState();
}

class _MiscapState extends State<Miscap> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Mid cap funds', style: TextStyle(fontSize: 18)),
            Row(
              children: [
                Text('Focus on medium sized comanies for growth potential', style: TextStyle(color: Colors.black,fontSize: 12)),
              ],
            ),
          ],

        ),
        backgroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Mutual Funds', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('3Y Return', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          _buildListTile("ICICI Large Fund", "Equity Sectoral/Thematic", "44.02%", avatarText: "S",imageUrl: 'assets/images/icici.png'),
          Divider(),
          _buildListTile("HSBC MidCap Fund", "Equity", "27.35%", avatarText: "H",imageUrl: 'assets/images/hsbc.jpg'),
          Divider(),
          _buildListTile("JM Flexicap Cap Fund", "Equity", "27.04%",avatarText: "Q",imageUrl: 'assets/images/jm.jpg'),
          Divider(),
          _buildListTile("LIC Small Cap Fund", "Equity Small Cap","29.41%",avatarText: "N",imageUrl: 'assets/images/lic.png'),
          Divider(),
          _buildListTile("Bandhan Small Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/bandhan.jpg'),
          Divider(),
          _buildListTile("Parag Parikh Flexi Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/Pp.jpg'),
          Divider(),
          _buildListTile("360 ONE FlexiCap Fund", "Equity Felxi Cap","NA",avatarText: "P",imageUrl: 'assets/images/360one.png'),
          Divider(),
        ],
      ),
    );
  }
  Widget _buildListTile(
      String fundname,
      String mu,
      String mfreturn,
      {String? avatarText, String? imageUrl}
      ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey, // Background color for fallback
        backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
        child: imageUrl == null
            ? (avatarText != null
            ? Text(
          avatarText,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        )
            : Icon(Icons.account_balance))
            : null, // Avoid child if image is set
      ),
      title: Text(fundname),
      subtitle: Text(mu),
      trailing: Text(mfreturn),
    );
  }
}

class Smallcap extends StatefulWidget {
  const Smallcap({super.key});

  @override
  State<Smallcap> createState() => _SmallcapState();
}

class _SmallcapState extends State<Smallcap> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Small cap funds', style: TextStyle(fontSize: 18)),
            Row(
              children: [
                Text('Invest in smaller companies with high growth ', style: TextStyle(color: Colors.black,fontSize: 12)),
              ],
            ),
          ],

        ),
        backgroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Mutual Funds', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('3Y Return', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          _buildListTile("SBI PSU Fund", "Equity Sectoral/Thematic", "44.02%", avatarText: "S",imageUrl: 'assets/images/sbi.jpg'),
          Divider(),
          _buildListTile("HSBC MidCap Fund", "Equity", "27.35%", avatarText: "H",imageUrl: 'assets/images/hsbc.jpg'),
          Divider(),
          _buildListTile("JM Flexicap Cap Fund", "Equity", "27.04%",avatarText: "Q",imageUrl: 'assets/images/jm.jpg'),
          Divider(),
          _buildListTile("LIC Small Cap Fund", "Equity Small Cap","29.41%",avatarText: "N",imageUrl: 'assets/images/lic.jpg'),
          Divider(),
          _buildListTile("Bandhan Small Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/bandhan.jpg'),
          Divider(),
          _buildListTile("Parag Parikh Flexi Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/Pp.jpg'),
          Divider(),
          _buildListTile("360 ONE FlexiCap Fund", "Equity Felxi Cap","NA",avatarText: "P",imageUrl: 'assets/images/360one.png'),
          Divider(),
          



        ],
      ),
    );
  }
  Widget _buildListTile(
      String fundname,
      String mu,
      String mfreturn,
      {String? avatarText, String? imageUrl}
      ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey, // Background color for fallback
        backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
        child: imageUrl == null
            ? (avatarText != null
            ? Text(
          avatarText,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        )
            : Icon(Icons.account_balance))
            : null, // Avoid child if image is set
      ),
      title: Text(fundname),
      subtitle: Text(mu),
      trailing: Text(mfreturn),
    );
  }


}








