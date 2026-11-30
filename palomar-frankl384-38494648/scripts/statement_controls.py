"""Check that Comparator rejects a relaxed inequality and a changed family hypothesis."""
import json
import os
from pathlib import Path
import subprocess

def compare_controls(project, scratch, logs, prefix, env, names, solution_export, local_macos):
    source=(project/"Challenge.lean").read_text()
    cases=[
        ("changed_constant", "(38494648 : ℚ)", "(38494649 : ℚ)"),
        ("nonstrict", "(F.card : ℚ) <", "(F.card : ℚ) ≤"),
        ("no_nonempty_member", "(occupied : ∃ A ∈ F, A.Nonempty) :", ":"),
    ]
    lean_path=subprocess.check_output(["lake","env","printenv","LEAN_PATH"],cwd=project,env=env,text=True).strip()
    output=logs/"STATEMENT-CONTROLS.log"
    with output.open("w",buffering=1) as log:
        print("Each control changes one feature of the public challenge. The solution export is identical in all runs.",file=log)
        for label,before,after in cases:
            d=scratch/"controls"/label
            d.mkdir(parents=True,exist_ok=True)
            assert before in source,(label,before)
            (d/"Challenge.lean").write_text(source.replace(before,after,1))
            local=dict(env,LEAN_PATH=str(d)+os.pathsep+lean_path)
            subprocess.run([prefix/"bin/lean","-j1","-o","Challenge.olean","Challenge.lean"],cwd=d,env=local,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,check=True)
            changed=d/"Challenge.ndjson"
            with changed.open("wb") as f:
                subprocess.run([prefix/"bin/leanexport","Challenge","--",*names],cwd=d,env=local,stdout=f,check=True)
            cmd=["lake","comparator","--config","comparator.json","--challenge-from-export",str(changed),"--solution-from-export",str(solution_export)]
            if local_macos:cmd.append("--inadvisably-no-sandbox")
            r=subprocess.run(cmd,cwd=project,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
            text=r.stdout.replace(str(scratch),"<scratch>").replace(str(project),"<build-project>").replace(str(Path.home()),"<home>")
            print(label, "exit=",r.returncode,file=log)
            print(text.strip(),file=log)
            mismatch = "Challenge and solution theorem statement do not match: 'FranklFrequency.union_closed_38494648'"
            if r.returncode == 0 or mismatch not in text or "Running Lean default kernel" in text:
                raise RuntimeError("Expected rejection of the altered theorem statement: "+label)
        print("All three altered challenge statements are rejected before kernel replay.",file=log)
