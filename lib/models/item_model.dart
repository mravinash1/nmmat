class Itemmodel {
  int id;
  String itname;
  String? imagename;
  String? itnameprint;
  String barcode;
  String hsncode;
  dynamic picture;
  num takerate;
  num restrate;
  num dlvrate;
  num onlinerate;
  num purcrate;
  num mrp;
  num opstock;
  num discperc;
  num isfav;
  num unitcode;
  num itg;
  num itc;
  num dtcode;
  num kcode;
  num isdiscountable;
  num gst;
  num cess;
  num shopid;
  num ispackage;
  String narration;
  String narration2;
  Itemmodel({
    required this.id,
    this.imagename, // ✅

    required this.itname,
    required this.itnameprint,
    required this.barcode,
    required this.hsncode,
    required this.picture,
    required this.takerate,
    required this.restrate,
    required this.dlvrate,
    required this.onlinerate,
    required this.purcrate,
    required this.mrp,
    required this.opstock,
    required this.discperc,
    required this.isfav,
    required this.unitcode,
    required this.itg,
    required this.itc,
    required this.dtcode,
    required this.kcode,
    required this.isdiscountable,
    required this.gst,
    required this.cess,
    required this.shopid,
    required this.ispackage,
    required this.narration,
    required this.narration2,
  });

  factory Itemmodel.fromJson(Map<String, dynamic> json) => Itemmodel(
    id: json["id"],
    imagename: json["imagename"], // ✅

    itname: json["itname"],
    itnameprint: json["itnameprint"],
    barcode: json["barcode"],
    hsncode: json["hsncode"],
    picture: json["picture"],
    takerate: json["takerate"] ?? 0,
    restrate: json["restrate"] ?? 0,
    dlvrate: json["dlvrate"] ?? 0,
    onlinerate: json["onlinerate"] ?? 0,
    purcrate: json["purcrate"] ?? 0,
    mrp: json["mrp"] ?? 0,
    opstock: json["opstock"] ?? 0,
    discperc: json["discperc"] ?? 0,
    isfav: json["isfav"] ?? 0,
    unitcode: json["unitcode"] ?? 0,
    itg: json["itg"] ?? 0,
    itc: json["itc"] ?? 0,
    dtcode: json["dtcode"] ?? 0,
    kcode: json["kcode"] ?? 0,
    isdiscountable: json["isdiscountable"] ?? 0,
    gst: json["gst"] ?? 0,
    cess: json["cess"] ?? 0,
    shopid: json["shopid"] ?? 0,
    ispackage: json["ispackage"] ?? 0,
    narration: json["narration"] ?? "",
    narration2: json["narration2"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "itname": itname,
    "itnameprint": itnameprint,
    "barcode": barcode,
    "hsncode": hsncode,
    "picture": picture,
    "takerate": takerate,
    "restrate": restrate,
    "dlvrate": dlvrate,
    "onlinerate": onlinerate,
    "purcrate": purcrate,
    "mrp": mrp,
    "opstock": opstock,
    "discperc": discperc,
    "isfav": isfav,
    "unitcode": unitcode,
    "itg": itg,
    "itc": itc,
    "dtcode": dtcode,
    "kcode": kcode,
    "isdiscountable": isdiscountable,
    "gst": gst,
    "cess": cess,
    "shopid": shopid,
    "ispackage": ispackage,
    "narration": narration,
    "narration2": narration2,
    "imagename": imagename, // ✅
  };
}
