# SunoClaude 🎵

A comprehensive AI-powered songwriting system built on Claude Code's specialized agents, designed to create original songs, analyze emotional impact, and assemble cohesive albums.

## Overview

SunoClaude leverages six specialized Claude Code agents to create a complete songwriting workflow:

1. **lyrical-style-analyzer** - Analyzes existing lyrics to extract stylistic patterns
2. **song-generator** - Creates original songs based on style specifications
3. **song-rating-analyst** - Evaluates songs based on lyrical and thematic qualities
4. **song-emotional-analyzer** - Analyzes emotional content and psychological impact
5. **song-evolution-strategist** - Provides strategic recommendations for future songs
6. **album-assembly-curator** - Assembles songs into cohesive albums with musical styles

## Getting Started

### Step 1: Create Your Lyrical Style Guide

You have two options for creating your `lyrical-style.yaml`:

#### Option A: Manual Creation
Create a `lyrical-style.yaml` file in the root directory with your desired style specifications:

```yaml
genre: indie-folk
themes:
  - nature and solitude
  - urban alienation
  - nostalgic memories
mood: melancholic yet hopeful
rhyme_patterns: ABAB, AABB, internal rhymes
vocabulary: poetic, metaphorical, accessible
structure:
  verse_count: 2-3
  chorus_repetitions: 2-3
  includes_bridge: sometimes
```

#### Option B: Style Analysis
If you have existing lyrics you want to emulate:

1. Place your lyrics files (.txt or .md) in a folder
2. Use Claude Code with the lyrical-style-analyzer agent:
```
"Analyze the lyrics in source-material/ folder and create a style guide"
```

This will generate a comprehensive `lyrical-style.yaml` based on the analyzed patterns.

### Step 2: Generate Songs

Once you have your `lyrical-style.yaml`, generate songs using the song-generator agent:

```
"Create 5 indie folk songs about urban isolation using my style guide"
```

Songs will be saved as markdown files in the `songs/` directory.

### Step 3: Analyze and Rate Songs

#### Rate Song Quality
Use the song-rating-analyst to evaluate your songs:
```
"Rate all songs in the songs/ directory"
```

This creates `.rating` files with detailed scoring across multiple dimensions.

#### Analyze Emotional Content
Use the song-emotional-analyzer for psychological impact analysis:
```
"Analyze the emotional content of my songs"
```

This creates `.emotion` files with hormonal response predictions and emotional profiles.

### Step 4: Strategic Evolution

After creating and reviewing several songs, use the song-evolution-strategist:
```
"Analyze my songs and reviews to suggest what I should create next"
```

This provides strategic recommendations for your next five songs based on what worked best.

### Step 5: Album Assembly

When you're ready to create an album, use the album-assembly-curator:
```
"Assemble the best songs into an album"
```

This agent will:
1. Select the highest-rated songs
2. Create a cohesive track order
3. Develop a unified musical style (`musical-style.yaml`)
4. Generate compressed per-song styles for Suno AI
5. Create album documentation

## File Structure

```
SunoClaude/
├── lyrical-style.yaml          # Your style specifications
├── songs/                      # Generated songs
│   ├── song_name.md           # Song lyrics
│   ├── song_name.md.rating    # Quality analysis
│   └── song_name.emotion      # Emotional analysis
├── [Album_Name]/              # Assembled album
│   ├── README.md              # Album description
│   ├── musical-style.yaml     # Full musical style
│   ├── song-name.yaml         # Compressed per-song styles
│   └── *.md                   # Selected songs
└── source-material/           # Optional: lyrics for analysis

```

## Workflow Examples

### Complete Album Creation Workflow

```bash
# 1. Analyze existing lyrics to create style
"Analyze Pink Floyd and Radiohead lyrics in source-material/"

# 2. Generate songs based on extracted style
"Create 10 songs about digital consciousness using the style guide"

# 3. Rate all songs
"Rate all songs in songs/ directory"

# 4. Analyze emotional content
"Analyze emotional content of all songs"

# 5. Get strategic recommendations
"Based on the songs and reviews, what should I create next?"

# 6. Generate additional songs based on recommendations
"Create the 5 recommended songs"

# 7. Assemble the album
"Assemble the best songs into an album called 'Digital Dreams'"
```

### Quick Song Generation

```bash
# Direct generation with manual style
"Create 3 upbeat pop songs about summer love"

# Generation from existing style
"Generate 5 more songs using my lyrical-style.yaml"
```

## Tips for Best Results

1. **Style Specificity**: The more detailed your `lyrical-style.yaml`, the better the generated songs will match your vision.

2. **Iterative Refinement**: Use the rating and emotional analysis to identify what works, then refine your style guide accordingly.

3. **Theme Consistency**: When creating an album, maintain thematic consistency across songs for better cohesion.

4. **Strategic Evolution**: Pay attention to the song-evolution-strategist recommendations to continuously improve your songwriting.

5. **Emotional Balance**: Use the emotional analyzer to ensure your album has appropriate emotional variety and progression.

## Advanced Features

- **Compressed Styles**: Album assembly automatically creates Suno AI-compatible compressed style files (<900 chars) for each song
- **Multi-dimensional Rating**: Songs are evaluated across 7+ dimensions including lyrical depth, emotional resonance, and technical craft
- **Hormonal Response Prediction**: Emotional analysis includes predicted physiological responses (dopamine, serotonin, etc.)
- **Strategic Planning**: Evolution analysis identifies successful patterns and suggests new creative directions

## Requirements

- Claude Code (claude.ai/code) with agent support
- No additional dependencies required

## Support

For issues or feature requests, please refer to the Claude Code documentation at https://docs.anthropic.com/en/docs/claude-code
