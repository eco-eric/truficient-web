# Truficient HVAC social video end cards

Working standard based on the website. A separate brand manual has not been supplied.

## Produce a master

Run from the repository root with Bash, FFmpeg with libx264 and drawtext, and Inter Bold installed. Set INTER_BOLD to an absolute TTF path to skip fontconfig.

```sh
bash scripts/social-end-card.sh vertical estimate estimate.mp4
bash scripts/social-end-card.sh square service service.mp4
bash scripts/social-end-card.sh wide education education.mp4
```

Each combination produces a silent four-second H.264 file at 30 fps. Use vertical (1080 × 1920), square (1080 × 1080), or wide (1920 × 1080). Choose a fresh output name each time.

## Editorial standard

- Cut from the last project shot to the full card on a beat. Keep the existing soundtrack underneath and resolve it by the last frame.
- Hold the card for 120 frames. Keep captions and manufacturer branding in the preceding footage.
- Use the full-color HVAC mark on white. Preserve its proportions and allow clear space. The crop in the renderer removes padding from the current WebP. Inspect the mark again if that file changes.
- Use Inter Bold, slate blue #435363 and gold #FFB547 from the website design system. Keep the action white, its destination gold and the service area and license visible.
- Use one action. For estimate and service, confirm 214-238-4349 is the correct campaign line. For education, send viewers to Truficient.com.
- For a single-zone Mitsubishi estimate, pair the video with https://truficient.com/mini-split-estimate#estimate-form in the post when links are supported. Avoid instant price promises.
- Before publishing, check the platform preview for obscured text, confirm the license against the current company record, and verify permission to show the job footage.

## Sources

See src/assets/truficient-logo.webp, src/index.css, tailwind.config.ts, src/pages/estimates/MiniSplitEstimate.tsx and src/components/layout/Footer.tsx. The card layout and timing are creative choices. This generator runs independently of the public site.
