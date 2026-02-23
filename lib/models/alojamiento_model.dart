class Alojamiento {
    int aseos;
    int camas;
    String ciudad;
    String img;
    int precioNoche;
    String provincia;
    double puntuacin;
    String tipo;
    String tipoPropietario;
    String titulo;
    int votos;

    Alojamiento({
        required this.aseos,
        required this.camas,
        required this.ciudad,
        required this.img,
        required this.precioNoche,
        required this.provincia,
        required this.puntuacin,
        required this.tipo,
        required this.tipoPropietario,
        required this.titulo,
        required this.votos,
    });

    factory Alojamiento.fromJson(Map<String, dynamic> json) => Alojamiento(
        aseos: json["Aseos"],
        camas: json["Camas"],
        ciudad: json["Ciudad"],
        img: json["Img"],
        precioNoche: json["PrecioNoche"],
        provincia: json["Provincia"],
        puntuacin: json["Puntuación"]?.toDouble(),
        tipo: json["Tipo"],
        tipoPropietario: json["TipoPropietario"],
        titulo: json["Titulo"],
        votos: json["Votos"],
    );

    Map<String, dynamic> toJson() => {
        "Aseos": aseos,
        "Camas": camas,
        "Ciudad": ciudad,
        "Img": img,
        "PrecioNoche": precioNoche,
        "Provincia": provincia,
        "Puntuación": puntuacin,
        "Tipo": tipo,
        "TipoPropietario": tipoPropietario,
        "Titulo": titulo,
        "Votos": votos,
    };
}