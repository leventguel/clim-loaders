from Cryptodome.Cipher import AES
key = bytes.fromhex("77be63708971c4e240d1cb79e8d77feb")
plaintext = bytes.fromhex("e0e00f19fed7ba0136a797f300000001")

cipher = AES.new(key, AES.MODE_ECB)
print(cipher.encrypt(plaintext).hex())
