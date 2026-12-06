using System;
using System.IO;

namespace PAKExtract
{
	public class Textures
	{
		public static void Export(ref bool paletteNotFoundMessage)
		{
			if (!Directory.Exists("ITD_RESS") && !paletteNotFoundMessage)
			{
				paletteNotFoundMessage = true;
				Console.Error.WriteLine("Cannot find folder ITD_RESS. Please extract it first.");
				return;
			}

			var pal = Palette.LoadITDPalette();
			foreach (var filePath in Directory.EnumerateFiles("TEXTURES", @"*.*", SearchOption.TopDirectoryOnly))
			{
				var data = File.ReadAllBytes(filePath);
				if (data.Length == 256) //single row image, skip it
				{
					continue;
				}

				var bitmap = new uint[256 * (data.Length / 256)];
				for (int i = 0; i < data.Length; i++)
				{
					bitmap[i] = pal[data[i]];
				}

				var destPath = Path.Combine("BACKGROUND", Path.GetFileName(Path.GetDirectoryName(filePath)), $"{Path.GetFileNameWithoutExtension(filePath)}.png");
				Program.WriteFile(destPath, Background.SaveBitmap(bitmap));
			}
		}
	}
}
