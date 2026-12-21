# copy NoteLeft, NoteDown, NoteUp, NoteRight 9 times
# one for 4th, 8th, 12th, 16th, 24th, 32nd, 48th, 64th, 192nd
# write the quant (4th for example) in center of image with black
# also generate some lua code at the end thats formatted like this:
"""
Notes = {
        ["4K"] = {
            ["4th"] = {
                ["Left"] = newImage("NOTES/4th-NoteLeft.png"),
                ["Down"] = newImage("NOTES/4th-NoteDown.png"),
                ["Right"] = newImage("NOTES/4th-NoteRight.png"),
                ["Up"] = newImage("NOTES/4th-NoteUp.png"),
            }
        },
        ["7K"] = {
            ["4th"] = {
                ["Left1"] = newImage("NOTES/4th-NoteLeft.png"),
                ["Down"] = newImage("NOTES/4th-NoteDown.png"),
                ["Left2"] = newImage("NOTES/4th-NoteLeft.png"),
                ["Center"] = newImage("NOTES/4th-NoteUp.png"),
                ["Right1"] = newImage("NOTES/4th-NoteRight.png"),
                ["Up"] = newImage("NOTES/4th-NoteUp.png"),
                ["Right2"] = newImage("NOTES/4th-NoteRight.png"),
            }
        }
    },"""
import os
import shutil
from PIL import Image, ImageEnhance, ImageFilter, ImageDraw, ImageFont

# name format is 4th-NoteLeft, etc
# same with NoteLeftTrail and NoteLeftTrailEnd

thNames = [4, 8, 12, 16, 24, 48, 64]
ndNames = [32, 192]

for th in thNames:
    for note in ["NoteLeft", "NoteDown", "NoteUp", "NoteRight"]:
        newName = f"{th}th-{note}"
        shutil.copy(f"{note}.png", f"{newName}.png")

        img = Image.open(f"{newName}.png")
        draw = ImageDraw.Draw(img)
        font = ImageFont.truetype("arial.ttf", 64)
        text = f"{th}th"
        left, top, right, bottom = draw.textbbox((0, 0), text, font=font)
        textwidth = right - left
        textheight = bottom - top
        x = (img.width - textwidth) / 2 - left
        y = (img.height - textheight) / 2 - top
        draw.text((x, y), text, font=font, fill="black")
        img.save(f"{newName}.png")


for nd in ndNames:
    for note in ["NoteLeft", "NoteDown", "NoteUp", "NoteRight"]:
        newName = f"{nd}nd-{note}"
        shutil.copy(f"{note}.png", f"{newName}.png")

        img = Image.open(f"{newName}.png")
        draw = ImageDraw.Draw(img)
        font = ImageFont.truetype("arial.ttf", 64)
        text = f"{nd}nd"
        left, top, right, bottom = draw.textbbox((0, 0), text, font=font)
        textwidth = right - left
        textheight = bottom - top
        x = (img.width - textwidth) / 2 - left
        y = (img.height - textheight) / 2 - top
        draw.text((x, y), text, font=font, fill="black")
        img.save(f"{newName}.png")

luaCode = 'Notes = {\n'
for th in thNames:
    luaCode += f'        ["4K"] = {{\n'
    luaCode += f'            ["{th}th"] = {{\n'
    for note in ["Left", "Down", "Right", "Up"]:
        luaCode += f'                ["{note}"] = newImage("NOTES/{th}th-Note{note}.png"),\n'
    luaCode += '            }\n'

for nd in ndNames:
    luaCode += f'            ["{nd}nd"] = {{\n'
    for note in ["Left", "Down", "Right", "Up"]:
        luaCode += f'                ["{note}"] = newImage("NOTES/{nd}nd-Note{note}.png"),\n'
    luaCode += '            }\n'
    luaCode += '        },\n'


luaCode += '    },\n'

for th in thNames:
    luaCode += f'        ["7K"] = {{\n'
    luaCode += f'            ["{th}th"] = {{\n'
    luaCode += f'                ["Left1"] = newImage("NOTES/{th}th-NoteLeft.png"),\n'
    luaCode += f'                ["Down"] = newImage("NOTES/{th}th-NoteDown.png"),\n'
    luaCode += f'                ["Left2"] = newImage("NOTES/{th}th-NoteLeft.png"),\n'
    luaCode += f'                ["Center"] = newImage("NOTES/{th}th-NoteUp.png"),\n'
    luaCode += f'                ["Right1"] = newImage("NOTES/{th}th-NoteRight.png"),\n'
    luaCode += f'                ["Up"] = newImage("NOTES/{th}th-NoteUp.png"),\n'
    luaCode += f'                ["Right2"] = newImage("NOTES/{th}th-NoteRight.png"),\n'
    luaCode += '            }\n'

for nd in ndNames:
    luaCode += f'            ["{nd}nd"] = {{\n'
    luaCode += f'                ["Left1"] = newImage("NOTES/{nd}nd-NoteLeft.png"),\n'
    luaCode += f'                ["Down"] = newImage("NOTES/{nd}nd-NoteDown.png"),\n'
    luaCode += f'                ["Left2"] = newImage("NOTES/{nd}nd-NoteLeft.png"),\n'
    luaCode += f'                ["Center"] = newImage("NOTES/{nd}nd-NoteUp.png"),\n'
    luaCode += f'                ["Right1"] = newImage("NOTES/{nd}nd-NoteRight.png"),\n'
    luaCode += f'                ["Up"] = newImage("NOTES/{nd}nd-NoteUp.png"),\n'
    luaCode += f'                ["Right2"] = newImage("NOTES/{nd}nd-NoteRight.png"),\n'
    luaCode += '            }\n'
    luaCode += '        },\n'

luaCode += '    },\n'

with open("lua_code.txt", "w") as f:
    f.write(luaCode)