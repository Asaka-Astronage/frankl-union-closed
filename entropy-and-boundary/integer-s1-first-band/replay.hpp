// Independent generator closure, with the bottom-deleted upward edge count.
// Bit j maps to j|g, merging the two halves of each coordinate of g.
void replay(const G &g,const vector<Z>& cells,int N,int e,int singles){
    vector<Z> f(V/64); f[0]=1;
    for(int a:g){
        for(int j=V/64-1;j>=0;--j)if(f[j]){
            Z t=f[j];
            for(int k=a&63;k;k&=k-1){
                int b=k&-k;
                t=(t&low[b])|((t&~low[b])<<b);
            }
            f[j|(a>>6)]|=t;
        }
    }
    assert(f==cells);
    f[0]^=1;
    int heads=0,size=0;
    for(int j=0;j<V/64;j++){
        Z m=f[j];if(!m)continue;
        size+=pop(m);
        for(int i=1;i<64;i*=2)heads+=pop((m&~low[i])&~(m>>i));
        for(int a=(V/64-1)^j;a;a&=a-1)heads+=pop(m&~f[j|(a&-a)]);
    }
    assert(size==N-1&&heads==e-n+singles);
}
