# AWS Cloud Monitoring & Billing Alerts 📊🛡️

Este projeto utiliza **Terraform** para provisionar um sistema automatizado de auditoria e monitoramento de custos na **AWS**, aplicando conceitos fundamentais de **DevSecOps** e **FinOps**.

## 🛠️ Recursos Criados:

- **Auditoria Contínua (CloudTrail):** Rastreamento de todas as chamadas de API e eventos da conta AWS.
- **Cofre de Logs (Amazon S3):** Bucket S3 configurado com políticas restritas de acesso, permitindo apenas a gravação de logs pelo CloudTrail.
- **Monitoramento de Custos (CloudWatch):** Alarme configurado para monitorar os gastos da conta (Billing Alarm).
- **Notificações (Amazon SNS):** Tópico SNS configurado para enviar alertas por e-mail caso os custos ultrapassem o limite de segurança predefinido ($10).

## 🛡️ Destaques de Arquitetura e Segurança:

- **FinOps na Prática:** Prevenção contra cobranças surpresas através de alertas proativos.
- **Princípio do Menor Privilégio:** A `aws_s3_bucket_policy` garante que o Bucket de logs só pode ser escrito pelo próprio serviço do CloudTrail.
- **Rastreabilidade (Compliance):** Preparação da infraestrutura para auditorias de segurança, registrando quem fez o quê, quando e de onde.

## 🚀 Como executar:

1. Configure suas credenciais AWS via CLI e insira seu e-mail no arquivo `cloudwatch.tf`.
2. Baixe os plugins do Terraform:
   ```bash
   terraform init