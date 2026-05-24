import os
import re
import json
import pandas as pd
from openpyxl import Workbook
from openpyxl.styles import Alignment, PatternFill, Font, Border, Side
from openpyxl.utils import get_column_letter

# --- CONFIGURATION ---
SPECIES_INFO_PATH = "src/data/pokemon/species_info.h"
LEARNSET_PATH    = "src/data/pokemon/level_up_learnsets/gen_6.h"
MOVES_PATH       = "src/data/moves_info.h"
OUTPUT_FILE      = "ORAS_Project_Master_Learnsets.xlsx"
FAMILY_PATHS = [
    r"src/data/pokemon/species_info/gen_1_families.h",
    r"src/data/pokemon/species_info/gen_2_families.h",
    r"src/data/pokemon/species_info/gen_3_families.h",
    r"src/data/pokemon/species_info/gen_4_families.h",
    r"src/data/pokemon/species_info/gen_5_families.h",
    r"src/data/pokemon/species_info/gen_6_families.h"
]

PORYMOVES_FILES = [
    r"tools/learnset_helpers/porymoves_files/b2w2.json",
    r"tools/learnset_helpers/porymoves_files/bw.json",
    r"tools/learnset_helpers/porymoves_files/c.json",
    r"tools/learnset_helpers/porymoves_files/dp.json",
    r"tools/learnset_helpers/porymoves_files/frlg.json",
    r"tools/learnset_helpers/porymoves_files/gs.json",
    r"tools/learnset_helpers/porymoves_files/hgss.json",
    r"tools/learnset_helpers/porymoves_files/oras.json",
    r"tools/learnset_helpers/porymoves_files/pt.json",
    r"tools/learnset_helpers/porymoves_files/rgb.json",
    r"tools/learnset_helpers/porymoves_files/rse.json",
    r"tools/learnset_helpers/porymoves_files/xy.json",
    r"tools/learnset_helpers/porymoves_files/y.json"
]

# Gen VI Hex Codes
TYPE_COLORS = {
    "Normal": "A8A77A", "Fire": "EE8130", "Water": "6390F0",
    "Electric": "F7D02C", "Grass": "7AC74C", "Ice": "96D9D6",
    "Fighting": "C22E28", "Poison": "A33EA1", "Ground": "E2BF65",
    "Flying": "A98FF3", "Psychic": "F95587", "Bug": "A8B820",
    "Rock": "B6A136", "Ghost": "735797", "Dragon": "6F35FC",
    "Dark": "705746", "Steel": "B7B7CE", "Fairy": "D685AD"
}

# Filter out in-battle forms (Mega, Primal, Zen), Regionals, and Cosmetic duplicates
STRICT_EXCLUSIONS = [
    "_MEGA", "_MEGA_X", "_MEGA_Y", "_PRIMAL", "_GMAX",  
    "_ALOLA", "_ALOLAN", "_GALAR", "_GALARIAN", "_HISUI", "_HISUIAN", "_PALDEA", "_PALDEAN", 
    "_ZEN", "_ETERNAMAX", "_ACTIVE", "_COMPLETE",      
    "_FEMALE",                                          
    "_COSPLAY", "_ROCK_STAR", "_BELLE", "_POP_STAR", "_PH_D", "_LIBRE", "_PHD", "_ORIGINAL", "_HOENN", "_SINNOH", "_UNOVA", "_KALOS",
    "_PARTNER", "_WORLD", 
    "_SPIKY_EARED", 
    "_STARTER", 
    "_SUNNY", "_RAINY", "_SNOWY", 
    "_SUNSHINE", 
    "_EAST", 
    "_SUMMER", "_AUTUMN", "_WINTER", 
    "_ETERNAL", 
    "_BATTLE_BOND", "_ASH", 
    "_BLADE", 
    "_SMALL", "_LARGE", "_SUPER", 
    "_10", "_POWER_CONSTRUCT", 
    "DIALGA_ORIGIN", "PALKIA_ORIGIN",
    "_WHITE_STRIPED", 
    "PIROUETTE", 
]

def clean_species_name(species_const):
    """Converts internal SPECIES_ constants to clean spreadsheet names."""
    cleaned = species_const.replace("_AVERAGE", "").replace("CASTFORM_NORMAL", "CASTFORM").replace("_OVERCAST", "") \
        .replace("_WEST", "").replace("_STANDARD", "").replace("_SPRING", "").replace("_POKEBALL", "").replace("_SHIELD", "") \
        .replace("_NEUTRAL", "").replace("_50", "").replace("_CONFINED", "").replace("_ARIA","").replace("_WHITE","") \
        .replace("MIME_","MIME ").replace("_","-")
    return cleaned

def parse_family_structures():
    """
    Parses family header files block-by-block based on `#if P_FAMILY_` macros.
    Returns a dictionary mapping a cleaned species name to its structural 'family_remaining_count'
    """
    species_to_family_remaining = {}
    master_family_order = []

    for path in FAMILY_PATHS:
        if not os.path.exists(path):
            continue
            
        with open(path, 'r', encoding='utf-8') as f:
            content = f.read()

        # Split file by family block macro definitions
        family_blocks = re.split(r'#if\s+P_FAMILY_\w+', content)
        
        for block in family_blocks[1:]:
            found_constants = re.findall(r'\[SPECIES_([A-Z0-9_]+)\]', block)
            
            valid_family_members = []
            for c in found_constants:
                if not any(suffix in c for suffix in STRICT_EXCLUSIONS):
                    clean_name = clean_species_name(c)
                    if clean_name not in valid_family_members:
                        valid_family_members.append(clean_name)
            
            for idx, member in enumerate(valid_family_members):
                remaining_count = len(valid_family_members) - 1 - idx
                species_to_family_remaining[member] = remaining_count
                if member not in master_family_order:
                    master_family_order.append(member)

    return master_family_order, species_to_family_remaining

def get_move_data():
    """Parses battle_moves.h for Power, Accuracy, PP, Type, and Category with Gen 6 priority."""
    with open(MOVES_PATH, 'r') as f:
        content = f.read()
    
    move_block_pattern = re.compile(r'\[MOVE_(\w+)\]\s*=\s*\{(.*?)\},', re.DOTALL)
    move_info = {}

    def extract_val(field, text):
        ternary_pattern = rf'\.{field}\s*=\s*\(?.*?(GEN_\d+)\s*\?\s*(\d+)\s*:\s*(\d+)'
        m_ternary = re.search(ternary_pattern, text)
        
        if m_ternary:
            gen_flag = m_ternary.group(1)
            val_if_true = m_ternary.group(2)
            val_if_false = m_ternary.group(3)
            
            if any(x in gen_flag for x in ["GEN_7", "GEN_8", "GEN_9"]):
                return val_if_false
            return val_if_true
            
        standard_pattern = rf'\.{field}\s*=\s*\(?(\d+)'
        m_standard = re.search(standard_pattern, text)
        if m_standard:
            return m_standard.group(1)
            
        return None

    for match in move_block_pattern.finditer(content):
        move_id = match.group(1)
        block = match.group(2)
        
        m_type = re.search(r'\.type\s*=\s*TYPE_(\w+)', block)
        category = re.search(r'\.category\s*=\s*DAMAGE_CATEGORY_(\w+)', block)
        effect_const = re.search(r'\.effect\s*=\s*(\w+)', block)
        desc = re.search(r'\.description\s*=\s*COMPOUND_STRING\("(.*?)"\)', block)

        move_info[move_id] = {
            "BP": int(extract_val("power", block) or 0),
            "Acc": int(extract_val("accuracy", block) or 0),
            "PP": int(extract_val("pp", block) or 0),
            "Type": m_type.group(1).capitalize() if m_type else "Normal",
            "Category": category.group(1).capitalize() if category else "Status",
            "Effect_Const": effect_const.group(1) if effect_const else "",
            "Effect": desc.group(1) if desc else "-"
        }
    return move_info

def get_species_data():
    dex_assignment = {}
    pokedex_h_path = "include/constants/pokedex.h"
    
    if os.path.exists(pokedex_h_path):
        with open(pokedex_h_path, 'r') as f:
            content = f.read()
        
        enum_match = re.search(r'enum\s*\{(.*?)NATIONAL_DEX_COUNT', content, re.DOTALL)
        if enum_match:
            enum_content = enum_match.group(1)
            entries = re.findall(r'NATIONAL_DEX_(\w+)', enum_content)
            
            current_dex_id = 0
            for entry in entries:
                if entry == "NONE":
                    dex_assignment[entry] = 0
                    continue
                
                current_dex_id += 1
                dex_assignment[entry] = current_dex_id
                if entry == "VOLCANION":
                    break

    gen_files = [f"src/data/pokemon/species_info/gen_{i}_families.h" for i in range(1, 7)]

    species_db = {}
    for file_path in gen_files:
        if os.path.exists(file_path):
            with open(file_path, 'r') as f:
                content = f.read()
            
            blocks = re.split(r'\[SPECIES_', content)
            for block in blocks[1:]:
                name_match = re.match(r'^(\w+)\]', block)
                if not name_match: continue
                species_const = name_match.group(1)

                if any(suffix in species_const for suffix in STRICT_EXCLUSIONS):
                    continue

                species_clean = clean_species_name(species_const)

                dex_match = re.search(r'\.natDexNum\s*=\s*NATIONAL_DEX_(\w+)', block)
                ls_match = re.search(r'\.levelUpLearnset\s*=\s*(\w+)', block)

                if dex_match and ls_match:
                    dex_const = dex_match.group(1)
                    if dex_const in dex_assignment:
                        species_db[species_clean] = {
                            'dex': dex_assignment[dex_const],
                            'learnset_var': ls_match.group(1),
                            'raw_const': species_const
                        }
    return species_db

def get_learnsets():
    with open(LEARNSET_PATH, 'r') as f:
        content = f.read()
    
    ls_pattern = re.compile(r'static const struct LevelUpMove (\w+)\[\] = \{(.*?)\};', re.DOTALL)
    mv_pattern = re.compile(r'LEVEL_UP_MOVE\(\s*(\d+),\s*MOVE_(\w+)\)')
    
    learnsets = {}
    for match in ls_pattern.finditer(content):
        var_name = match.group(1) 
        moves = [{"level": int(m[0]), "move": m[1]} for m in mv_pattern.findall(match.group(2))]
        learnsets[var_name] = moves
        
    return learnsets

def get_external_learnsets():
    """Reads Porymoves JSON files and aggregates TM/Tutor and Egg moves per species."""
    external_data = {}
    
    for file_path in PORYMOVES_FILES:
        if not os.path.exists(file_path):
            print(f"Warning: Could not find {file_path}")
            continue
            
        with open(file_path, 'r', encoding='utf-8') as f:
            try:
                data = json.load(f)
                for species_key, moveset in data.items():
                    norm_species = species_key.upper().replace("SPECIES_", "")
                    if norm_species not in external_data:
                        external_data[norm_species] = {'tm_tutor': [], 'egg': []}
                    
                    tm_moves = moveset.get('TMMoves', [])
                    tutor_moves = moveset.get('TutorMoves', [])
                    egg_moves = moveset.get('EggMoves', [])
                    
                    external_data[norm_species]['tm_tutor'].extend(tm_moves)
                    external_data[norm_species]['tm_tutor'].extend(tutor_moves)
                    external_data[norm_species]['egg'].extend(egg_moves)
            except json.JSONDecodeError:
                print(f"Error reading JSON from {file_path}")
                
    return external_data

def run_export():
    print("Reading project files and parsing structural families...")
    species_db = get_species_data()
    moves_db = get_move_data()
    learnsets = get_learnsets()
    family_order, family_remaining_tracker = parse_family_structures()
    external_learnsets = get_external_learnsets()
    
    wb = Workbook()
    ws = wb.active
    ws.title = "Gen 6 National Dex"
    
    # 33 Total Columns (Dex/Name + Level-Up + 3x TM blocks + Egg block)
    headers = [
        "Dex #", "Name", 
        "Level", "Level-Up Move", "Type", "Category", "Power", "Acc", "PP", 
        "TM/HM/Tutor Move", "Type", "Category", "Power", "Acc", "PP", 
        "TM/HM/Tutor Move", "Type", "Category", "Power", "Acc", "PP", 
        "TM/HM/Tutor Move", "Type", "Category", "Power", "Acc", "PP", 
        "Egg Move", "Type", "Category", "Power", "Acc", "PP"
    ]
    ws.append(headers)

    print("Compiling data by explicit Family Sequence...")
    
    def sort_by_family(species_key):
        if species_key in family_order:
            return family_order.index(species_key)
        return 99999

    sorted_species = sorted([s for s in species_db.keys() if s in family_order], key=sort_by_family)

    SET_DAMAGE_EFFECTS = [
        "EFFECT_FIXED_DAMAGE_ARG", "EFFECT_LEVEL_DAMAGE", "EFFECT_SUPER_FANG", 
        "EFFECT_COUNTER", "EFFECT_BIDE", "EFFECT_MIRROR_COAT", 
        "EFFECT_ENDEAVOR", "EFFECT_METAL_BURST", "EFFECT_FINAL_GAMBIT"
    ]

    # --- MOVE DATABASE NORMALIZATION ---
    normalized_moves_db = {}
    for k, v in moves_db.items():
        norm_k = k.upper().replace("MOVE_", "")
        normalized_moves_db[norm_k] = v

    def get_formatted_move_data(move_const):
        norm_move = move_const.upper().replace("MOVE_", "")
        info = normalized_moves_db.get(norm_move, {})
        
        category = info.get("Category", "Status")
        effect_const = info.get("Effect_Const", "")
        
        raw_power = info.get("BP", 0)
        display_power = raw_power
        if category == "Status":
            display_power = "-"
        elif raw_power == 1:
            if effect_const in SET_DAMAGE_EFFECTS:
                display_power = "Set"
            elif effect_const == "EFFECT_OHKO":
                display_power = "OHKO"
            else:
                display_power = "?"
        
        raw_acc = info.get("Acc", 0)
        display_acc = raw_acc if raw_acc != 0 else "-"
        display_name = move_const.upper().replace("MOVE_", "").replace("_", " ")
        
        return [
            display_name,
            info.get("Type", "???"),
            category,
            display_power,
            display_acc,
            info.get("PP", 0)
        ]

    merge_tracker = {}

    for species in sorted_species:
        dex_num = species_db[species]['dex']
        learnset_var = species_db[species]['learnset_var']
        
        # 1. Process Level-Up Moves
        lu_moves = learnsets.get(learnset_var, [])
        lu_seen = set()
        lu_data_rows = []
        for m in lu_moves:
            norm_move = m['move'].upper().replace("MOVE_", "")
            lu_seen.add(norm_move)
            lu_data_rows.append([m['level']] + get_formatted_move_data(m['move']))

        raw_const = species_db[species]['raw_const']
        norm_species = raw_const.upper().replace("SPECIES_", "")
        ext_data = external_learnsets.get(norm_species, {'tm_tutor': [], 'egg': []})
        
        # 2. Process TM/HM/Tutor Moves (Full List)
        master_tm_rows = []
        tm_seen = set()
        for tm in ext_data['tm_tutor']:
            norm_tm = tm.upper().replace("MOVE_", "")
            if norm_tm not in lu_seen and norm_tm not in tm_seen:
                tm_seen.add(norm_tm)
                master_tm_rows.append(get_formatted_move_data(tm))

        # Split TM block into 3 sections evenly (leftover odds roll into earlier blocks)
        n_tm = len(master_tm_rows)
        base_tm = n_tm // 3
        rem_tm = n_tm % 3
        
        size1 = base_tm + (1 if rem_tm > 0 else 0)
        size2 = base_tm + (1 if rem_tm > 1 else 0)
        
        tm1_data_rows = master_tm_rows[:size1]
        tm2_data_rows = master_tm_rows[size1:size1+size2]
        tm3_data_rows = master_tm_rows[size1+size2:]

        # 3. Process Egg Moves
        egg_data_rows = []
        egg_seen = set()
        for egg in ext_data['egg']:
            norm_egg = egg.upper().replace("MOVE_", "")
            if norm_egg not in lu_seen and norm_egg not in tm_seen and norm_egg not in egg_seen:
                egg_seen.add(norm_egg)
                egg_data_rows.append(get_formatted_move_data(egg))

        # Max vertical row height is bound to whichever category list is tallest
        max_rows = max(len(lu_data_rows), len(tm1_data_rows), len(egg_data_rows))
        if max_rows == 0:
            continue
            
        start_row = ws.max_row + 1
        
        for i in range(max_rows):
            row = [dex_num, species]
            
            # Level-Up (7 fields)
            if i < len(lu_data_rows):
                row.extend(lu_data_rows[i])
            else:
                row.extend(["", "", "", "", "", "", ""])
                
            # TM/HM/Tutor 1 (6 fields)
            if i < len(tm1_data_rows):
                row.extend(tm1_data_rows[i])
            else:
                row.extend(["", "", "", "", "", ""])

            # TM/HM/Tutor 2 (6 fields)
            if i < len(tm2_data_rows):
                row.extend(tm2_data_rows[i])
            else:
                row.extend(["", "", "", "", "", ""])

            # TM/HM/Tutor 3 (6 fields)
            if i < len(tm3_data_rows):
                row.extend(tm3_data_rows[i])
            else:
                row.extend(["", "", "", "", "", ""])
                
            # Egg Move (6 fields)
            if i < len(egg_data_rows):
                row.extend(egg_data_rows[i])
            else:
                row.extend(["", "", "", "", "", ""])
                
            ws.append(row)
            
        end_row = ws.max_row
        merge_tracker[species] = (start_row, end_row)

    print("Merging cells and formatting...")
    center_vertical = Alignment(vertical="center", horizontal="center")
    
    # Border Definitions
    thin_border = Side(style='thin', color='000000')
    thick_border = Side(style='thick', color='000000')
    
    for species, (start, end) in merge_tracker.items():
        if start < end:
            ws.merge_cells(start_row=start, start_column=1, end_row=end, end_column=1)
            ws.merge_cells(start_row=start, start_column=2, end_row=end, end_column=2)
        
        ws.cell(row=start, column=1).alignment = center_vertical
        ws.cell(row=start, column=2).alignment = center_vertical

        # Determine bottom line thickness based on structural file data
        remaining_in_family = family_remaining_tracker.get(species, 0)
        is_last_in_family = (remaining_in_family == 0)
        bottom_line_style = thick_border if is_last_in_family else thin_border

        for r in range(start, end + 1):
            # 1. Type Color Fills (Columns 5, 11, 17, 23, 29)
            for col_idx in [5, 11, 17, 23, 29]:
                cell = ws.cell(row=r, column=col_idx)
                val = cell.value
                if val:
                    val_str = str(val).strip().capitalize()
                    if val_str in TYPE_COLORS:
                        hex_color = TYPE_COLORS[val_str]
                        cell.fill = PatternFill(start_color=hex_color, end_color=hex_color, fill_type="solid")
                        
                        if val_str in ["Dark", "Dragon", "Ghost", "Poison", "Fighting"]:
                            cell.font = Font(bold=True, color="FFFFFF")
                        else:
                            cell.font = Font(bold=True, color="000000")
                        cell.alignment = center_vertical

            # 2. Section Component Boundaries & Row Separation Grid Lines
            for c in range(1, 34):
                cell = ws.cell(row=r, column=c)
                
                # Setup outer divider rules after Level-up (9) and the final TM segment (27)
                r_side = thin_border if c in [9, 27] else None
                b_side = bottom_line_style if r == end else None
                
                cell.border = Border(right=r_side, bottom=b_side)

    print("Optimizing grid layout (Auto-fitting widths with a 1-character safety margin)...")
    for col in ws.columns:
        max_len = 0
        for cell in col:
            if cell.value is not None:
                max_len = max(max_len, len(str(cell.value)))
        col_letter = get_column_letter(col[0].column)
        # Using exact character width bound with a 1-character safety cushion padding
        ws.column_dimensions[col_letter].width = max(max_len + 1, 1)

    print(f"Saving to {OUTPUT_FILE}...")
    wb.save(OUTPUT_FILE)
    print("Success! TM lists organized and custom widths configured with a 1-character safety padding.")

if __name__ == "__main__":
    run_export()