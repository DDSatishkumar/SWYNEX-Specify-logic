# Python behavioural model of controller.v (NOT a Verilog simulation)
import csv, matplotlib; matplotlib.use("Agg"); import matplotlib.pyplot as plt
def NOT(x): return 'x' if x=='x' else str(1-int(x))
def AND(*v): return '0' if '0' in v else ('x' if 'x' in v else '1')
def model(r,e,a,b): return AND(NOT(r),e,a,b)
rows=[(f"T{i+1:02d}",*format(i,'04b'),'1' if i==7 else '0') for i in range(16)]
def save(n,h,d):
    with open(n,'w',newline='') as f: w=csv.writer(f); w.writerow(h); w.writerows(d)
H="case_id reset enable input_a input_b expected_output".split()
save("practice-data_original.csv",H,rows)
out=[(*r,model(*r[1:5]),"PASS" if model(*r[1:5])==r[5] else "FAIL") for r in rows]
save("output_results.csv",H+["model_output","result"],out)
cases=[("T01","Normal input","0111","1"),("T02","Missing input (input_a = x)","01x1","x"),
       ("T03","Constraint violation (reset=1 and enable=1)","1111","0")]
val=[]
for i,n,v,e in cases:
    o=model(*v); val.append((i,n,e,o,"PASS" if o==e else "FAIL",f"Python model, vector r,e,a,b={v}"))
save("validation-results.csv","test_id test_case expected observed pass_fail evidence".split(),val)
sig=["reset","enable","input_a","input_b","out"]
fig,ax=plt.subplots(5,1,figsize=(9,5),sharex=True)
for k,s in enumerate(sig):
    y=[int(r[k+1]) for r in rows] if k<4 else [int(o[6]) for o in out]
    ax[k].step(range(0,170,10),y+[y[-1]],where='post'); ax[k].set_ylim(-.2,1.3); ax[k].set_yticks([0,1]); ax[k].set_ylabel(s,rotation=0,ha='right',va='center')
ax[-1].set_xlabel("time (ns)"); ax[0].set_title("Expected waveform (drawn from Python model)"); plt.tight_layout(); plt.savefig("waveform.png",dpi=150)
print(sum(o[7]=="PASS" for o in out),val)
