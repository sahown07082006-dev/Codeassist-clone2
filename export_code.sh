#!/bin/bash
OUTPUT="reference_analysis.txt"
echo "=== CODEASSIST REFERENCE FILES FOR AD/REWARD ANALYSIS ===" > "$OUTPUT"

# যে ফাইলগুলো অ্যাড ম্যানেজমেন্ট এবং এআই টোকেন/রিওয়ার্ড লিমিট কন্ট্রোল করে
FILES=(
  "app/ide-android/src/main/kotlin/dev/ide/android/MainActivity.kt"
  "app/ide-android/src/main/kotlin/dev/ide/android/AndroidAdHost.kt"
  "app/ide-android/src/main/kotlin/dev/ide/android/BannerAds.kt"
  "app/ide-android/src/main/kotlin/dev/ide/android/FullScreenAdGate.kt"
  "app/ide-ui-components/src/commonMain/kotlin/dev/ide/ui/ads/AdController.kt"
  "app/ide-ui-components/src/commonMain/kotlin/dev/ide/ui/ads/BuildInterstitial.kt"
  "app/ide-ui-components/src/commonMain/kotlin/dev/ide/ui/components/AdSlot.kt"
  "services/agent-ui/src/commonMain/kotlin/dev/ide/agent/ui/FreeAi.kt"
  "services/agent-ui/src/commonMain/kotlin/dev/ide/agent/ui/FreeAiUsage.kt"
  "services/agent-impl/src/main/kotlin/dev/ide/agent/impl/CodeAssistFreeProvider.kt"
)

for file in "${FILES[@]}"; do
  if [ -f "$file" ]; then
    echo "====================================================" >> "$OUTPUT"
    echo "FILE: $file" >> "$OUTPUT"
    echo "====================================================" >> "$OUTPUT"
    cat "$file" >> "$OUTPUT"
    echo -e "\n\n" >> "$OUTPUT"
    echo "Added: $file"
  else
    echo "Skipped (Not Found): $file"
  fi
done

echo "Done! All target files exported to $OUTPUT"
