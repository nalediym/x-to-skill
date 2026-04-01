#!/usr/bin/env bash
# Demo script for x-to-skill - called by VHS

demo_step() {
  echo "$1"
  sleep "$2"
}

case "$1" in
  head)
    head -14 ~/.claude/skills/x-to-skill/SKILL.md
    ;;
  ingest)
    echo "User > /x-to-skill [screenshot of Karpathy tweet]"
    echo ""
    echo "Phase 1: INGEST"
    echo "  Detected: image file (.png)"
    echo "  Reading via multimodal..."
    echo ""
    echo "  Extracted: LLMs can argue any direction convincingly."
    echo "  Source:    @karpathy, Mar 28 2026 (3.2M views)"
    ;;
  extract)
    echo "Phase 2: EXTRACT"
    echo ""
    echo "  Concept:   LLMs argue any direction — use this deliberately"
    echo "  Technique: Given your argument, steelman the opposite position"
    echo "  Domain:    writing / decision-making"
    echo "  Trigger:   before finalizing any persuasive argument"
    echo "  Source:    @karpathy tweet"
    echo ""
    echo "  Asking: This should become /devils-advocate. Sound right?"
    echo "  User >  yes"
    ;;
  survey)
    echo "Phase 3: SURVEY — launching 3 subagents in parallel"
    echo ""
    echo "  [A] existing skills...  [B] ~/Projects + gh repos...  [C] prior art..."
    echo ""
    echo "  A: No overlap in 40+ skills. Composes well with /research, /office-hours"
    echo "  B: crimson-veil, comms-coach, nawazi-os, world-models all benefit"
    echo "  C: Basic cursor rule exists — worth building something richer"
    ;;
  design)
    echo "Phase 4: DESIGN"
    echo ""
    echo "  Artifact: Skill (multi-step workflow detected)"
    echo ""
    echo "  ---"
    echo "  name: devils-advocate"
    echo "  description: |"
    echo "    Steelman the opposite of your argument. Takes your"
    echo "    position and builds the strongest case against it."
    echo "    Use when: writing persuasive content, making decisions."
    echo "  allowed-tools: [Read, Write, AskUserQuestion, WebSearch]"
    echo "  ---"
    ;;
  install)
    mkdir -p ~/.opencode/skills/devils-advocate
    echo "Phase 5: INSTALL"
    echo ""
    echo "  Writing SKILL.md..."
    echo "  Symlinking to ~/.claude/skills/devils-advocate"
    echo "  Registering in ~/.claude/CLAUDE.md"
    echo ""
    echo "  Installed:  /devils-advocate"
    echo "  Location:   ~/.claude/skills/devils-advocate/SKILL.md"
    echo "  Trigger:    before finalizing persuasive writing"
    echo "  Composes:   /research, /office-hours"
    echo "  Useful in:  crimson-veil, comms-coach, nawazi-os"
    rm -rf ~/.opencode/skills/devils-advocate
    ;;
esac
