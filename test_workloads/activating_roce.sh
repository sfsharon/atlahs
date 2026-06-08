ATLAHS=/root/workspace/atlahs
cd $ATLAHS/sim/htsim-backend/sim
make -j$(nproc)
cd datacenter

# Simple test run
# ./htsim_roce -topo topologies/leaf_spine_16_1os.topo -nodes 16 \
#   -strat ecmp_ar -mtu 3000 \
#   -tm $ATLAHS/test_workloads/incast_16n_12c_500KB_seed9.cm \
#   -q 90 -ar_sticky_delta 8 -pfc_thresholds 8 9 \
#   -end 5000000

# Bigger CM
./htsim_roce \
  -topo topologies/leaf_spine_16_1os.topo -nodes 16 \
  -strat ecmp_ar -mtu 3000 \
  -tm $ATLAHS/test_workloads/allreduce_16n_groupsize8_200MB_seed700.cm \
  -q 90 -ar_sticky_delta 8 -pfc_thresholds 8 9 \
  -end 50000000