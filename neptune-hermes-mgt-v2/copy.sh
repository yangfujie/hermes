github='/Users/zhaoxiangyu/WorkSpace/github-project/neptune-hermes-mgt-v2'
phabricator='/Users/zhaoxiangyu/WorkSpace/project/neptune-hermes-mgt-v2'
echo -e "\033[32m copy from 【{$github}】 to 【${phabricator}】\033[0m"
cd ${phabricator}
cp -r ${github}/* ./
git add ./*
# git commit -m "同步代码"
