#!/bin/bash

# 1. 檢查系統是否有 python3.8 (因為你原本指定 python=3.8)
# 如果另一台電腦預設的 python3 就是 3.8，可以直接用 python3
echo "開始建立虛擬環境 Firzen_env..."
python3 -m venv Firzen_env

# 2. 啟動剛剛建好的虛擬環境
echo "啟動虛擬環境..."
source Firzen_env/bin/activate

# 3. 更新 pip 到最新版，避免後續安裝報錯
echo "更新 pip..."
pip install --upgrade pip

# 4. 安裝你指定的 PyTorch 1.13.0 與 CUDA 11.7 版本
# 這是將你原本的 conda install 指令完美轉換成 pip 的語法
echo "正在安裝 PyTorch 與相關套件 (CUDA 11.7)..."
pip install torch==1.13.0+cu117 torchvision==0.14.0+cu117 torchaudio==0.13.0 --extra-index-url https://download.pytorch.org/whl/cu117

# 5. 安裝專案的其他需求套件
echo "正在安裝 requirements.txt 內的套件..."
pip install -r requirements.txt

echo "========================================="
echo "環境建置完成！"
echo "請輸入以下指令來啟動環境："
echo "source Firzen_env/bin/activate"
echo "========================================="