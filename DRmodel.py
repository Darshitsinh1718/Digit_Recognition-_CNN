import tensorflow as tf
import numpy as np

# 1. Load Dataset
(x_train, y_train), (x_test, y_test) = tf.keras.datasets.mnist.load_data()

# 2. Normalize
x_train = x_train / 255.0
x_test = x_test / 255.0

# 3. Reshape for CNN
x_train = x_train.reshape(-1, 28, 28, 1)
x_test = x_test.reshape(-1, 28, 28, 1)

model = tf.keras.models.Sequential([
    tf.keras.layers.Conv2D(1, (3,3), activation='relu', input_shape=(28,28,1)),
    tf.keras.layers.MaxPooling2D((2,2)),
    tf.keras.layers.Flatten(),
    tf.keras.layers.Dense(10)   # ❗ NO softmax
])


model.compile(
    optimizer='adam',
    loss=tf.keras.losses.SparseCategoricalCrossentropy(from_logits=True),
    metrics=['accuracy']
)

model.fit(x_train, y_train, epochs=3)

model.evaluate(x_test, y_test)

weights = model.get_weights()

def float_to_fixed(x, scale=256):
    return np.round(x * scale).astype(int)
fixed_weights = [float_to_fixed(w) for w in weights]

# 10. Export to Verilog format
def export_to_verilog(arr, name):
    flat = arr.flatten()
    print(f"\n// {name}")
    for i, val in enumerate(flat):
        print(f"{name}[{i}] = 16'sd{val};")


# Conv weights and bias
export_to_verilog(fixed_weights[0], "conv_w")
export_to_verilog(fixed_weights[1], "conv_b")

# Dense weights and bias
export_to_verilog(fixed_weights[2], "fc_w")
export_to_verilog(fixed_weights[3], "fc_b")


import numpy as np

weights = model.get_weights()

# Function: float → fixed (Q8.8)
def to_fixed(arr, scale=256):
    return np.round(arr * scale).astype(int)

# Save as hex file
def save_hex(arr, filename):
    arr = arr.flatten()
    with open(filename, "w") as f:
        for val in arr:
            val = int(val) & 0xFFFF  # 16-bit signed
            f.write(f"{val:04x}\n")

# Convert all weights
conv_w = to_fixed(weights[0])
conv_b = to_fixed(weights[1])
fc_w   = to_fixed(weights[2])
fc_b   = to_fixed(weights[3])

# Save files
save_hex(conv_w, "conv_w.txt")
save_hex(conv_b, "conv_b.txt")
save_hex(fc_w,   "fc_w.txt")
save_hex(fc_b,   "fc_b.txt")

print("Weights exported successfully!")

