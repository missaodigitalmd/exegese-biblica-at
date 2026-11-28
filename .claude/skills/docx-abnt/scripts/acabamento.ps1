param([string]$In, [string]$Out, [string]$Pdf)
$ErrorActionPreference = 'Stop'
$w = New-Object -ComObject Word.Application
$w.Visible = $false
$w.DisplayAlerts = 0
try {
$d = $w.Documents.Open($In)
Write-Host 'aberto'
function cm($x) { return $w.CentimetersToPoints($x) }

# página e idioma
foreach ($s in $d.Sections) {
  $p = $s.PageSetup
  $p.PaperSize = 7  # A4
  $p.TopMargin = (cm 3); $p.LeftMargin = (cm 3); $p.BottomMargin = (cm 2); $p.RightMargin = (cm 2)
  $p.HeaderDistance = (cm 2)
}
$d.Content.LanguageID = 1046
foreach ($sr in $d.StoryRanges) { try { $sr.LanguageID = 1046 } catch {} }  # notas de rodapé e cabeçalhos também em pt-BR

function St($name) { try { $k = $name; return $d.Styles.Item([ref]$k) } catch { return $null } }
function Fmt($name, $size, $bold, $ital, $align, $indent, $rule, $before, $after) {
  $s = St $name; if (-not $s) { Write-Host "sem estilo $name"; return }
  $s.Font.Name = 'Times New Roman'; $s.Font.Size = [single]$size; $s.Font.Bold = [int]$bold; $s.Font.Italic = [int]$ital
  $s.Font.Color = 0
  $f = $s.ParagraphFormat
  $f.Alignment = [int]$align; $f.FirstLineIndent = [single]$indent; $f.LeftIndent = [single]0
  $f.LineSpacingRule = [int]$rule; $f.SpaceBefore = [single]$before; $f.SpaceAfter = [single]$after
}
# 0 esq, 1 centro, 2 dir, 3 justif.; regra 0 simples, 1 um e meio
Fmt -1           12 0 0 3 0 1 0 0
Fmt -67        12 0 0 3 (cm 1.25) 1 0 0
Fmt 'First Paragraph'  12 0 0 3 (cm 1.25) 1 0 0
Fmt 'Compact'          12 0 0 3 0 1 0 0
Fmt -2        12 1 0 0 0 1 0 18
Fmt -3        12 1 0 0 0 1 18 18
Fmt -4        12 1 1 0 0 1 18 18
Fmt -5        12 0 1 0 0 1 18 18
Fmt -30    10 0 0 3 0 0 0 0
Fmt 'Legenda Quadro'   10 0 0 0 0 0 12 0
Fmt 'Fonte Quadro'     10 0 0 0 0 0 0 12
Fmt 'Referencia ABNT'  12 0 0 0 0 0 0 12
Fmt 'Capa Instituicao' 12 1 0 1 0 1 0 0
Fmt 'Capa Autor'       12 1 0 1 0 1 150 0
Fmt 'Capa Titulo'      12 1 0 1 0 1 170 0
Fmt 'Capa Local'       12 1 0 1 0 1 220 0
Fmt 'Capa Ano'         12 1 0 1 0 1 0 0
Fmt 'Rosto Autor'      12 1 0 1 0 1 0 0
Fmt 'Rosto Titulo'     12 1 0 1 0 1 180 0
Fmt 'Natureza'         12 0 0 3 0 0 40 0
Fmt 'Titulo Sumario'   12 1 0 1 0 1 0 18
if (-not $env:DOCX_SEM_QUEBRA) { (St -2).ParagraphFormat.PageBreakBefore = $true }  # secoes_sem_quebra no JSON: trabalho curto, seções correm em sequência
foreach ($n in -2,-3,-4,-5) { (St $n).ParagraphFormat.KeepWithNext = $true }
$lq = St 'Legenda Quadro'; if ($lq) { $lq.ParagraphFormat.KeepWithNext = $true }  # o estilo só existe se o trabalho tem quadro
(St 'Natureza').ParagraphFormat.LeftIndent = (cm 8)
(St 'Natureza').ParagraphFormat.SpaceAfter = 6
foreach ($n in -20,-21,-22,-23) { $s = St $n; if ($s) { $s.Font.Name='Times New Roman'; $s.Font.Size=[single]12; $s.ParagraphFormat.LineSpacingRule=[int]0; $s.ParagraphFormat.SpaceAfter=[single]0; $s.ParagraphFormat.SpaceBefore=[single]0; $s.ParagraphFormat.LeftIndent=[single]0; $s.ParagraphFormat.FirstLineIndent=[single]0 } }  # NBR 6027: indicativos alinhados à esquerda, sem recuo por nível
$t1 = St -20; if ($t1) { $t1.Font.Bold = $true }
(St -21).Font.Bold = [int]1
(St -22).Font.Bold = [int]1; (St -22).Font.Italic = [int]1
(St -23).Font.Italic = [int]1

# REFERÊNCIAS centralizado
$r = $d.Content; $f = $r.Find; $f.ClearFormatting(); $f.Style = $d.Styles.Item([ref](-2))
if ($f.Execute('REFERÊNCIAS')) { $r.ParagraphFormat.Alignment = 1 } else { Write-Host 'REFERENCIAS nao achado' }
Write-Host 'estilos ok'

# quadros
foreach ($tb in $d.Tables) {
  $tb.PreferredWidthType = 2; $tb.PreferredWidth = 100
  $tb.AutoFitBehavior(2)
  $tb.Borders.Enable = 1
  $tb.Rows.Item(1).HeadingFormat = -1
  $r = $tb.Range
  $r.Font.Size = 10; $r.Font.Name = 'Times New Roman'
  $r.ParagraphFormat.LineSpacingRule = 0; $r.ParagraphFormat.FirstLineIndent = 0
  $r.ParagraphFormat.SpaceBefore = 0; $r.ParagraphFormat.SpaceAfter = 0
  $r.ParagraphFormat.Alignment = 0
  $tb.Rows.Item(1).Range.ParagraphFormat.KeepWithNext = $true  # cabeçalho não fica sozinho no pé da página
  $tb.Rows.Item(1).AllowBreakAcrossPages = 0
}

function Find-Marker($txt) {
  $r = $d.Content; $f = $r.Find; $f.ClearFormatting()
  if ($f.Execute($txt)) { return $r } else { throw "marcador $txt não achado" }
}
(St 'Rosto Autor').ParagraphFormat.PageBreakBefore = $true
$ts = St 'Titulo Sumario'; if ($ts) { $ts.ParagraphFormat.PageBreakBefore = $true }  # sem sumário, o estilo não existe
# sumário
$r = $d.Content; $f = $r.Find; $f.ClearFormatting()
if ($f.Execute('[[SUMARIO]]')) { $r.Text = ''; $d.TablesOfContents.Add($r, $true, 1, 4) | Out-Null }
# quebra de seção antes do texto
$r = Find-Marker '[[QUEBRA_SECAO]]'; $r.Text = ''; $r.InsertBreak(3)
# numeração: só na seção do texto, canto superior direito
$s2 = $d.Sections.Item(2)
$h2 = $s2.Headers.Item(1)
$h2.LinkToPrevious = $false
$s1 = $d.Sections.Item(1)
$s1.Headers.Item(1).Range.Text = ''
$s1.Footers.Item(1).Range.Text = ''
$h2.Range.Text = ''
$h2.Range.Fields.Add($h2.Range, 33) | Out-Null
$h2.Range.ParagraphFormat.Alignment = 2
$h2.Range.Font.Size = 10; $h2.Range.Font.Name = 'Times New Roman'
$d.Repaginate()
$fimPre = $s1.Range.Information(3)
$h2.PageNumbers.RestartNumberingAtSection = $true
$h2.PageNumbers.StartingNumber = $fimPre - 1
if ($d.TablesOfContents.Count -gt 0) { $d.TablesOfContents.Item(1).Update() }
$d.Repaginate()
$total = $d.ComputeStatistics(2)
Write-Host "paginas fisicas: $total | fim dos pre-textuais na pagina fisica: $fimPre | primeira pagina do texto numerada: $fimPre"
$o=[ref]$Out; $fo=[ref]16; $d.SaveAs2($o, $fo)
if ($Pdf) { $o=[ref]$Pdf; $fp=[ref]17; $d.SaveAs2($o, $fp) }
$n=[ref]0; $d.Close($n)
} catch { Write-Host "ERRO linha $($_.InvocationInfo.ScriptLineNumber): $($_.Exception.Message)"; Write-Host $_.InvocationInfo.Line; throw } finally { $n=[ref]0; try { foreach ($x in @($w.Documents)) { $x.Close($n) } } catch {}; $w.Quit($n) }
