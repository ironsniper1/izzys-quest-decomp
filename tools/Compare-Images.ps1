# Pixel-compares two images (any format System.Drawing reads). Prints differing / total pixels.
param([Parameter(Mandatory)][string]$A, [Parameter(Mandatory)][string]$B, [int]$Rows = 0)
if (-not (Test-Path $A) -or -not (Test-Path $B)) { "missing input: $A or $B"; exit 2 }
Add-Type -AssemblyName System.Drawing
if (-not ('ImgCmp2' -as [type])) {
    Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Runtime.InteropServices;
public static class ImgCmp2 {
    static int[] Pixels(string path, out int w, out int h) {
        using (var src = new Bitmap(path))
        using (var bmp = new Bitmap(src.Width, src.Height, PixelFormat.Format32bppArgb)) {
            using (var g = Graphics.FromImage(bmp)) g.DrawImage(src, 0, 0, src.Width, src.Height);
            w = bmp.Width; h = bmp.Height;
            var d = bmp.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.ReadOnly, PixelFormat.Format32bppArgb);
            var px = new int[w * h];
            for (int y = 0; y < h; y++) Marshal.Copy(d.Scan0 + y * d.Stride, px, y * w, w);
            bmp.UnlockBits(d);
            return px;
        }
    }
    public static string Compare(string a, string b, int rows) {
        int wa, ha, wb, hb;
        var pa = Pixels(a, out wa, out ha); var pb = Pixels(b, out wb, out hb);
        if (wa != wb || ha != hb) return "size mismatch";
        int diff = 0;
        int n = rows > 0 ? Math.Min(rows, ha) * wa : pa.Length; for (int i = 0; i < n; i++) if ((pa[i] & 0xFFFFFF) != (pb[i] & 0xFFFFFF)) diff++;
        return diff + " / " + n;
    }
}
'@
}
"differing pixels: " + [ImgCmp2]::Compare($A, $B, $Rows)
