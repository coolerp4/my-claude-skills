# My Claude Skills

Claude üçün yazdığım skill-lər.

| Skill | Nə edir | Yüklə |
|---|---|---|
| [azerbaijani-tech-blog-writer](skills/azerbaijani-tech-blog-writer/SKILL.md) | Azərbaycan dilində texnologiya məqalələri yazır və redaktə edir: qısa, konkret, yüngül developer yumoru ilə | [ZIP](dist/azerbaijani-tech-blog-writer.zip) |

## Quraşdırma

**claude.ai:** cədvəldən ZIP-i endirin, sonra Customize > Skills > + > Upload a skill bölməsində yükləyin.

**Claude Code:** skill qovluğunu `~/.claude/skills/` içinə kopyalayın. PowerShell-də, repo qovluğunda:

```powershell
New-Item -ItemType Directory -Force "$HOME\.claude\skills" | Out-Null
Copy-Item -Recurse -Force skills\azerbaijani-tech-blog-writer "$HOME\.claude\skills\"
```

Sonra `/azerbaijani-tech-blog-writer` yazıb çağırın. Uyğun sorğularda Claude onu özü də işə sala bilər.

## Yeni skill əlavə etmək

1. `skills/<skill-adı>/SKILL.md` yaradın. Fayldakı `name` qovluğun adı ilə eyni olmalıdır.
2. `description`-da skill-in nə etdiyini və nə vaxt işə düşməli olduğunu yazın.
3. ZIP-ləri yığın: `powershell -ExecutionPolicy Bypass -File build.ps1`
4. Yuxarıdakı cədvələ bir sətir əlavə edin və commit edin.
