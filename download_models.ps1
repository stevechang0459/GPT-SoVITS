# 請在 PowerShell 中執行以下區塊
$models = @(
    @{url="https://huggingface.co/lj1995/GPT-SoVITS/resolve/main/gsv-v4-pretrained/s2Gv4.pth"; path="GPT_SoVITS\pretrained_models\gsv-v4-pretrained\s2Gv4.pth"},
    @{url="https://huggingface.co/lj1995/GPT-SoVITS/resolve/main/gsv-v4-pretrained/vocoder.pth"; path="GPT_SoVITS\pretrained_models\gsv-v4-pretrained\vocoder.pth"},
    @{url="https://huggingface.co/lj1995/GPT-SoVITS/resolve/main/chinese-roberta-wwm-ext-large/config.json"; path="GPT_SoVITS\pretrained_models\chinese-roberta-wwm-ext-large\config.json"},
    @{url="https://huggingface.co/lj1995/GPT-SoVITS/resolve/main/chinese-roberta-wwm-ext-large/tokenizer.json"; path="GPT_SoVITS\pretrained_models\chinese-roberta-wwm-ext-large\tokenizer.json"},
    @{url="https://huggingface.co/lj1995/GPT-SoVITS/resolve/main/chinese-roberta-wwm-ext-large/pytorch_model.bin"; path="GPT_SoVITS\pretrained_models\chinese-roberta-wwm-ext-large\pytorch_model.bin"},
    @{url="https://huggingface.co/lj1995/GPT-SoVITS/resolve/main/chinese-hubert-base/config.json"; path="GPT_SoVITS\pretrained_models\chinese-hubert-base\config.json"},
    @{url="https://huggingface.co/lj1995/GPT-SoVITS/resolve/main/chinese-hubert-base/preprocessor_config.json"; path="GPT_SoVITS\pretrained_models\chinese-hubert-base\preprocessor_config.json"},
    @{url="https://huggingface.co/lj1995/GPT-SoVITS/resolve/main/chinese-hubert-base/pytorch_model.bin"; path="GPT_SoVITS\pretrained_models\chinese-hubert-base\pytorch_model.bin"},
    @{url="https://dl.fbaipublicfiles.com/fasttext/supervised-models/lid.176.bin"; path="GPT_SoVITS\pretrained_models\fast_langdetect\lid.176.bin"},
    @{}
)

foreach ($model in $models) {
    if (-not $model.url) { continue }

    $dir = Split-Path $model.path
    if (!(Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force }
    Write-Host "Downloading: $($model.path)"
    Invoke-WebRequest -Uri $model.url -OutFile $model.path
}
