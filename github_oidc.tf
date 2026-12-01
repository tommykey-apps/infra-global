# GitHub Actions の OIDC トークンを信頼する ID プロバイダー。
#
# 同じ発行元 URL のプロバイダーはアカウントに1つしか作れないため、
# GitHub Actions から AWS を使うすべてのアプリ (resource-planner・claude-log など) が共用する。
# どのアプリを消しても残るよう、アプリ側ではなくここで管理する。
# 各アプリは data "aws_iam_openid_connect_provider" で参照し、ロールの信頼条件 (sub) で自分のリポジトリに絞る。
#
# 2026-04-30 に resource-planner の Terraform が作ったものを、2026-12-01 にここへ移した。
import {
  to = aws_iam_openid_connect_provider.github
  id = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:oidc-provider/token.actions.githubusercontent.com"
}

data "aws_caller_identity" "current" {}

resource "aws_iam_openid_connect_provider" "github" {
  url            = "https://token.actions.githubusercontent.com"
  client_id_list = ["sts.amazonaws.com"]

  # resource-planner で作ったときの値。AWS は GitHub の証明書を自前で検証するため、この値は使われない
  thumbprint_list = [
    "6938fd4d98bab03faadb97b34396831e3780aea1",
    "1c58a3a8518e8759bf075b76b750d4f2df264fcd",
  ]

  lifecycle {
    prevent_destroy = true
  }
}
