import 'dart:convert';

import 'package:http/http.dart' as http;

const List<String> currenciesList = [
  'AUD',
  'BRL',
  'CAD',
  'CNY',
  'EUR',
  'GBP',
  'HKD',
  'IDR',
  'ILS',
  'INR',
  'JPY',
  'MXN',
  'NOK',
  'NZD',
  'PLN',
  'RON',
  'RUB',
  'SEK',
  'SGD',
  'USD',
  'ZAR'
];

const List<String> cryptoList = [
  'BTC',
  'ETH',
  'LTC',
];

class CoinData {
  String apiKey = 'NWRkNTU5NjgzN2U0NGI0N2FkYTUwMjk5MDRiMDdhODY';
  String url = 'https://apiv2.bitcoinaverage.com/indices/global/ticker';

  Future<double> getCoinData(String currency, String coin) async {
   // String coin = 'BTC';

    http.Response response = await http.get(
      Uri.parse('$url/$coin$currency'),
      headers: {'x-ba-key': apiKey},
    );
    var data = jsonDecode(response.body)['last'];
    return data;
  }

}
