import requests
import os

def test_raiden_shogun_tts():
    # Define the local API endpoint
    api_url = "http://127.0.0.1:9880/tts"

    # Construct the payload dictionary
    # We only include the essential parameters needed for inference
    payload = {
        "text": "這是一場漫長的戰役，但我們終於成功啟動了語音系統。準備好進行下一步了嗎？",
        "text_lang": "zh",

        # Reference audio settings (The Voice Clone Source)
        "ref_audio_path": "refer.wav",
        "prompt_text": "無須行禮，此身雖然尊貴殊勝。",
        "prompt_lang": "zh",

        # Generation settings
        "text_split_method": "cut5",
        "media_type": "wav",
        "streaming_mode": False
    }

    print("Sending synthesis request to the API...")

    # Send the POST request to the API
    try:
        response = requests.post(api_url, json=payload)

        # Check if the request was successful
        if response.status_code == 200:
            # Save the binary audio content to a file
            output_file = "output_shogun.wav"
            with open(output_file, "wb") as f:
                f.write(response.content)
            print(f"Success! Audio saved as {output_file}")
        else:
            print(f"Failed to generate audio. Status code: {response.status_code}")
            print(f"Error details: {response.text}")

    except requests.exceptions.RequestException as e:
        print(f"Connection error: {e}")

if __name__ == "__main__":
    test_raiden_shogun_tts()
