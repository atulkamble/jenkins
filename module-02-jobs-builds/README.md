# Lab 2. Creating Your First Jenkins Job

A Freestyle project configures its build steps in the Jenkins UI. In this lab it checks out a GitHub repository and archives a file containing the build number and commit.

## 1. Check the plugins

Go to **Manage Jenkins → Plugins → Installed plugins** and check for **Git**, **GitHub**, **Pipeline**, and **Credentials Binding**. Plugins add capabilities such as Git checkout, webhook processing, and secret injection.

Install missing plugins from **Available plugins**. Use **Updates** to review and install updates. Restart if Jenkins requests it, after active builds finish.

## 2. Create and run a Freestyle project

1. Fork [atulkamble/jenkins](https://github.com/atulkamble/jenkins) on GitHub.
2. In Jenkins, select **New Item**, enter `hello-freestyle`, choose **Freestyle project**, and select **OK**.
3. Under **Source Code Management**, select **Git**. Enter `https://github.com/YOUR_GITHUB_USER/jenkins.git` and set **Branches to build** to `*/main`. Leave **Credentials** empty for the public fork.
4. Under **Build Steps**, select **Add build step → Execute shell** and paste:

   ~~~sh
   set -eu
   commit=$(git rev-parse --short HEAD)
   printf 'Build %s from commit %s\n' "$BUILD_NUMBER" "$commit" > build-info.txt
   cat build-info.txt
   ~~~

5. Under **Post-build Actions**, select **Archive the artifacts** and enter `build-info.txt`. Save and select **Build Now**.
6. Open the build number under **Build History**, then **Console Output**. Check for the commit ID and `Finished: SUCCESS`. Open **Build Artifacts** on the build page to download `build-info.txt`.

To see how Jenkins reports errors, temporarily add `exit 1` as the last line of the shell step and run it again. Inspect the console for `Finished: FAILURE`, then remove the line and save.

## 3. Trigger a build from GitHub

Use a Jenkins HTTPS endpoint reachable by GitHub and permission to manage webhooks on your fork. For a local or SSH-only setup, complete the [SCM polling exercise](../module-03-pipelines/README.md#3-try-build-triggers).

1. In Jenkins, open **Manage Jenkins → System → GitHub → Advanced**. In **Shared secrets**, add and select a **Secret text** credential containing a random webhook secret. Save.
2. Open **hello-freestyle → Configure → Build Triggers**, select **GitHub hook trigger for GITScm polling**, and save.
3. In the GitHub fork, open **Settings → Webhooks → Add webhook**. Set **Payload URL** to `https://jenkins.example.com/github-webhook/`, substituting your Jenkins base URL. Keep the trailing slash.
4. Set **Content type** to `application/json`, enter the same **Secret**, choose **Just the push event**, and leave **Active** enabled. Add the webhook.
5. Push a new commit to `main`. In GitHub, verify a successful `push` in **Recent Deliveries**. In Jenkins, verify a new build and check that the archived file names the new commit.

A webhook asks Jenkins to check for a change immediately. The configured repository and branch determine whether the job builds. If a delivery succeeds but no build starts, compare the job’s repository and branch with the push and confirm a manual checkout succeeds.

Next → [Run your first Jenkinsfile](../module-03-pipelines/README.md)

[Jenkins GitHub plugin](https://plugins.jenkins.io/github/)
