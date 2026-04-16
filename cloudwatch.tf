# 1. O "Megafone" (Tópico SNS): O canal por onde o alarme vai gritar
resource "aws_sns_topic" "alertas_custo" {
  name = "meus-alertas-de-custo"
}

# 2. O Ouvinte: Cadastrando o seu e-mail no Megafone
resource "aws_sns_topic_subscription" "email_alerta" {
  topic_arn = aws_sns_topic.alertas_custo.arn
  protocol  = "email"
  endpoint  = var.email_alerta
}

# 3. O Alarme: CloudWatch vigiando a fatura
resource "aws_cloudwatch_metric_alarm" "alarme_custo" {
  alarm_name          = "alarme-custo-10-dolares"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = "1"
  metric_name         = "EstimatedCharges"
  namespace           = "AWS/Billing"
  period              = "21600" # Avalia a cada 6 horas
  statistic           = "Maximum"
  threshold           = "10" # O valor limite em dólares
  alarm_description   = "Este alarme me avisa por e-mail se a conta passar de $10"
  alarm_actions       = [aws_sns_topic.alertas_custo.arn]

  dimensions = {
    Currency = "USD"
  }
}
