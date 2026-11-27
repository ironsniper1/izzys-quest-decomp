// Converters for Izzy's Quest for Olympic Gold asset formats (reverse engineered from IZZY.EXE).
// Compiled at runtime by Convert-IzzyAssets.ps1 (C# 5 / .NET Framework, System.Drawing).
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Imaging;
using System.IO;
using System.Runtime.InteropServices;
using System.Text;

public static class IzzyConvert
{
    // ---------- palette from an 8-bit BMP ----------
    public static Color[] LoadBmpPalette(string path)
    {
        byte[] b = File.ReadAllBytes(path);
        if (b.Length < 54 || b[0] != 'B' || b[1] != 'M') return null;
        int hdr = BitConverter.ToInt32(b, 14);
        int bpp = BitConverter.ToUInt16(b, 28);
        if (bpp != 8) return null;
        int used = BitConverter.ToInt32(b, 46); if (used == 0) used = 256;
        var pal = new Color[256];
        for (int i = 0; i < 256; i++)
        {
            int o = 14 + hdr + i * 4;
            pal[i] = i < used && o + 2 < b.Length ? Color.FromArgb(255, b[o + 2], b[o + 1], b[o]) : Color.Black;
        }
        return pal;
    }

    // ---------- MMP1 cel decode (FUN_1018_cfa8) ----------
    // Per row: b<0x80 -> b+1 literal pixels; 0x80<=b<0xFF -> (b-0x7E) copies of next byte; 0xFF -> end of row.
    // Pixel 0 = transparent. 0xF6..0xFE select background remap tables (shadow/highlight effects).
    public static byte[] DecodeMmp1(byte[] d, int pos, int end, int w, int h)
    {
        var px = new byte[w * h];
        for (int y = 0; y < h && pos < end; y++)
        {
            int x = 0;
            while (pos < end)
            {
                int c = d[pos++];
                if (c == 0xFF) break;
                if (c < 0x80)
                {
                    int n = c + 1;
                    for (int i = 0; i < n && pos < end; i++) { byte v = d[pos++]; if (x < w) px[y * w + x] = v; x++; }
                }
                else
                {
                    int n = c - 0x7E; byte v = pos < end ? d[pos++] : (byte)0;   // run of b-0x7E (sprite_DrawMMP1 uses scaleTable[b-0x7F] = (b-0x7E) px)
                    for (int i = 0; i < n; i++) { if (x < w) px[y * w + x] = v; x++; }
                }
            }
        }
        return px;
    }

    static void SaveIndexedPng(byte[] px, int w, int h, Color[] pal, string path, bool effectsAsShadow)
    {
        using (var bmp = new Bitmap(w, h, PixelFormat.Format32bppArgb))
        {
            var data = bmp.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb);
            var row = new int[w];
            for (int y = 0; y < h; y++)
            {
                for (int x = 0; x < w; x++)
                {
                    int v = px[y * w + x];
                    Color c;
                    if (v == 0) c = Color.FromArgb(0, 0, 0, 0);
                    else if (v >= 0xF6 && effectsAsShadow) c = Color.FromArgb(40 + (v - 0xF6) * 20, 0, 0, 0);
                    else c = pal[v];
                    row[x] = c.ToArgb();
                }
                Marshal.Copy(row, 0, data.Scan0 + y * data.Stride, w);
            }
            bmp.UnlockBits(data);
            bmp.Save(path, ImageFormat.Png);
        }
    }

    static string JsonArr(int[] a) { var sb = new StringBuilder("["); for (int i = 0; i < a.Length; i++) { if (i > 0) sb.Append(','); sb.Append(a[i]); } return sb.Append(']').ToString(); }

    // ---------- CELS (.ANI) pack (FUN_1018_82aa) ----------
    // "CELS" u32 len; name[16]; ...; u32 nCels@0x18, nSeq@0x1C, nDir@0x20, nFrames@0x24; tables from 0x28:
    //   u16 A[nSeq*nFrames]        (unknown / events)
    //   u16 delay[nSeq*nFrames]    (frame durations)
    //   u16 frame[nSeq*nFrames*nDir]  -> cel index, indexed ((dir*nSeq+seq)*nFrames+frame)
    //   u16 dx[nCels], dy[nCels], hotX[nCels], hotY[nCels], flags[nCels]
    //   u32 celOffset[nCels]       (from file start; cel 0 is the null cel)
    // each table padded to an even element count.
    public static string ConvertAni(string path, string outDir, Color[] pal, bool effectsAsShadow)
    {
        byte[] d = File.ReadAllBytes(path);
        if (d.Length < 0x28 || Encoding.ASCII.GetString(d, 0, 4) != "CELS") return "skip (no CELS)";
        int nCels = BitConverter.ToInt32(d, 0x18), nSeq = BitConverter.ToInt32(d, 0x1C);
        int nDir = BitConverter.ToInt32(d, 0x20), nFr = BitConverter.ToInt32(d, 0x24);
        string name = Encoding.ASCII.GetString(d, 8, 16).Split('\0')[0];
        Func<int, int> ev = n => (n & 1) != 0 ? n + 1 : n;
        int p = 0x28;
        Func<int, int[]> rd16 = n => { var a = new int[n]; for (int i = 0; i < n; i++) a[i] = BitConverter.ToInt16(d, p + 2 * i); p += 2 * ev(n); return a; };
        int l12 = nFr * nSeq, l16 = l12 * nDir;
        var tA = rd16(l12); var tDelay = rd16(l12); var tFrame = rd16(l16);
        var dx = rd16(nCels); var dy = rd16(nCels); var hx = rd16(nCels); var hy = rd16(nCels); var fl = rd16(nCels);
        var offs = new long[nCels];
        for (int i = 0; i < nCels; i++) offs[i] = BitConverter.ToUInt32(d, p + 4 * i);

        Directory.CreateDirectory(outDir);
        int ok = 0, other = 0;
        var cels = new List<string>();
        for (int i = 0; i < nCels; i++)
        {
            long o = offs[i];
            if (o == 0 || o + 40 > d.Length) { cels.Add("null"); continue; }
            int bi = (int)o;
            int w = BitConverter.ToInt32(d, bi + 4), h = BitConverter.ToInt32(d, bi + 8);
            string comp = Encoding.ASCII.GetString(d, bi + 16, 4);
            int size = BitConverter.ToInt32(d, bi + 20);
            int start = bi + BitConverter.ToInt32(d, bi);
            int end = Math.Min(d.Length, size > 0 ? start + size : (i + 1 < nCels && offs[i + 1] > o ? (int)offs[i + 1] : d.Length));
            byte[] px;
            if (comp == "MMP1") px = DecodeMmp1(d, start, end, w, h);
            else if (BitConverter.ToInt32(d, bi + 16) == 0)
            {   // uncompressed bottom-up DIB
                px = new byte[w * h]; int stride = (w + 3) & ~3;
                for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) { int s = start + (h - 1 - y) * stride + x; if (s < d.Length) px[y * w + x] = d[s]; }
            }
            else { other++; cels.Add(string.Format("{{\"i\":{0},\"compression\":\"{1}\"}}", i, comp)); continue; }
            if (w > 0 && h > 0 && w < 4096 && h < 4096)
            {
                SaveIndexedPng(px, w, h, pal, Path.Combine(outDir, string.Format("cel_{0:D3}.png", i)), effectsAsShadow);
                ok++;
            }
            cels.Add(string.Format("{{\"i\":{0},\"w\":{1},\"h\":{2},\"hotX\":{3},\"hotY\":{4},\"dx\":{5},\"dy\":{6},\"flags\":{7},\"comp\":\"{8}\"}}",
                i, w, h, hx[i], hy[i], dx[i], dy[i], fl[i], comp.Replace("\0", "")));
        }
        File.WriteAllText(Path.Combine(outDir, "anim.json"), string.Format(
            "{{\"name\":\"{0}\",\"nCels\":{1},\"nSeq\":{2},\"nDir\":{3},\"nFrames\":{4},\n\"tableA\":{5},\n\"delay\":{6},\n\"frame\":{7},\n\"cels\":[\n{8}\n]}}\n",
            name.Replace("\"", ""), nCels, nSeq, nDir, nFr, JsonArr(tA), JsonArr(tDelay), JsonArr(tFrame), string.Join(",\n", cels)));
        return string.Format("{0} cels ({1} decoded, {2} other)", nCels, ok, other);
    }

    // ---------- audio ----------
    public static void WriteWav(string path, byte[] pcm, int offset, int count, int channels, int rate)
    {
        using (var w = new BinaryWriter(File.Create(path)))
        {
            w.Write(Encoding.ASCII.GetBytes("RIFF")); w.Write(36 + count); w.Write(Encoding.ASCII.GetBytes("WAVEfmt "));
            w.Write(16); w.Write((short)1); w.Write((short)channels); w.Write(rate); w.Write(rate * channels);
            w.Write((short)channels); w.Write((short)8); w.Write(Encoding.ASCII.GetBytes("data")); w.Write(count);
            w.Write(pcm, offset, count);
        }
    }

    // Raw 8-bit .WAV assets: 8-byte zero preamble then unsigned 8-bit mono PCM.
    public static void ConvertRawWav(string src, string dst, int rate)
    {
        byte[] b = File.ReadAllBytes(src);
        int skip = b.Length >= 8 ? 8 : 0;
        WriteWav(dst, b, skip, b.Length - skip, 1, rate);
    }

    // Streamed audio: NAME.000 starts "MONO"/"STER" + u32 payload; NAME.001.. continue the stream.
    public static string ConvertStream(string[] partsInOrder, string dst, int rate)
    {
        var ms = new MemoryStream(); int ch = 1;
        for (int i = 0; i < partsInOrder.Length; i++)
        {
            byte[] b = File.ReadAllBytes(partsInOrder[i]);
            int skip = 0;
            if (b.Length >= 8)
            {
                string tag = Encoding.ASCII.GetString(b, 0, 4);
                if (tag == "MONO") { ch = 1; skip = 8; } else if (tag == "STER") { ch = 2; skip = 8; }
            }
            ms.Write(b, skip, b.Length - skip);
        }
        byte[] all = ms.ToArray();
        WriteWav(dst, all, 0, all.Length, ch, rate);
        return string.Format("{0} parts, {1} ch, {2:F1}s", partsInOrder.Length, ch, all.Length / (double)(rate * ch));
    }

    // ---------- VET compiled node script (reader FUN_1018_2e58) ----------
    // u16 version; u16 nNodes; u16 nVars?
    // node: cstr name; u16 f6, f8, nArr(+10); u16 type(+4); if nArr>0: u16 arr[nArr]
    //   if type==1: cstr desc; code cond; code body; cstr s1; cstr s2; u16 a14, a16, a1a, a18
    // code: u16 len; byte[len] expression tokens
    public static int[] VetOperandSizes = BuildVetOperandSizes();
    static int[] BuildVetOperandSizes()
    {
        var s = new int[256];
        s[0x81] = 2; s[0x83] = 2; s[0x84] = 2; s[0x86] = 2; s[0x87] = 2; s[0x89] = 2;
        return s;
    }
    // bits: 1 expr, 2 label target, 4 conditional (IF/ON/WHEN/WHILE), 8 negated (UNTIL), 0x10 GOTO, 0x20 GOSUB,
    //       0x40 RETURN, 0x80 LOOP, 0x100 INITIALIZE
    static string StmtKind(int k)
    {
        var s = new StringBuilder();
        if ((k & 4) != 0) s.Append((k & 8) != 0 ? "UNTIL " : "IF ");
        if ((k & 0x100) != 0) s.Append("INITIALIZE ");
        if ((k & 0x80) != 0) s.Append("LOOP ");
        if ((k & 0x40) != 0) s.Append("RETURN ");
        if ((k & 0x20) != 0) s.Append("GOSUB ");
        if ((k & 0x10) != 0) s.Append("GOTO ");
        if ((k & ~0x1FF) != 0 || k == 0) s.AppendFormat("<{0}> ", k);
        return s.ToString();
    }
    public static string[] VetNames = new string[0];
    static string NodeName(int i) { return i >= 0 && i < VetNames.Length ? VetNames[i] : "#" + i; }

    static string ReadCStr(byte[] b, ref int p)
    {
        int q = p; while (q < b.Length && b[q] != 0) q++;
        string r = Encoding.GetEncoding(1252).GetString(b, p, q - p); p = Math.Min(b.Length, q + 1); return r;
    }

    public static string DisasmVetCode(byte[] b, int p, int len, out bool clean)
    {
        var sb = new StringBuilder(); int end = p + len; clean = true;
        while (p < end)
        {
            int op = b[p++]; int n = VetOperandSizes[op];
            if (op < 0x80) { clean = false; }
            if (n == 2 && p + 1 < b.Length)
            {
                int a = b[p], c = b[p + 1], v = BitConverter.ToInt16(b, p);
                switch (op)
                {
                    case 0x81: sb.Append(StmtKind(v)); break;                    // statement kind flags (parser FUN_1010_e5c2)
                    case 0x83: sb.Append(NodeName(v)).Append(' '); break;         // variable (node) reference
                    case 0x84: sb.Append(v).Append(' '); break;                  // integer literal
                    case 0x86: sb.Append('@').Append(NodeName(v)).Append(' '); break; // node (label) reference
                    case 0x87:                                                    // operator: char|0x80, 0x80=binary 0x81=assign
                        {
                            // vet_ReadOperator (1018:3cd0), confirmed from vet_EvalExpression / vet_ExecStatement:
                            //   bit0 = assign (statement) / "or-equal" (expression), bit1 = negate right-hand side,
                            //   bit2 = statement targets the variable's jitter (random range) instead of its value.
                            // Char 0 with bit0 means '='. Booleans are 0/100; '!' is not-equal; & | test >= 100.
                            string ch = (a & 0x7F) == 0 ? "" : ((char)(a & 0x7F)).ToString();
                            if (ch == "!") ch = "!=";
                            string s2 = ch;
                            if ((c & 1) != 0) s2 += "=";
                            if ((c & 4) != 0) s2 = "~" + s2;
                            if (s2.Length == 0) s2 = "?op";
                            if ((c & 2) != 0) s2 += " -";
                            sb.Append(s2).Append(' ');
                            break;
                        }
                    case 0x89: sb.Append((char)(a & 0x7F)).Append(' '); break;  // punctuation ( ) [ ]
                }
                p += 2;
            }
            else
            {
                switch (op)
                {
                    case 0x82: break;   // start of condition expression
                    case 0x85: break;   // start of plain expression
                    case 0x88: sb.Append(";\n          "); break;
                    default: sb.AppendFormat("{0:X2} ", op); break;
                }
            }
        }
        if (p != end) clean = false;
        return sb.ToString().TrimEnd();
    }

    static void DumpVetNames(byte[] b, int n, List<string> names)
    {
        int p = 6;
        for (int i = 0; i < n && p < b.Length; i++)
        {
            names.Add(ReadCStr(b, ref p));
            int nArr = BitConverter.ToInt16(b, p + 4), type = BitConverter.ToInt16(b, p + 6); p += 8 + 2 * Math.Max(0, nArr);
            if (type == 1)
            {
                ReadCStr(b, ref p);
                for (int c = 0; c < 2; c++) { int len = BitConverter.ToUInt16(b, p); p += 2 + len; }
                ReadCStr(b, ref p); ReadCStr(b, ref p); p += 8;
            }
        }
    }

    public static string DumpVet(string path, out int nodes, out int badBlocks)
    {
        byte[] b = File.ReadAllBytes(path);
        var sb = new StringBuilder(); int p = 0; badBlocks = 0;
        int ver = BitConverter.ToUInt16(b, 0); int n = BitConverter.ToUInt16(b, 2); int nv = BitConverter.ToUInt16(b, 4); p = 6;
        sb.AppendFormat("; VET version={0} nodes={1} field3={2}\n", ver, n, nv);
        nodes = 0;
        if (VetNames.Length != n)
        {   // first pass: collect node names so references can be printed symbolically
            int sv = p; var names = new List<string>(); int tmp;
            VetNames = new string[0];
            DumpVetNames(b, n, names);
            VetNames = names.ToArray();
            p = sv; tmp = 0; badBlocks = tmp;
        }
        for (int i = 0; i < n && p < b.Length; i++)
        {
            string name = ReadCStr(b, ref p);
            int f6 = BitConverter.ToInt16(b, p), f8 = BitConverter.ToInt16(b, p + 2), nArr = BitConverter.ToInt16(b, p + 4), type = BitConverter.ToInt16(b, p + 6); p += 8;
            sb.AppendFormat("\n[{0}] @{1}  type={2} f6={3} f8={4}", i, name, type, f6, f8);
            if (nArr > 0)
            {
                sb.Append(" arr=[");
                for (int k = 0; k < nArr; k++) { if (k > 0) sb.Append(','); sb.Append(BitConverter.ToInt16(b, p + 2 * k)); }
                sb.Append(']'); p += 2 * nArr;
            }
            sb.Append('\n');
            if (type == 1)
            {
                string desc = ReadCStr(b, ref p);
                if (desc.Length > 0) sb.AppendFormat("  desc: {0}\n", desc.Replace("\r\n", " | "));
                for (int c = 0; c < 2; c++)
                {
                    int len = BitConverter.ToUInt16(b, p); p += 2;
                    if (len > 0)
                    {
                        bool clean; string dis = DisasmVetCode(b, p, len, out clean);
                        if (!clean) badBlocks++;
                        sb.AppendFormat("  {0}: {1}{2}\n", c == 0 ? "code1" : "code2", dis, clean ? "" : "   ; !! unclean parse");
                    }
                    p += len;
                }
                string s1 = ReadCStr(b, ref p), s2 = ReadCStr(b, ref p);
                if (s1.Length > 0) sb.AppendFormat("  s1: {0}\n", s1.Replace("\r\n", " | "));
                if (s2.Length > 0) sb.AppendFormat("  s2: {0}\n", s2.Replace("\r\n", " | "));
                sb.AppendFormat("  vals: {0} {1} {2} {3}\n", BitConverter.ToInt16(b, p), BitConverter.ToInt16(b, p + 2), BitConverter.ToInt16(b, p + 4), BitConverter.ToInt16(b, p + 6));
                p += 8;
            }
            nodes++;
        }
        sb.AppendFormat("\n; parsed {0} nodes, stopped at 0x{1:X} of 0x{2:X}\n", nodes, p, b.Length);
        return sb.ToString();
    }

    // ---------- TAKE (.DEF) bytecode listing (token classes from FUN_1008_de80) ----------
    // Opcodes dispatched by take_ParseStatement (1010:0944) / take_ExecuteStatement (1010:12e4).
    // Original command names, from the parsers' own error strings ("...-Load<Name>Cmnd") in IZZY.EXE.
    // All traced in take_ExecuteStatement; Cue (A5), Star (B5) and Pal (C0) are no-ops there.
    static readonly Dictionary<int, string> TakeOps = new Dictionary<int, string> {
        {0xA0, "Vep"}, {0xA1, "Audio"}, {0xA2, "Sfx"}, {0xA3, "Done"}, {0xA4, "Clear"}, {0xA5, "Cue"},
        {0xB0, "Drop"}, {0xB1, "Back"}, {0xB2, "Show"}, {0xB3, "Spot"}, {0xB4, "Hide"}, {0xB5, "Star"},
        {0xB6, "Fade"}, {0xB7, "Avi"},
        {0xC0, "Pal"}, {0xC1, "Grid"}, {0xC2, "Cel"}, {0xC3, "Path"},
        {0x91, "flag:"}, {0x92, "flag2:"},
    };

    // ---------- scene preview: background + first frame of each placed sprite ----------
    public class TakeStmt { public int Op; public List<object> Args = new List<object>(); }

    public static List<TakeStmt> ParseTake(byte[] b)
    {
        var list = new List<TakeStmt>(); TakeStmt cur = null; int p = 8;
        while (p < b.Length)
        {
            int c = b[p++];
            if (c == 0xFE) { if (cur != null) list.Add(cur); cur = null; continue; }
            if (c == 0x90) { p += 2; continue; }                       // time value
            if (cur == null) { cur = new TakeStmt { Op = c }; continue; }
            switch (c)
            {
                case 0x9A: { int q = p; while (q < b.Length && b[q] != 0x9B) q++; cur.Args.Add(Encoding.ASCII.GetString(b, p, q - p)); p = q + 1; break; }
                case 0x9C: { int q = p; while (q < b.Length && b[q] != 0x9D) q++; cur.Args.Add("{" + Encoding.ASCII.GetString(b, p, q - p) + "}"); p = q + 1; break; }
                case 0x8A: cur.Args.Add((int)b[p]); p += 1; break;
                case 0x8B: cur.Args.Add((int)BitConverter.ToInt16(b, p)); p += 2; break;
                case 0x8D: cur.Args.Add(BitConverter.ToInt32(b, p)); p += 4; break;
                case 0x91: case 0x92: p += 1; break;                    // flag byte
                default: break;
            }
        }
        if (cur != null) list.Add(cur);
        return list;
    }

    static int ArgInt(object o)
    {
        if (o is int) return (int)o;
        var s = o as string;   // "{STATE1 + 2}" -> 2 (variables assumed 0, as most scene setups do)
        if (s != null) { var m = System.Text.RegularExpressions.Regex.Match(s, @"([+-])\s*(\d+)\s*\}$"); if (m.Success) return (m.Groups[1].Value == "-" ? -1 : 1) * int.Parse(m.Groups[2].Value); }
        return 0;
    }

    public static string RenderScene(string groupDir, string defPath, string outPng)
    {
        var stmts = ParseTake(File.ReadAllBytes(defPath));
        string bg = null; var anims = new Dictionary<int, string>(); var placed = new Dictionary<int, int[]>();
        foreach (var s in stmts)
        {
            if (s.Op == 0xB1 && s.Args.Count > 0 && bg == null) bg = s.Args[0] as string;
            else if (s.Op == 0xC2 && s.Args.Count >= 2 && s.Args[1] is string) anims[ArgInt(s.Args[0])] = (string)s.Args[1];
            else if (s.Op == 0xC3 && s.Args.Count >= 6)
            {
                int slot = ArgInt(s.Args[0]);
                if (!placed.ContainsKey(slot)) placed[slot] = new[] { ArgInt(s.Args[1]), ArgInt(s.Args[2]), ArgInt(s.Args[3]), ArgInt(s.Args[4]), ArgInt(s.Args[5]) };
            }
        }
        string bgPath = bg == null ? null : FindFile(groupDir, bg);
        if (bgPath == null) return "no background";
        var pal = LoadBmpPalette(bgPath);
        int drawn = 0;
        using (var canvas = new Bitmap(640, 480, PixelFormat.Format32bppArgb))
        using (var g = Graphics.FromImage(canvas))
        {
            // Scene backgrounds are mostly 640x360 (the bottom 120 rows of the 640x480 screen hold the control
            // panel), so draw them at their native size; never stretch.
            g.Clear(Color.Black);
            using (var bmp = new Bitmap(bgPath)) g.DrawImage(bmp, 0, 0, bmp.Width, bmp.Height);
            var order = new List<int>(placed.Keys);
            order.Sort((x, y) => placed[x][4].CompareTo(placed[y][4]));    // z order
            foreach (int slot in order)
            {
                var a = placed[slot];
                if (a[4] < 0 || !anims.ContainsKey(slot)) continue;           // z = -1: hidden
                string ap = FindFile(groupDir, anims[slot]);
                if (ap == null) continue;
                Bitmap cel; int hx, hy;
                if (!FirstCel(ap, a[0], pal, out cel, out hx, out hy)) continue;
                using (cel) g.DrawImage(cel, a[2] - hx, a[3] - hy, cel.Width, cel.Height);
                drawn++;
            }
            canvas.Save(outPng, ImageFormat.Png);
        }
        return string.Format("{0} sprites", drawn);
    }

    static string FindFile(string dir, string name)
    {
        foreach (var f in Directory.GetFiles(dir)) if (string.Equals(Path.GetFileName(f), name, StringComparison.OrdinalIgnoreCase)) return f;
        return null;
    }

    static bool FirstCel(string aniPath, int seq, Color[] pal, out Bitmap cel, out int hx, out int hy)
    {
        cel = null; hx = hy = 0;
        byte[] d = File.ReadAllBytes(aniPath);
        if (d.Length < 0x28 || Encoding.ASCII.GetString(d, 0, 4) != "CELS") return false;
        int nCels = BitConverter.ToInt32(d, 0x18), nSeq = BitConverter.ToInt32(d, 0x1C), nDir = BitConverter.ToInt32(d, 0x20), nFr = BitConverter.ToInt32(d, 0x24);
        Func<int, int> ev = n => (n & 1) != 0 ? n + 1 : n;
        int l12 = nSeq * nFr, l16 = l12 * nDir;
        int pFrame = 0x28 + 4 * ev(l12), pDx = pFrame + 2 * ev(l16);
        int pHx = pDx + 4 * ev(nCels), pHy = pHx + 2 * ev(nCels), pOff = pDx + 10 * ev(nCels);
        if (seq < 0 || seq >= nSeq) seq = 0;
        int ci = 0;
        for (int f = 0; f < nFr && ci == 0; f++) ci = BitConverter.ToInt16(d, pFrame + 2 * (seq * nFr + f));
        if (ci <= 0 || ci >= nCels) return false;
        int o = (int)BitConverter.ToUInt32(d, pOff + 4 * ci);
        if (o <= 0 || o + 40 > d.Length) return false;
        int w = BitConverter.ToInt32(d, o + 4), h = BitConverter.ToInt32(d, o + 8), size = BitConverter.ToInt32(d, o + 20);
        if (w <= 0 || h <= 0 || w > 4096 || h > 4096) return false;
        int start = o + BitConverter.ToInt32(d, o);
        byte[] px = Encoding.ASCII.GetString(d, o + 16, 4) == "MMP1" ? DecodeMmp1(d, start, Math.Min(d.Length, start + size), w, h) : null;
        if (px == null) return false;
        hx = -BitConverter.ToInt16(d, pHx + 2 * ci); hy = -BitConverter.ToInt16(d, pHy + 2 * ci);
        cel = new Bitmap(w, h, PixelFormat.Format32bppArgb);
        var data = cel.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.WriteOnly, PixelFormat.Format32bppArgb);
        var row = new int[w];
        for (int y = 0; y < h; y++)
        {
            for (int x = 0; x < w; x++) { int v = px[y * w + x]; row[x] = v == 0 ? 0 : (v >= 0xF6 ? Color.FromArgb(90, 0, 0, 0).ToArgb() : pal[v].ToArgb()); }
            Marshal.Copy(row, 0, data.Scan0 + y * data.Stride, w);
        }
        cel.UnlockBits(data);
        return true;
    }

    public static string DisassembleTake(string path)
    {
        byte[] b = File.ReadAllBytes(path);
        var sb = new StringBuilder();
        if (b.Length < 8 || Encoding.ASCII.GetString(b, 0, 4) != "TAKE") return "; not a TAKE file\n";
        sb.AppendFormat("; TAKE length=0x{0:X}\n", BitConverter.ToUInt32(b, 4));
        int p = 8;
        var line = new StringBuilder();
        while (p < b.Length)
        {
            int c = b[p++];
            switch (c)
            {
                case 0xFE: sb.AppendLine(line.ToString().TrimEnd()); line.Clear(); break;
                case 0x9A:
                    int q = p; while (q < b.Length && b[q] != 0x9B) q++;
                    line.Append('"').Append(Encoding.ASCII.GetString(b, p, q - p)).Append("\" ");
                    p = Math.Min(b.Length, q + 1); break;
                case 0x9C:
                    int r = p; while (r < b.Length && b[r] != 0x9D) r++;
                    line.Append('{').Append(Encoding.ASCII.GetString(b, p, r - p)).Append("} ");
                    p = Math.Min(b.Length, r + 1); break;
                case 0x8A: if (p < b.Length) line.AppendFormat("#{0} ", b[p]); p += 1; break;
                case 0x8B: if (p + 1 < b.Length) line.AppendFormat("#{0} ", BitConverter.ToInt16(b, p)); p += 2; break;
                case 0x8D: if (p + 3 < b.Length) line.AppendFormat("#{0} ", BitConverter.ToInt32(b, p)); p += 4; break;
                case 0x90: if (p + 1 < b.Length) line.AppendFormat("t={0} ", BitConverter.ToUInt16(b, p)); p += 2; break;
                default:
                    string nm;
                    if (TakeOps.TryGetValue(c, out nm)) line.Append(nm).Append(' ');
                    else line.AppendFormat("{0:X2} ", c);
                    break;
            }
        }
        if (line.Length > 0) sb.AppendLine(line.ToString().TrimEnd());
        return sb.ToString();
    }
}
