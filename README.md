# Googleスプレッドシート & GAS 設定ガイド

このプロジェクトは、GodotからGoogleスプレッドシートへデータを送信するための仕組みを利用しています。以下の手順でGoogle側の設定を行ってください。

---

## 1. Googleスプレッドシートの準備

1.  新しいGoogleスプレッドシートを作成します。
2.  シートの名前（タブ名）を「**シート1**」にします。
    * 別の名前にする場合は、後述のGASコード内の `getSheetByName("シート1")` の部分も書き換えてください。
3.  1行目に以下のヘッダーを入力しておくと管理が楽になります：
    * A列: 日付 / B列: 金額 / C列: 内容 / D列: カテゴリー / E列: 支払方法
4.  **スプレッドシートのIDをメモします。**
    * ブラウザのURLバーにある `.../d/XXXXXXXXXX/edit` の `XXXXXXXXXX` の部分がIDです。

---

## 2. Google Apps Script (GAS) の作成

1.  スプレッドシートのメニューから **[拡張機能] > [Apps Script]** を開きます。
2.  エディタにある既存のコードをすべて消去し、以下のコードを貼り付けます。
3.  `YOUR_SPREADSHEET_ID_HERE` を、先ほどメモした自分のスプレッドシートIDに書き換えてください。

```javascript
var SS_ID = "YOUR_SPREADSHEET_ID_HERE";

function doPost(e) {
  try {
    var ss = SpreadsheetApp.openById(SS_ID);
    var sheet = ss.getSheetByName("シート1"); 
    var contents = JSON.parse(e.postData.contents);
    
    sheet.appendRow([
      new Date(),
      contents.amount,
      contents.merchant,
      contents.category,
      contents.payment_method
    ]);
    
    return ContentService.createTextOutput("Success");
  } catch (err) {
    console.error("Error: " + err.toString());
    return ContentService.createTextOutput("Error: " + err.toString());
  }
}

function doGet() {
  return ContentService.createTextOutput("GAS is running!");
}
```

---

## 3. ウェブアプリとしてデプロイ

1.  GASエディタ右上の **[デプロイ] > [新しいデプロイ]** をクリックします。
2.  種類の選択で **[ウェブアプリ]** を選び、以下の設定にします：
    * **次のユーザーとして実行:** 自分
    * **アクセスできるユーザー:** **全員 (Anyone)**
3.  [デプロイ] を押し、初回のみ承認（許可）を最後まで進めます。
4.  発行された **「ウェブアプリのURL」** をコピーします。

---

## 4. Godot側の設定

1.  Godotのスクリプト内の `url` 変数に、コピーしたURLを貼り付けます。
2.  **重要:** GAS側を修正した際は、必ず「新バージョン」として再デプロイしてください。
