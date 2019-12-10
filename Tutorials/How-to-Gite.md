To prevent unneccessary work it is essential that everyone of you is familiar with Git. It is not easy to understand everything, but there are a few easy steps that are mandatory to know (like pull, commit, push, branch,  merge & reset).

There are a few ways:
- look at the tutorials in StudOn
- https://git-scm.com/book/de/v1/Git-Branching-Einfaches-Branching-und-Merging
- https://stackoverflow.com/questions/5601931/what-is-the-best-and-safest-way-to-merge-a-git-branch-into-master
- https://www.atlassian.com/git/tutorials/merging-vs-rebasin
- https://git-scm.com/book/de/v1/Git-Branching-Rebasing

If you have any questions or feel uncertain please ask me anytime before messing up. If you feel like you did something unwanted please DONT PUSH even if it is you own branch and ask me.

**There are two git strategies. Branching and Rebasing.**  
![GitRebase](uploads/c6617140728aa8060e031d75de5ad8fe/GitRebase.png)  
At the bottom of the image you can see the branching strategy. The visualization is chaotic and the main problem is that in the master branch you just have the commit message "merge branch ...".  Regardless of the feature branch had 2 or 100 commits all are squashed together and you just see this one commit when merging.
Way better (in my opinion) is rebasing. You can see this in the upper part of the image. The commit stream is linear and all commit messages from the feature branch are integrated into the master branch.
More about rebasing is [here](https://git-scm.com/book/de/v1/Git-Branching-Rebasing).

*How to rebase?*
* Commit everything you did on your own featurebranch
* *git checkout development*
* *git pull*
* *git checkout featurebranch*
* *pit pull*
* *git rebase development*
>  This moves the entire feature branch to the top of the master branch, effectively incorporating all of the new commits in master. But, instead of using a merge commit, rebasing re-writes the project history by creating brand new commits for each commit in the original branch. Now it might happen to you (the same like it the merging strategy) that you have merge errors you have to fix. To resolve merge errors follow the instructions printed to you. In concrete terms:
* Resolve the merge conflict by editing the metioned conflictfile.
* *git add conflictfile*
* *git rebase --continue*
> Repeat this as long as new conflicts arise, until the rebase has finished. After that just stay in this branch and check that all features work as supposed. If errors arise fix them. If everything works you can push your rebased featurebranch.
* git push
> If you pushed your branch already anytime before it is likely that an error occurs. It is mentioning, that your featurebranch is behind the origin featurebranch. That is caused because rebasing intendingly intentionally rewrites the history of your featurebranch . To fix this do a force push.
* git push --force
> Now it is time to merge the rebased feature branch into development. This step can be done by you locally but you WON'T BE ABLE TO PUSH this merge to development. That's why you SHOULDN'T DO the next command by yourself. Instead you have to write a merge request to me so I can take care of this step.

In GitKraken you can replace the three steps:
* git checkout featurebranch
* pit pull
* git rebase development   
by checking out featurebranch with a doubleclick, pulling it (icon on the top) and then drag and drop the local featurebranch on the local development branch. Now you get different options and you want to choose: "Rebase Test onto Master"  
![GitRebase2](uploads/6dd40937791d0e0cf77a42de18f29aed/GitRebase2.png)
