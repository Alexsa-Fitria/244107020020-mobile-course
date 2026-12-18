# Risk Register — Minggu 15

| ID | Risiko | Likelihood | Impact | Mitigasi | Status | Keputusan |
|---|---|---|---|---|---|---|
| R-01 | Token bocor via storage tidak aman | Rendah | Tinggi | Secure storage + abstraksi + test | Ditangani | Terima sisa rendah |
| R-02 | MITM cleartext | Sedang | Tinggi | Cleartext dilarang + network config | Ditangani | — |
| R-03 | Backup data | Sedang | Sedang | allowBackup=false | Ditangani | — |
| R-04 | MITM CA palsu | Sedang | Tinggi | badCertificateCallback=false, pinning belum | Sebagian | Terima sisa; jadwalkan pinning |
| R-05 | API key AI di URL | Sedang | Tinggi | Rencana header + uji ulang | Terbuka | Terima sementara build internal |
| R-06 | Password mock | Rendah | Rendah | Hapus sebelum rilis nyata | Diterima (mock) | Terima karena mock |
| R-07 | Rilis tanpa obfuscation | Sedang | Sedang | Obfuscate + split-debug-info | Rencana | Terima untuk build internal |
