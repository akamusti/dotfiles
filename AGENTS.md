# Depo ve push düzeni

Bu talimatlar bu deponun tamamı için geçerlidir.

- Ana depo GitHub'dır: `git@github.com:akamusti/dotfiles.git`.
- Tangled yedektir: `git@tangled.org:akamusti.tngl.sh/dotfiles`.
- Ana dal `main`'dir. `origin` GitHub'dan fetch yapar.
- Kullanıcı push istediğinde değişiklikleri hem GitHub'a hem Tangled'a
  gönder. Yalnızca GitHub'a gönderilmiş olması işi tamamlamaz.
- Push öncesinde `git remote -v` ve `git remote get-url --push --all origin`
  ile hedefleri kontrol et. Bu yerel kopyada `origin` iki push URL'si
  içerir; `git push origin main` ikisini de günceller.
- Git remote ayarları klonlama ile taşınmaz. Yeni klonda çift push ayarı
  yoksa README'deki "GitHub ve Tangled yedeği" bölümünü uygula.
  Mevcut farklı remote ayarlarını değiştirmeden önce incele.
- Her iki push sonucunu ayrı kontrol et. Biri başarısızsa bunu bildir;
  iki depoya da gönderildiğini söyleme. Geçmişi zorla ezme; uzak depoda
  farklı commit'ler varsa önce incele.

Bu dosya tek başına commit veya push yetkisi vermez; kullanıcının mevcut
isteğinin kapsamına göre hareket et.
