// Upper bound on the projected vertical-edge excess. Charge each covered
// horizontal head once; transfer negative endpoint weights along forced unions.
bool tight_projection(const vector<int>& must,const Rows& fixed,const Rows& allowed,
                      const Rows (&heads)[n],const Rows (&up)[n]){
    int jLine=n-slope;
    int directions[U]={},degree[U]={};
    for(int z=1;z<U;z++)for(int b=z;b;b&=b-1){
        int v=b&-b,i=__builtin_ctz(v);
        if(heads[i][z]){directions[z]|=v;degree[z-v]++;}
    }
    for(int i=0;i<n;i++){
        int b=1<<i;
        Rows pairs=ones[i]&allowed&(allowed<<b);
        Rows forced=ones[i]&fixed&(fixed<<b);
        int net[U]={},upper=0;
        for(int y=b;y<U;y++)if(pairs[y]){
            net[y]=degree[y]-jLine-1;
            upper+=forced[y]?net[y]:std::max(0,net[y]);
        }
        // Pay for z directly when two or more charged rows compete for it.
        for(int z=U-1;z>=b;z--)if(z&b){
            int dirs=directions[z]&~b;
            if(!(dirs&(dirs-1)))continue;
            int payer=-1;
            if(enhanced){
                int required=dirs|b,extra=z&~required;
                for(int v=extra;;v=(v-1)&extra){
                    int t=required|v;
                    if(pairs[t] && net[t]>0){payer=t;break;}
                    if(!v)break;
                }
            }
            int gain=-1+(payer>=0);
            for(int v=dirs;v;v&=v-1){
                int y=z-(v&-v);
                gain+=forced[y] || net[y]>0;
            }
            if(gain<=0)continue;
            if(payer>=0)--net[payer];
            upper-=gain;
            if(upper<=-tieOffset)return true;
            for(int v=dirs;v;v&=v-1){
                int y=z-(v&-v);if(pairs[y])--net[y];
            }
        }
        for(int y=b;y<U;y++)if(net[y]>0 && !forced[y]){
            for(int a:must)if(!(a&b)){
                int z=y|a;
                if(!pairs[z]){upper-=net[y];net[y]=0;break;}
                if(!forced[z] && net[z]<0){
                    int h=std::min(net[y],-net[z]);
                    net[y]-=h;net[z]+=h;upper-=h;if(!net[y])break;
                }
            }
            if(upper<=-tieOffset)return true;
        }
        if(enhanced){
            int excessCost[4]={};
            for(int y=b;y<U;y++)if(pairs[y]&&!forced[y]&&net[y]>0){
                int cost=2-int(fixed[y])-int(fixed[y-b]);
                for(int t=1;t<=4;t++)excessCost[t-1]+=std::min(2*net[y],t*cost);
            }
            int saving=0;
            for(int t=1;t<=4;t++)saving=std::max(saving,excessCost[t-1]-t*(hi-int(must.size())));
            upper-=(saving+1)/2;
            if(upper<=-tieOffset)return true;
        }
        // Bound the projected shadow by the number of possible heads of U.
        // A head must avoid every mandatory projected subset covering its root.
        Rows projectionAllow=(allowed|(allowed>>b))&~ones[i];
        Rows possible,projectedHeads[n];
        for(int j=0;j<n;j++)if(i!=j){
            int t=1<<j;
            Rows covered=(up[j]|(up[j]>>b))&~ones[i];
            projectedHeads[j]=((projectionAllow&~ones[j])<<t)&~covered;possible|=projectedHeads[j];
        }
        int projectedMin=std::max(int(((fixed|(fixed>>b))&~ones[i]).count()),(lo+1)/2);
        int ceiling=std::min(128,int(possible.count()));
        if(enhanced){
            Rows seen,multi,wrong,adj[n];
            for(int j=0;j<n;j++)if(i!=j){
                for(int t=0;t<n;t++)if(t!=i)adj[j]|=flip(projectedHeads[j],t);
                multi|=adj[j]&seen;seen|=adj[j];wrong|=adj[j]&~ones[j];
            }
            Rows safe=~(ones[i]|possible|multi|wrong);
            int gained=std::max((safe&even).count(),(safe&~even).count());
            for(int j=0;j<n;j++)if(i!=j){
                Rows same=ones[j]&~(ones[i]|possible|multi)&(~seen|adj[j]);
                gained=std::max(gained,int(same.count()));
            }
            ceiling=std::min(ceiling,128-gained);
        }
        int projectedBound=ceiling-(jLine-1)*projectedMin;
        int deficit=std::max(-tieOffset,intercept-projectedBound);
        if(upper<=deficit)return true;
    }
    return false;
}

// A paid target costs at most 1-x_z. Other targets are paid at their
// possible predecessors. The coefficient of x_y also includes the -N term.
bool direct_head_bound(const vector<int>& must,const Rows& fixed,const Rows& allowed,
                       const Rows (&heads)[n]){
    int pred[U]={},deg[U]={};
    for(int z=0;z<U;z++)for(int v=z;v;v&=v-1){
        int b=v&-v;
        if(heads[__builtin_ctz(b)][z]){pred[z]|=b;++deg[z-b];}
    }
    for(int lambda:{1,0,2}){
        int net[U]={};
        int bound=lambda*hi;
        for(int y=0;y<U;y++)if(allowed[y]){
            net[y]=deg[y]-(n-slope)-lambda;
            bound+=fixed[y]?net[y]:std::max(0,net[y]);
        }
        if(bound<=intercept)return true;
        for(int z=U-1;z>0;z--)if(pred[z]){
            int payer=allowed[z]?z:-1;
            if(enhanced && (payer<0||net[payer]<=0)){
                int required=pred[z],extra=z&~required;
                for(int v=extra;;v=(v-1)&extra){
                    int t=required|v;
                    if(allowed[t]&&net[t]>0){payer=t;break;}
                    if(!v)break;
                }
            }
            int gain=-1+int(payer>=0&&(fixed[payer]||net[payer]>0));
            for(int v=pred[z];v;v&=v-1){
                int y=z-(v&-v);gain+=fixed[y]||net[y]>0;
            }
            if(gain<=0)continue;
            bound-=gain;
            if(bound<=intercept)return true;
            if(payer>=0)--net[payer];
            for(int v=pred[z];v;v&=v-1)--net[z-(v&-v)];
        }
        for(int y=0;y<U;y++)if(net[y]>0 && !fixed[y]){
            for(int a:must){
                int z=y|a;
                if(!allowed[z]){bound-=net[y];net[y]=0;break;}
                if(!fixed[z]&&net[z]<0){
                    int h=std::min(net[y],-net[z]);
                    net[y]-=h;net[z]+=h;bound-=h;if(!net[y])break;
                }
            }
            if(bound<=intercept)return true;
        }
    }
    return false;
}
