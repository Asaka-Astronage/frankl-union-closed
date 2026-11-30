"""Lower convex envelopes and a conservative chord correction, for float or Fraction."""
def convex(x,y):
    hull=[]
    for n in range(len(x)):
        while len(hull)>=2:
            i,j=hull[-2:]
            if (y[j]-y[i])*(x[n]-x[j]) < (y[n]-y[j])*(x[j]-x[i]):break
            hull.pop()
        hull.append(n)
    out=list(y)
    for i,j in zip(hull,hull[1:]):
        for k in range(i+1,j):
            out[k]=y[i]+(y[j]-y[i])*(x[k]-x[i])/(x[j]-x[i])
    return out

def correction(x,base,alternatives):
    # Maximum of convex lower hulls. Transfer to previous rounded nodes.
    faces=[convex(x,[b-a for a,b in zip(base,alt)]) for alt in alternatives]
    faces.append([0]*len(x))
    which=[max(range(len(faces)),key=lambda j:faces[j][i]) for i in range(len(x))]
    height=[faces[j][i] for i,j in enumerate(which)]
    error=[0]*len(x)
    for n,(i,j) in enumerate(zip(which,which[1:])):
        if i==j:continue
        loss=min(height[n]-faces[j][n],height[n+1]-faces[i][n+1])
        error[n]=max(error[n],loss);error[n+1]=max(error[n+1],loss)
    return [v-e for v,e in zip(height,error)]


def integer_envelope(grid, values):
    """Floor the lower convex envelope at each grid node in integer height units."""
    vertices=[]
    for i,yi in enumerate(values):
        while len(vertices)>1:
            a,b=vertices[-2:]
            if (values[b]-values[a])*(grid[i]-grid[b]) < (yi-values[b])*(grid[b]-grid[a]):
                break
            vertices.pop()
        vertices.append(i)
    out=list(values)
    for a,b in zip(vertices,vertices[1:]):
        for i in range(a+1,b):
            out[i]=values[a]+(values[b]-values[a])*(grid[i]-grid[a])//(grid[b]-grid[a])
    return out

def integer_correction(grid, values, alternatives, sharp=False):
    faces=[integer_envelope(grid,[b-a for b,a in zip(alt,values)]) for alt in alternatives]
    faces.append([0]*len(grid))
    best=[max(range(len(faces)),key=lambda j:faces[j][i]) for i in range(len(grid))]
    top=[faces[j][i] for i,j in enumerate(best)]
    error=[0]*len(grid)
    for i,(a,b) in enumerate(zip(best,best[1:])):
        if a!=b:
            left=top[i]-faces[b][i];right=top[i+1]-faces[a][i+1]
            gap=min(left,right)
            if sharp and left+right:gap=(left*right+left+right-1)//(left+right)
            error[i]=max(error[i],gap);error[i+1]=max(error[i+1],gap)
    return [v-e for v,e in zip(top,error)]
