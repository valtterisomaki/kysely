import 'dart:html';


void main() {
  List<Map<String, dynamic>> kysymykset = [];

  List<Map<String, dynamic>> vaihtoehdot = [
    {'teksti': 'Kyllä', 'oikein': true},
    {'teksti': 'Ei', 'oikein': false},
  ];

  kysymykset.add({
    'teksti': 'Siistiä?',
    'vaihtoehdot': vaihtoehdot
  });

  kysymykset.add({
    'teksti': 'Toimiiko?',
    'vaihtoehdot': vaihtoehdot
  });

  querySelector('#seuraava')?.onClick.listen((e) {
    kysymykset.shuffle();
    asetaKysymys(kysymykset[0]);
  });
}

void asetaKysymys(Map<String, dynamic> kysymys) {
  asetaKysymysteksti(kysymys['teksti'] as String);
  asetaVastausvaihtoehdot(kysymys['vaihtoehdot'] as List<Map<String, dynamic>>);
}

void asetaKysymysteksti(String teksti) {
  querySelector('#kysymys')?.text = teksti;
}

void asetaVastausvaihtoehdot(List<Map<String, dynamic>> vaihtoehdot) {
  querySelector('#vastaukset')?.children.clear();

  for (var vaihtoehto in vaihtoehdot) {
    lisaaVastausvaihtoehto(vaihtoehto);
  }
}

void lisaaVastausvaihtoehto(Map<String, dynamic> vaihtoehto) {
  var elementti = DivElement();
  elementti.className = 'vaihtoehto';
  elementti.text = vaihtoehto['teksti'] as String;

  elementti.onClick.listen((e) {
    if (vaihtoehto['oikein'] as bool) {
      elementti.text = 'oikein!';
    } else {
      elementti.text = 'väärin!';
    }
  });

  querySelector('#vastaukset')?.children.add(elementti);
}