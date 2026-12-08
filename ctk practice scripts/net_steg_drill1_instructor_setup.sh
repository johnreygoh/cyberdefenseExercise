mkdir -p ~/stego_wireshark_drill && cd ~/stego_wireshark_drill

# 1. Create the encoded flag file
echo "TRON{w1r3sh4rk_t0_st3g0_ch41n_2026}" | base64 > mission_coords.txt

# 2. Pack it into a password-protected ZIP using a rockyou.txt-friendly password
zip -P "manila2026" secret_orders.zip mission_coords.txt

# 3. Create a valid 1x1 PNG carrier, add an EXIF hint, and append the ZIP archive
printf '\x89PNG\r\n\x1a\n\x00\x00\x00\rIHDR\x00\x00\x00\x01\x00\x00\x00\x01\x08\x06\x00\x00\x00\x1f\x15\xc4\x89\x00\x00\x00\nIDATx\x9cc\x00\x01\x00\x00\x05\x00\x01\r\n-\xb4\x00\x00\x00\x00IEND\xaeB`\x82' > base.png
exiftool -Comment="Archive key format: lowercase city + current year" -overwrite_original base.png
cat base.png secret_orders.zip > map_overlay.png
rm mission_coords.txt secret_orders.zip base.png
