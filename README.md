# 🎙️ WAGNER CREATIVE — Çok Kişilikli AI Sahne Simülatörü

Bilgisayarında çalışan, **birden fazla yapay zekayı** bir araya getiren sesli bir sohbet aracı. Sen konuşuyorsun; onlar hem seninle hem **birbirleriyle** tartışıyor, itiraz ediyor, dalga geçiyor, gülüyor — gerçek bir oda gibi.

Kurulum yok. Tek dosya. Tarayıcıda çalışır.

---

## ⚡ Hızlı Başlangıç

1. [**Releases**](../../releases) bölümünden `wagner-creative.zip` dosyasını indir
2. Klasörü masaüstüne çıkar
3. **`BENI_OKU.txt`** dosyasını aç ve oku (5 dakika, her şey adım adım)
4. Ücretsiz [OpenAI API anahtarını](https://platform.openai.com/api-keys) al
5. **`BASLAT.bat`**'a çift tıkla → tarayıcıda açılır

> ⚙️ Windows · Chrome / Edge · OpenAI API anahtarı gerekir (kullanım çok ucuz, ~5$ ile haftalarca)
> 🔒 Anahtarın yalnızca senin tarayıcında saklanır, kimseye gitmez.

---

## 🎭 Sahneler

| Sahne | Açıklama |
|-------|----------|
| 🌐 **Konsey** | 1-5 farklı kişilikle özgür sohbet |
| ⚖️ **AI Mahkemesi** | Davanı anlat; avukatlar kapışır, hâkim karar verir, tutanak iner (tek/iki taraflı + temyiz) |
| 😇 **Melek vs Şeytan** | Bir ikilemde biri seni doğru yola, diğeri kötüye çeker |
| 🔥 **Sıcak Koltuk** | Kendini tanıt, 3 AI seni acımasızca roast etsin |
| 💼 **Yatırımcı Paneli** | İş fikrini sun, 5 yatırımcı sorguya çeksin |
| ⏳ **Zaman Paneli** | 1900, 2024 ve 2100'den AI'lar kendi çağından cevap versin |
| 🍽️ **Türk Sofrası** | Anne, baba, abla, dayı, yenge dinamikleri |
| ☕ **Kafe Sohbeti** | 3 yakın arkadaş dedikodu modu |
| 💔 **İlişki Paneli** | Ex, sevgili, kıskanç arkadaş çekiştirsin |
| 🎤 **Talk Show** | Sunucu + bilim insanı + komedyen |
| 📰 **Gündem** | Bir haber yapıştır, 3 görüş tartışsın |
| ✨ **Kendi Sahneni Yarat** | İsim + kişilik + ses seç, kendi konseyini kur |

---

## ✨ Özellikler

- 🎤 **Bas-konuş** veya **eller serbest** mod — gerçek sesle konuş, farklı seslerle yanıt al
- 🎭 Konuşan AI ekranda öne çıkar (sinematik odak)
- 😂 Birbirlerine emoji tepkileri atarlar
- 🧠 **Kalıcı hafıza** — seni hatırlarlar
- ⚡ **Realtime mod** — gerçek zamanlı, sözü kesilebilen sohbet
- 📱 Masaüstüne uygulama gibi yüklenebilir (PWA)
- 🔁 Sahneleri dosya olarak paylaş / içe aktar

---

## 🛠️ Teknik

Saf HTML/CSS/JS — framework yok, build yok. OpenAI Chat Completions (streaming), TTS ve Realtime API kullanır. Yerel `serve.ps1` ile `localhost` üzerinden çalışır (mikrofon izni kalıcı olsun diye).

---

## 📄 Lisans

Kişisel ve eğitim amaçlı kullanım içindir. OpenAI API kullanımının maliyeti kullanıcıya aittir.

🎬 İyi sahneler!
