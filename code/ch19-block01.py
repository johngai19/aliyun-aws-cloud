# 信封加密的流程示意，以 AWS KMS 与本地 AES 加密组合为例
# 以下代码为示意结构，密钥与数据均使用占位符，未在真实账号中执行
import boto3
from cryptography.hazmat.primitives.ciphers.aead import AESGCM

kms = boto3.client("kms", region_name="<region>")
response = kms.generate_data_key(KeyId="alias/<key-alias>", KeySpec="AES_256")
plaintext_key = response["Plaintext"]
encrypted_key = response["CiphertextBlob"]

aesgcm = AESGCM(plaintext_key)
nonce = b"<12-byte-nonce>"
ciphertext = aesgcm.encrypt(nonce, b"<business-data>", None)
# 存储 ciphertext、nonce 与 encrypted_key，丢弃 plaintext_key
del plaintext_key
