# みらい

## 家族スペースの設定

1. 新しい Supabase プロジェクトで setup.sql を一度実行します。
2. Authentication の公開サインアップを無効にします。メール用 SMTP を設定し、Magic Link テンプレートに `{{ .Token }}` を含めます。
3. Authentication の Users で、利用を承認した大人のメールアドレスを登録します。そのユーザーの UUID と、SQL が返した family_id を使って setup.sql 末尾のメンバー登録文を実行します。利用停止は該当 UUID のメンバー行を削除します。
4. config.js にプロジェクト URL と公開用の publishable key を設定します。管理用の secret key はここに入力しないでください。
5. index.html と config.js を GitHub の yumemayu/mirai に置き、Pages を main のルートに設定します。
6. ダミーの金額で、承認済みの二人が別々にログインして保存内容を共有できることと、未承認のアカウントにデータが表示されないことを確認します。

ログインのたびにメールコードが必要です。貯金日の端末通知には、アプリが作成するカレンダー予定を取り込みます。
