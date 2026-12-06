using SkiaSharp;
using System.IO;
using System.Linq;

namespace PAKExtract
{
	public class Background
	{
		public static readonly uint[] Bitmap = new uint[320 * 200];

		public static bool IsBackground(long size)
		{
			return size switch
			{
				64000 or 64768 or 64770 => true,
				_ => false,
			};
		}

		public static bool IsAITD1Background(long size)
		{
			return size == 64000;
		}

		public static void GetBackground(byte[] data)
		{
			switch (data.Length)
			{
				case 64000: //AITD1
					{
						var pal = Palette.LoadITDPalette();
						for (int i = 0; i < 64000; i++)
						{
							Bitmap[i] = pal[data[i]];
						}
						break;
					}

				case 64768: //AITD2, AITD3, TIME GATE
					{
						var pal = Palette.LoadPalette(data, 64000);
						for (int i = 0; i < 64000; i++)
						{
							Bitmap[i] = pal[data[i]];
						}
						break;
					}

				case 64770: //ITD_RESS
					{
						var pal = Palette.LoadPalette(data, 2);
						for (int i = 0; i < 64000; i++)
						{
							Bitmap[i] = pal[data[i + 770]];
						}
						break;
					}
			}
		}

		public static byte[] SaveBitmap()
		{
			return SaveBitmap(Bitmap);
		}

		public static uint[] LoadBitmap(string filePath)
		{
			using var bitmap = SKBitmap.Decode(filePath);

			return [.. bitmap.Pixels.Select(x => (uint)x)];
		}

		public static byte[] SaveBitmap(uint[] pixels)
		{
			using var bitmap = new SKBitmap(
				320,
				200,
				SKColorType.Rgba8888,
				SKAlphaType.Unpremul);

			bitmap.Pixels = [.. pixels.Select(x => new SKColor(x))];

			using var image = SKImage.FromBitmap(bitmap);
			using var encoded = image.Encode(SKEncodedImageFormat.Png, 100);
			using var memoryStream = new MemoryStream();

			encoded.SaveTo(memoryStream);
			return memoryStream.ToArray();
		}
	}
}
