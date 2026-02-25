class Cliente {
  final String clienteId;
  final String nomeFantasia;
  final String cpfCnpj;

  Cliente({
    required this.clienteId,
    required this.nomeFantasia,
    required this.cpfCnpj,
  });

  factory Cliente.fromJson(Map<String, dynamic> json) {
    return Cliente(
      clienteId: json['cliente_id'],
      nomeFantasia: json['nome_fantasia'],
      cpfCnpj: json['cpf_cnpj'],
    );
  }
}
