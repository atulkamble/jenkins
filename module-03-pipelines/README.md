# Jenkins Pipeline Basics

## Setting up build triggers: manual, scheduled, and SCM polling.

First create `hello-pipeline` using the steps in [Writing your first Jenkinsfile.](#writing-your-first-jenkinsfile)

| Trigger | Jenkins configuration | What to verify |
| --- | --- | --- |
| Manual | Open the job and click **Build Now**. | A build starts even with no new commit. |
| Scheduled | **Configure → Build Triggers → Build periodically**, then enter `H/5 * * * *`. | A build starts at the scheduled time even with no new commit. |
| SCM polling | **Configure → Build Triggers → Poll SCM**, then enter `H/5 * * * *`. Run a manual build as a baseline, then push to `main`. | Jenkins checks Git about every five minutes and builds when it detects a change. |

`H` distributes each job’s scheduled checks across different minutes.

To keep a schedule in version control, clear the UI schedule and add one of these inside `pipeline`, at the same level as `agent` and `stages`.

~~~groovy
triggers { cron('H/5 * * * *') }
~~~

~~~groovy
triggers { pollSCM('H/5 * * * *') }
~~~

Commit the change and run **Build Now** once to apply the trigger. After the exercise, remove the trigger from the Jenkinsfile or clear it in the job configuration, depending on where you set it.

## Automating pipelines with event-driven triggers.

Reuse the [GitHub push webhook](../module-02-jobs-builds/README.md#automating-builds-with-webhooks) from the Freestyle lab.

1. Open **hello-pipeline → Configure → Build Triggers**. Enable **GitHub hook trigger for GITScm polling** and save. A separate **Poll SCM** schedule is unnecessary for webhook builds.
2. Run **Build Now** once as a baseline. Push a new commit to `main` in your fork.
3. Verify the push under **GitHub → Settings → Webhooks → Recent Deliveries** and confirm that Jenkins builds the new revision.

## Managing credentials in Jenkins securely.

Store secrets in **Manage Jenkins → Credentials**. Use the narrowest credential scope and access available. Keep secret values out of source control and build logs.

For an HTTPS checkout of a private GitHub repo, add a **Username with password** credential. Use your GitHub username and a token with read access to that repository as the password. Select its ID in the **Git → Credentials** field of either job. For an SSH remote, use **SSH Username with private key**.

## Using credentials in pipelines and jobs.

To practice binding a secret inside a build:

1. Open **Manage Jenkins → Credentials → System → Global credentials (unrestricted) → Add Credentials**. Choose **Secret text**, enter a dummy value, and set the **ID** to `lab-token`.
2. Add this stage inside `stages` in your fork’s Jenkinsfile. Commit and run a build.

   ~~~groovy
   stage('Check credential') {
       steps {
           withCredentials([string(credentialsId: 'lab-token', variable: 'LAB_TOKEN')]) {
               sh '''
                   set +x
                   test -n "$LAB_TOKEN"
                   echo 'Credential is available'
               '''
           }
       }
   }
   ~~~

3. In a Freestyle job, open **Configure → Build Environment → Use secret text(s) or file(s)**. Add a **Secret text** binding, set the variable to `LAB_TOKEN`, and select `lab-token`. Use `set +x` and `test -n "$LAB_TOKEN"` in **Execute shell** to verify the binding.

Single-quoted Groovy strings let the shell expand the variable inside the binding. Use `set +x` to turn off shell command tracing before reading the secret.

[Credentials Binding](https://www.jenkins.io/doc/pipeline/steps/credentials-binding/)

## Introduction to pipelines: declarative vs. scripted.

A Jenkinsfile stores Pipeline code in Git. An **agent** provides the executor and workspace, a **stage** groups related work, and a **step** runs a task within a stage.

| Syntax | Structure | When to use it |
| --- | --- | --- |
| Declarative | `pipeline { agent any; stages { ... } }` | A consistent structure for common CI/CD workflows. |
| Scripted | `node { stage('Build') { ... } }` | Groovy control flow for workflows that need more flexibility. |

Compare the [Declarative Jenkinsfile](../Jenkinsfile) and [Scripted example](examples/Jenkinsfile-scripted). Both build a greeting file, test its contents, and archive it.

## Writing your first Jenkinsfile.

1. In your fork, open the root [Jenkinsfile](../Jenkinsfile). Change `Hello, Jenkins!` to your own greeting in both the **Build** and **Test** stages. Commit the file to `main`.
2. In Jenkins, select **New Item**, enter `hello-pipeline`, choose **Pipeline**, and select **OK**.
3. Under **Pipeline → Definition**, choose **Pipeline script from SCM**. Select **Git**, enter `https://github.com/YOUR_GITHUB_USER/jenkins.git`, set the branch to `*/main`, and set **Script Path** to `Jenkinsfile`. Save.
4. Select **Build Now**. In **Console Output**, confirm that Jenkins checked out the code and ran the Build, Test, and Archive stages. Download `message.txt` from the build page.
5. To run the Scripted version, set **Script Path** to `module-03-pipelines/examples/Jenkinsfile-scripted`, run a build, then switch back to `Jenkinsfile`.

[Jenkins Pipeline syntax](https://www.jenkins.io/doc/book/pipeline/syntax/)
