# Creating Your First Jenkins Job

## Setting up a freestyle project.

A Freestyle project runs build steps configured in the Jenkins UI.

1. Select **New Item**, enter `hello-freestyle`, choose **Freestyle project**, and select **OK**.
2. Under **Build Steps**, select **Add build step → Execute shell** and paste:

   ~~~sh
   set -eu
   printf 'Build %s completed\n' "$BUILD_NUMBER" > build-info.txt
   cat build-info.txt
   ~~~

3. Under **Post-build Actions**, select **Archive the artifacts**, enter `build-info.txt`, and save.

## Running builds and analyzing results.

Select **Build Now**. Open the build number under **Build History**, then **Console Output**. Check for the build number and `Finished: SUCCESS`. Download `build-info.txt` under **Build Artifacts**.

To see how Jenkins reports errors, temporarily add `exit 1` as the last line of the shell step and run it again. Inspect the console for `Finished: FAILURE`, then remove the line and save.

## Role of plugins in extending Jenkins functionality.

The **Git** plugin checks out repositories. The **GitHub** plugin receives push events. The **Pipeline** plugin runs Jenkinsfiles. **Credentials Binding** exposes stored credentials to build steps through environment variables.

## Installing and managing plugins.

Go to **Manage Jenkins → Plugins → Installed plugins** and check for **Git**, **GitHub**, **Pipeline**, and **Credentials Binding**.

Install missing plugins from **Available plugins**. Use **Updates** to review and install updates. Restart if Jenkins requests it, after active builds finish.

## Connecting Jenkins with Git/GitHub repositories.

1. Fork [atulkamble/jenkins](https://github.com/atulkamble/jenkins) on GitHub.
2. Open **hello-freestyle → Configure → Source Code Management → Git**. Set the repository URL to `https://github.com/YOUR_GITHUB_USER/jenkins.git` and **Branches to build** to `*/main`. Leave **Credentials** empty for a public fork.
3. Replace the **Execute shell** code with the following, then save and select **Build Now**.

~~~sh
set -eu
commit=$(git rev-parse --short HEAD)
printf 'Build %s from commit %s\n' "$BUILD_NUMBER" "$commit" > build-info.txt
cat build-info.txt
~~~

Confirm the console and archived file show the checked-out commit ID.

## Automating builds with webhooks.

Use a Jenkins HTTPS endpoint reachable by GitHub and permission to manage webhooks on your fork. For a local or SSH-only setup, complete the [SCM polling exercise](../module-03-pipelines/README.md#setting-up-build-triggers-manual-scheduled-and-scm-polling).

1. In Jenkins, open **Manage Jenkins → System → GitHub → Advanced**. In **Shared secrets**, add and select a **Secret text** credential containing a random webhook secret. Save.
2. Open **hello-freestyle → Configure → Build Triggers**, select **GitHub hook trigger for GITScm polling**, and save.
3. In the GitHub fork, open **Settings → Webhooks → Add webhook**. Set **Payload URL** to `https://jenkins.example.com/github-webhook/`, substituting your Jenkins base URL. Keep the trailing slash.
4. Set **Content type** to `application/json`, enter the same **Secret**, choose **Just the push event**, and leave **Active** enabled. Add the webhook.
5. Push a new commit to `main`. In GitHub, verify a successful `push` in **Recent Deliveries**. In Jenkins, verify a new build and check that the archived file names the new commit.

A webhook asks Jenkins to check for a change immediately. The configured repository and branch determine whether the job builds. If a delivery succeeds but no build starts, compare the job’s repository and branch with the push and confirm a manual checkout succeeds.

Next → [Jenkins Pipeline Basics](../module-03-pipelines/README.md)

[Jenkins GitHub plugin](https://plugins.jenkins.io/github/)
