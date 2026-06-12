import tensorflow as tf

# -----------------------------
# 1. Load MNIST dataset
# -----------------------------
(x_train, y_train), (x_test, y_test) = tf.keras.datasets.mnist.load_data()

# -----------------------------
# 2. Select image index
# -----------------------------
index = 660  # 🔁 change this to test different digits

img = x_test[index]
label = y_test[index]

print("Selected Digit Label:", label)

# -----------------------------
# 3. Convert to integer (0–255)
# -----------------------------
img = img.astype(int)

# -----------------------------
# 4. Convert to Q8.8 format
# -----------------------------
img_fixed = img << 8   # multiply by 256

# -----------------------------
# 5. Flatten (28x28 → 784)
# -----------------------------
img_flat = img_fixed.flatten()

# -----------------------------
# 6. Save to file (HEX format)
# -----------------------------
file_path = "mnist_image.txt"   # file will be created in current folder

with open(file_path, "w") as f:
    for val in img_flat:
        f.write(f"{val & 0xFFFF:04x}\n")

# -----------------------------
# 7. Confirmation
# -----------------------------
print("File generated:", file_path)
print("First 10 values:")
for i in range(10):
    print(f"{img_flat[i]:04x}")