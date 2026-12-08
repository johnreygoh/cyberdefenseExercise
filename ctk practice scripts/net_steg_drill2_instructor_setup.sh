mkdir -p ~/stego_wireshark_drill/lsb_lab && cd ~/stego_wireshark_drill/lsb_lab

python3 - << 'EOF'
from PIL import Image
import base64

# 1. Encode the flag and append a null-byte delimiter so CyberChef output stays clean
flag = b"TRON{lsb_p1x3l_w4lk3r_2026}"
payload = base64.b64encode(flag) + b"\x00\x00\x00\x00"
bits = "".join(f"{byte:08b}" for byte in payload)

# 2. Create a 120x120 solid blue-gray carrier image (43,200 RGB subpixels available)
img = Image.new("RGB", (120, 120), color=(42, 78, 110))
pixels = list(img.getdata())

new_pixels = []
bit_idx = 0
for r, g, b in pixels:
    channels = [r, g, b]
    for i in range(3):
        if bit_idx < len(bits):
            channels[i] = (channels[i] & ~1) | int(bits[bit_idx])
            bit_idx += 1
    new_pixels.append(tuple(channels))

img.putdata(new_pixels)
img.save("/media/sf_TRON_Labs/satellite_grid.png")
print("Generated /media/sf_TRON_Labs/satellite_grid.png successfully.")
EOF
