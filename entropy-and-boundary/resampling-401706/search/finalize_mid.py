from generate import *
if __name__=="__main__":
    fname='N10mid.npy'
    G=read()[1][1][0]
    i,j=np.tril_indices(len(G)-1)
    M=np.load(fname)
    mask=(G[i]>=.92)&(G[j]>.26)
    ii=np.where(mask)[0]
    M[ii,ii]=np.maximum(M[ii,ii],.00189)
    np.save(fname,M)
    with ProcessPoolExecutor(5) as pool:list(pool.map(high_job,[(1,i) for i in range(5)]))
    finish('refit/candidate.txt',OUTPUT)
