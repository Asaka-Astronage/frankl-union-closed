from common_game import optimum,brentq
if __name__=='__main__':
    for ks,charge in [((3,),False),((4,),False),((2,3,4,6,12),True)]:
        def go(p):return optimum(p,ks,True,charge,0,31,False,False,True)
        root=brentq(lambda p:go(p)[0],.389,.397,xtol=3e-9)
        print('coarse late prefix and all complete-disclosure records',ks,charge,root,go(root),flush=True)
        for p in (.389105,.391,.395,.4):print(p,go(p),flush=True)
    for p in (.389105,.391,.395,.4):
        print('independent read',p,optimum(p,[2],True,False,25,31,False,True))
