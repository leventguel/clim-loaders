from Cryptodome.Cipher import AES

key = bytes.fromhex("77be63708971c4e240d1cb79e8d77feb")
iv = bytes.fromhex("e0e00f19fed7ba0136a797f3")
aad = bytes.fromhex("7a43ec1d9c0a5a78a0b16533a6213cab")

cipher = AES.new(key, AES.MODE_GCM, nonce=iv)
cipher.update(aad)
ciphertext, tag = cipher.encrypt_and_digest(b"")

print("Tag:", tag.hex())
