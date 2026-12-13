from search_lp import *
def polish(b):
    mode=['orig','mid','orig','high'][b];fname=f'N{b}0{mode}.npy'
    G=read()[1][b][0]
    i,j=np.tril_indices(len(G)-1)
    c,k,d=params(b,0,mode)
    mat=np.load(fname)
    # refine local extrema close to the boundary faces of the variational problem
    np.fill_diagonal(mat,np.maximum(0,np.diag(mat)))
    near=(G[i]>=.91)
    if b==3:near |= ((G[i]>=.49)&(G[i]<=.78)&(G[j]<=.0035))
    sub=np.where(near)[0]
    M=norms(c[sub],k,n=480)
    p=np.ix_(sub,sub)
    print(b,len(sub),np.max(M-mat[p]),flush=True)
    mat[p]=np.maximum(mat[p],M)
    np.save(fname,mat)
if __name__=='__main__':
 for b in [3,0,1,2]:polish(b)
