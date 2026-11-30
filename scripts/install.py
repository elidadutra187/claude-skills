"""Copy reviewed skill folders without overwriting existing installations."""
import argparse
from pathlib import Path
import shutil
import sys

SOURCE=Path(__file__).resolve().parents[1]/'skills'
PLATFORMS={'claude':'.claude','vscode':'.github','cursor':'.cursor','gemini':'.gemini'}

def linked(path):
    return path.is_symlink() or (hasattr(path,'is_junction') and path.is_junction())

def install(home,platforms,dry_run=False):
    home=Path(home).resolve(strict=True)
    skills=sorted(p for p in SOURCE.iterdir() if p.is_dir())
    if any(linked(p) for p in SOURCE.rglob('*')):raise ValueError('Linked source files are not supported')
    if not skills or any(not (p/'SKILL.md').is_file() for p in skills):raise ValueError('Invalid source collection')
    roots=[home/'.agents'/'skills']+[home/PLATFORMS[p]/'skills' for p in platforms]
    targets=[]
    # Check every destination before making the first filesystem change.
    for root in roots:
        for ancestor in (root,*root.parents):
            if ancestor==home:break
            if linked(ancestor) or (ancestor.exists() and not ancestor.is_dir()):raise ValueError('Unsafe target ancestor')
        for source in skills:
            target=root/source.name
            if target.exists() or linked(target):raise FileExistsError('Existing skill installation; no overwrite permitted')
            targets.append((source,target))
    if not dry_run:
        for source,target in targets:
            target.parent.mkdir(parents=True,exist_ok=True)
            shutil.copytree(source,target)  # exclusive destination; never merge
    return len(targets)

def main():
    parser=argparse.ArgumentParser(description='Install skill folders exclusively; existing folders are never overwritten.')
    parser.add_argument('--all','-a',action='store_true')
    for name in PLATFORMS:parser.add_argument('--'+name,action='store_true')
    parser.add_argument('--dry-run',action='store_true')
    parser.add_argument('--home',type=Path,default=Path.home(),help='Explicit installation home (also for isolated tests)')
    args=parser.parse_args()
    selected=[name for name in PLATFORMS if args.all or getattr(args,name)]
    if not selected:parser.print_help();return 0
    try:count=install(args.home,selected,args.dry_run)
    except (OSError,ValueError):
        print('Installation stopped. Existing files were not overwritten. Inspect any newly created partial folders locally.',file=sys.stderr)
        return 1
    print(('Dry-run: would create ' if args.dry_run else 'Created ')+str(count)+' skill folders. Review per-file license notices before reuse.')
    return 0

if __name__=='__main__':raise SystemExit(main())
