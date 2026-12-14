; M19519 RedNoteMgr.InitRelation - selected ranges
L2164  ldr      x0, [x22]
L2165  bl       ext_00017
L2166  ldr      x1, [x21]
L2167  mov      x20, x0
L2168  bl       ext_00129
L2169  cbz      x20, L12660
L2170  ldr      w10, [x20, #0x1c]
L2171  ldr      x8, [x20, #0x10]
L2172  ldr      x9, [x23]
L2173  add      w10, w10, #1
L2174  str      w10, [x20, #0x1c]
L2175  cbz      x8, L12660
L2176  ldrsw    x10, [x20, #0x18]
L2177  ldr      w11, [x8, #0x18]
L2178  cmp      w10, w11
L2179  b.hs     L2189
L2180  add      w11, w10, #1
L2181  add      x10, x8, x10, lsl #2
L2182  mov      w12, #0x29
L2183  str      w11, [x20, #0x18]
L2184  str      w12, [x10, #0x20]
L2185  ldr      w10, [x20, #0x1c]
L2186  add      w10, w10, #1
L2187  str      w10, [x20, #0x1c]
L2188  b        L2201
L2189  ldr      x8, [x9, #0x20]
L2190  mov      w1, #0x29
L2191  mov      x0, x20
L2192  ldr      x8, [x8, #0xc0]
L2193  ldr      x2, [x8, #0x70]
L2194  bl       ext_00130
L2195  ldr      w10, [x20, #0x1c]
L2196  ldr      x8, [x20, #0x10]
L2197  ldr      x9, [x23]
L2198  add      w10, w10, #1
L2199  str      w10, [x20, #0x1c]
L2200  cbz      x8, L12660
L2201  ldrsw    x10, [x20, #0x18]
L2202  ldr      w11, [x8, #0x18]
L2203  cmp      w10, w11
L2204  b.hs     L2214
L2205  add      w11, w10, #1
L2206  add      x10, x8, x10, lsl #2
L2207  mov      w12, #0x2d
L2208  str      w11, [x20, #0x18]
L2209  str      w12, [x10, #0x20]
L2210  ldr      w10, [x20, #0x1c]
L2211  add      w10, w10, #1
L2212  str      w10, [x20, #0x1c]
L2213  b        L2226
L2214  ldr      x8, [x9, #0x20]
L2215  mov      w1, #0x2d
L2216  mov      x0, x20
L2217  ldr      x8, [x8, #0xc0]
L2218  ldr      x2, [x8, #0x70]
L2219  bl       ext_00130
L2220  ldr      w10, [x20, #0x1c]
L2221  ldr      x8, [x20, #0x10]
L2222  ldr      x9, [x23]
L2223  add      w10, w10, #1
L2224  str      w10, [x20, #0x1c]
L2225  cbz      x8, L12660
L2226  ldrsw    x10, [x20, #0x18]
L2227  ldr      w11, [x8, #0x18]
L2228  cmp      w10, w11
L2229  b.hs     L2239
L2230  add      w11, w10, #1
L2231  add      x10, x8, x10, lsl #2
L2232  mov      w12, #0x2a
L2233  str      w11, [x20, #0x18]
L2234  str      w12, [x10, #0x20]
L2235  ldr      w10, [x20, #0x1c]
L2236  add      w10, w10, #1
L2237  str      w10, [x20, #0x1c]
L2238  b        L2251
L2239  ldr      x8, [x9, #0x20]
L2240  mov      w1, #0x2a
L2241  mov      x0, x20
L2242  ldr      x8, [x8, #0xc0]
L2243  ldr      x2, [x8, #0x70]
L2244  bl       ext_00130
L2245  ldr      w10, [x20, #0x1c]
L2246  ldr      x8, [x20, #0x10]
L2247  ldr      x9, [x23]
L2248  add      w10, w10, #1
L2249  str      w10, [x20, #0x1c]
L2250  cbz      x8, L12660
L2251  ldrsw    x10, [x20, #0x18]
L2252  ldr      w11, [x8, #0x18]
L2253  cmp      w10, w11
L2254  b.hs     L2264
L2255  add      w11, w10, #1
L2256  add      x10, x8, x10, lsl #2
L2257  mov      w12, #0x2b
L2258  str      w11, [x20, #0x18]
L2259  str      w12, [x10, #0x20]
L2260  ldr      w10, [x20, #0x1c]
L2261  add      w10, w10, #1
L2262  str      w10, [x20, #0x1c]
L2263  b        L2276
L2264  ldr      x8, [x9, #0x20]
L2265  mov      w1, #0x2b
L2266  mov      x0, x20
L2267  ldr      x8, [x8, #0xc0]
L2268  ldr      x2, [x8, #0x70]
L2269  bl       ext_00130
L2270  ldr      w10, [x20, #0x1c]
L2271  ldr      x8, [x20, #0x10]
L2272  ldr      x9, [x23]
L2273  add      w10, w10, #1
L2274  str      w10, [x20, #0x1c]
L2275  cbz      x8, L12660
L2276  ldrsw    x10, [x20, #0x18]
L2277  ldr      w11, [x8, #0x18]
L2278  cmp      w10, w11
L2279  b.hs     L2286
L2280  add      w9, w10, #1
L2281  add      x8, x8, x10, lsl #2
L2282  mov      w10, #0x2c
L2283  str      w9, [x20, #0x18]
L2284  str      w10, [x8, #0x20]
L2285  b        L2292
L2286  ldr      x8, [x9, #0x20]
L2287  mov      w1, #0x2c
L2288  mov      x0, x20
L2289  ldr      x8, [x8, #0xc0]
L2290  ldr      x2, [x8, #0x70]
L2291  bl       ext_00130
L2292  mov      w1, #0x28
L2293  mov      x0, x19
L2294  mov      x2, x20
L2295  bl       RedNoteMgr::Register@M19516
L3648  ldr      x0, [x22]
L3649  bl       ext_00017
L3650  ldr      x1, [x21]
L3651  mov      x20, x0
L3652  bl       ext_00129
L3653  cbz      x20, L12660
L3654  mov      x25, x20
L3655  ldr      x8, [x23]
L3656  ldr      w9, [x25, #0x1c]!
L3657  add      w9, w9, #1
L3658  str      w9, [x25]
L3659  mov      x24, x25
L3660  ldur     x9, [x25, #-0xc]
L3661  ldrsw    x10, [x24, #-4]!
L3662  cbz      x9, L12660
L3663  ldr      w11, [x9, #0x18]
L3664  cmp      w10, w11
L3665  b.hs     L3675
L3666  add      w11, w10, #1
L3667  add      x10, x9, x10, lsl #2
L3668  mov      w12, #0x1c
L3669  str      w11, [x24]
L3670  str      w12, [x10, #0x20]
L3671  ldr      w10, [x25]
L3672  add      w10, w10, #1
L3673  str      w10, [x25]
L3674  b        L3687
L3675  ldr      x8, [x8, #0x20]
L3676  mov      w1, #0x1c
L3677  mov      x0, x20
L3678  ldr      x8, [x8, #0xc0]
L3679  ldr      x2, [x8, #0x70]
L3680  bl       ext_00130
L3681  ldr      w10, [x20, #0x1c]
L3682  ldr      x9, [x20, #0x10]
L3683  ldr      x8, [x23]
L3684  add      w10, w10, #1
L3685  str      w10, [x20, #0x1c]
L3686  cbz      x9, L12660
L3687  ldrsw    x10, [x24]
L3688  ldr      w11, [x9, #0x18]
L3689  cmp      w10, w11
L3690  b.hs     L3700
L3691  add      w11, w10, #1
L3692  add      x10, x9, x10, lsl #2
L3693  mov      w12, #0x1d
L3694  str      w11, [x24]
L3695  str      w12, [x10, #0x20]
L3696  ldr      w10, [x25]
L3697  add      w10, w10, #1
L3698  str      w10, [x25]
L3699  b        L3712
L3700  ldr      x8, [x8, #0x20]
L3701  mov      w1, #0x1d
L3702  mov      x0, x20
L3703  ldr      x8, [x8, #0xc0]
L3704  ldr      x2, [x8, #0x70]
L3705  bl       ext_00130
L3706  ldr      w10, [x20, #0x1c]
L3707  ldr      x9, [x20, #0x10]
L3708  ldr      x8, [x23]
L3709  add      w10, w10, #1
L3710  str      w10, [x20, #0x1c]
L3711  cbz      x9, L12660
L3712  ldrsw    x10, [x24]
L3713  ldr      w11, [x9, #0x18]
L3714  cmp      w10, w11
L3715  b.hs     L3725
L3716  add      w11, w10, #1
L3717  add      x10, x9, x10, lsl #2
L3718  mov      w12, #0x99
L3719  str      w11, [x24]
L3720  str      w12, [x10, #0x20]
L3721  ldr      w10, [x25]
L3722  add      w10, w10, #1
L3723  str      w10, [x25]
L3724  b        L3737
L3725  ldr      x8, [x8, #0x20]
L3726  mov      w1, #0x99
L3727  mov      x0, x20
L3728  ldr      x8, [x8, #0xc0]
L3729  ldr      x2, [x8, #0x70]
L3730  bl       ext_00130
L3731  ldr      w10, [x20, #0x1c]
L3732  ldr      x9, [x20, #0x10]
L3733  ldr      x8, [x23]
L3734  add      w10, w10, #1
L3735  str      w10, [x20, #0x1c]
L3736  cbz      x9, L12660
L3737  ldrsw    x10, [x24]
L3738  ldr      w11, [x9, #0x18]
L3739  cmp      w10, w11
L3740  b.hs     L3750
L3741  add      w11, w10, #1
L3742  add      x10, x9, x10, lsl #2
L3743  mov      w12, #0x1f
L3744  str      w11, [x24]
L3745  str      w12, [x10, #0x20]
L3746  ldr      w10, [x25]
L3747  add      w10, w10, #1
L3748  str      w10, [x25]
L3749  b        L3762
L3750  ldr      x8, [x8, #0x20]
L3751  mov      w1, #0x1f
L3752  mov      x0, x20
L3753  ldr      x8, [x8, #0xc0]
L3754  ldr      x2, [x8, #0x70]
L3755  bl       ext_00130
L3756  ldr      w10, [x20, #0x1c]
L3757  ldr      x9, [x20, #0x10]
L3758  ldr      x8, [x23]
L3759  add      w10, w10, #1
L3760  str      w10, [x20, #0x1c]
L3761  cbz      x9, L12660
L3762  ldrsw    x10, [x24]
L3763  ldr      w11, [x9, #0x18]
L3764  cmp      w10, w11
L3765  b.hs     L3775
L3766  add      w11, w10, #1
L3767  add      x10, x9, x10, lsl #2
L3768  mov      w12, #0x20
L3769  str      w11, [x24]
L3770  str      w12, [x10, #0x20]
L3771  ldr      w10, [x25]
L3772  add      w10, w10, #1
L3773  str      w10, [x25]
L3774  b        L3787
L3775  ldr      x8, [x8, #0x20]
L3776  mov      w1, #0x20
L3777  mov      x0, x20
L3778  ldr      x8, [x8, #0xc0]
L3779  ldr      x2, [x8, #0x70]
L3780  bl       ext_00130
L3781  ldr      w10, [x20, #0x1c]
L3782  ldr      x9, [x20, #0x10]
L3783  ldr      x8, [x23]
L3784  add      w10, w10, #1
L3785  str      w10, [x20, #0x1c]
L3786  cbz      x9, L12660
L3787  ldrsw    x10, [x24]
L3788  ldr      w11, [x9, #0x18]
L3789  cmp      w10, w11
L3790  b.hs     L3800
L3791  add      w11, w10, #1
L3792  add      x10, x9, x10, lsl #2
L3793  mov      w12, #0x21
L3794  str      w11, [x24]
L3795  str      w12, [x10, #0x20]
L3796  ldr      w10, [x25]
L3797  add      w10, w10, #1
L3798  str      w10, [x25]
L3799  b        L3812
L3800  ldr      x8, [x8, #0x20]
L3801  mov      w1, #0x21
L3802  mov      x0, x20
L3803  ldr      x8, [x8, #0xc0]
L3804  ldr      x2, [x8, #0x70]
L3805  bl       ext_00130
L3806  ldr      w10, [x20, #0x1c]
L3807  ldr      x9, [x20, #0x10]
L3808  ldr      x8, [x23]
L3809  add      w10, w10, #1
L3810  str      w10, [x20, #0x1c]
L3811  cbz      x9, L12660
L3812  ldrsw    x10, [x24]
L3813  ldr      w11, [x9, #0x18]
L3814  cmp      w10, w11
L3815  b.hs     L3825
L3816  add      w11, w10, #1
L3817  add      x10, x9, x10, lsl #2
L3818  mov      w12, #0xbc
L3819  str      w11, [x24]
L3820  str      w12, [x10, #0x20]
L3821  ldr      w10, [x25]
L3822  add      w10, w10, #1
L3823  str      w10, [x25]
L3824  b        L3837
L3825  ldr      x8, [x8, #0x20]
L3826  mov      w1, #0xbc
L3827  mov      x0, x20
L3828  ldr      x8, [x8, #0xc0]
L3829  ldr      x2, [x8, #0x70]
L3830  bl       ext_00130
L3831  ldr      w10, [x20, #0x1c]
L3832  ldr      x9, [x20, #0x10]
L3833  ldr      x8, [x23]
L3834  add      w10, w10, #1
L3835  str      w10, [x20, #0x1c]
L3836  cbz      x9, L12660
L3837  ldrsw    x10, [x24]
L3838  ldr      w11, [x9, #0x18]
L3839  cmp      w10, w11
L3840  b.hs     L3850
L3841  add      w11, w10, #1
L3842  add      x10, x9, x10, lsl #2
L3843  mov      w12, #0xca
L3844  str      w11, [x24]
L3845  str      w12, [x10, #0x20]
L3846  ldr      w10, [x25]
L3847  add      w10, w10, #1
L3848  str      w10, [x25]
L3849  b        L3862
L3850  ldr      x8, [x8, #0x20]
L3851  mov      w1, #0xca
L3852  mov      x0, x20
L3853  ldr      x8, [x8, #0xc0]
L3854  ldr      x2, [x8, #0x70]
L3855  bl       ext_00130
L3856  ldr      w10, [x20, #0x1c]
L3857  ldr      x9, [x20, #0x10]
L3858  ldr      x8, [x23]
L3859  add      w10, w10, #1
L3860  str      w10, [x20, #0x1c]
L3861  cbz      x9, L12660
L3862  ldrsw    x10, [x24]
L3863  ldr      w11, [x9, #0x18]
L3864  cmp      w10, w11
L3865  b.hs     L3875
L3866  add      w11, w10, #1
L3867  add      x10, x9, x10, lsl #2
L3868  mov      w12, #0x10c
L3869  str      w11, [x24]
L3870  str      w12, [x10, #0x20]
L3871  ldr      w10, [x25]
L3872  add      w10, w10, #1
L3873  str      w10, [x25]
L3874  b        L3887
L3875  ldr      x8, [x8, #0x20]
L3876  mov      w1, #0x10c
L3877  mov      x0, x20
L3878  ldr      x8, [x8, #0xc0]
L3879  ldr      x2, [x8, #0x70]
L3880  bl       ext_00130
L3881  ldr      w10, [x20, #0x1c]
L3882  ldr      x9, [x20, #0x10]
L3883  ldr      x8, [x23]
L3884  add      w10, w10, #1
L3885  str      w10, [x20, #0x1c]
L3886  cbz      x9, L12660
L3887  ldrsw    x10, [x24]
L3888  ldr      w11, [x9, #0x18]
L3889  cmp      w10, w11
L3890  b.hs     L3900
L3891  add      w11, w10, #1
L3892  add      x10, x9, x10, lsl #2
L3893  mov      w12, #0x11e
L3894  str      w11, [x24]
L3895  str      w12, [x10, #0x20]
L3896  ldr      w10, [x25]
L3897  add      w10, w10, #1
L3898  str      w10, [x25]
L3899  b        L3912
L3900  ldr      x8, [x8, #0x20]
L3901  mov      w1, #0x11e
L3902  mov      x0, x20
L3903  ldr      x8, [x8, #0xc0]
L3904  ldr      x2, [x8, #0x70]
L3905  bl       ext_00130
L3906  ldr      w10, [x20, #0x1c]
L3907  ldr      x9, [x20, #0x10]
L3908  ldr      x8, [x23]
L3909  add      w10, w10, #1
L3910  str      w10, [x20, #0x1c]
L3911  cbz      x9, L12660
L3912  ldrsw    x10, [x24]
L3913  ldr      w11, [x9, #0x18]
L3914  cmp      w10, w11
L3915  b.hs     L3922
L3916  add      w8, w10, #1
L3917  add      x9, x9, x10, lsl #2
L3918  mov      w10, #0x1fc
L3919  str      w8, [x24]
L3920  str      w10, [x9, #0x20]
L3921  b        L3928
L3922  ldr      x8, [x8, #0x20]
L3923  mov      w1, #0x1fc
L3924  mov      x0, x20
L3925  ldr      x8, [x8, #0xc0]
L3926  ldr      x2, [x8, #0x70]
L3927  bl       ext_00130
L3928  mov      w1, #0x98
L3929  mov      x0, x19
L3930  mov      x2, x20
L3931  bl       RedNoteMgr::Register@M19516
; M5595 HandleRoleLoginRes - selected call only
L0166  bl       DataCenterSys::InitOnLoginSuccess@M5607
