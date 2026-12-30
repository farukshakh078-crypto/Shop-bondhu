# ShopBondhu Flutter starter

এটি ShopBondhu-এর প্রথম Flutter MVP starter। এতে রয়েছে:
- পণ্যের তালিকা, সার্চ ও ক্যাটাগরি
- পছন্দের তালিকা ও কার্ট
- বিক্রেতা হওয়ার আবেদন ফর্ম (ডেমো)
- চেকআউট UI: Cash on Delivery, bKash, Nagad (ডেমো নির্বাচন)

## চালানোর নিয়ম
1. Flutter SDK ইনস্টল করুন: https://docs.flutter.dev/get-started/install
2. এই ফোল্ডারে টার্মিনাল খুলুন।
3. চালান:
   ```bash
   flutter pub get
   flutter run
   ```

## গুরুত্বপূর্ণ সীমাবদ্ধতা
এটি এখনো production-ready marketplace নয়। ডেটা ফোনের memory-তে থাকে এবং অ্যাপ বন্ধ হলে স্থায়ীভাবে সংরক্ষিত হয় না।
বিক্রেতা অনুমোদন, লগইন, পণ্য আপলোড, অর্ডার, অ্যাডমিন ড্যাশবোর্ড, কুরিয়ার বুকিং/ট্র্যাকিং এবং আসল bKash/Nagad payment API এখনো সংযুক্ত নয়।
এসবের জন্য backend, নিরাপত্তা নীতি, অনুমোদিত payment merchant account এবং কুরিয়ার পার্টনারের API/চুক্তি লাগবে।
