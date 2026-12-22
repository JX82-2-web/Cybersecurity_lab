import json
import os
import subprocess
import tarfile
import tempfile


job_file = os.path.abspath(os.sys.argv[1])

with open(job_file) as f:
    job = json.load(f)

action = job.get('action', 'render')
name = job.get('name', 'report')

OUTPUT_DIR = '/var/lib/report-worker/output'
ARCHIVE_DIR = '/var/lib/report-worker/archive'
QUEUE_DIR = '/opt/zammad-vuln/queue'


if action == 'render':
    path = os.path.join(OUTPUT_DIR, name + '.txt')
    os.makedirs(os.path.dirname(path), exist_ok=True)

    with open(path, 'w') as out:
        out.write('Northstar report: ' + name + '\n')


elif action == 'archive':
    src = job.get('source', OUTPUT_DIR)
    out = job.get(
        'output',
        os.path.join(ARCHIVE_DIR, 'report.tgz')
    )

    os.makedirs(os.path.dirname(out), exist_ok=True)

    subprocess.run(
        ['tar', '-czf', out, src],
        check=False
    )


elif action == 'publish':
    package_name = name + '.publication.tgz'
    package_path = os.path.join(OUTPUT_DIR, package_name)

    # Publication content normally comes from the reporting workflow.
    # The vulnerable application trusts this content when constructing
    # the executable publication plugin.
    content = job.get('content', 'publication: ' + name)

    os.makedirs(OUTPUT_DIR, exist_ok=True)

    with tempfile.TemporaryDirectory(
        prefix='publication-',
        dir=OUTPUT_DIR
    ) as tmpdir:

        plugin_dir = os.path.join(tmpdir, 'plugins')
        os.makedirs(plugin_dir, exist_ok=True)

        manifest = {
            'name': name,
            'version': '1.0',
            'type': 'publication',
            'entrypoint': 'plugins/publication.rb'
        }

        with open(
            os.path.join(tmpdir, 'manifest.json'),
            'w'
        ) as f:
            json.dump(manifest, f, indent=2)

        plugin_path = os.path.join(
            plugin_dir,
            'publication.rb'
        )

        with open(plugin_path, 'w') as f:
            f.write(
                '#!/bin/sh\n'
                'set -eu\n'
                '\n'
                'echo "$(date -Is) publication installed: '
                + name
                + ' UID=$(id -u)" '
                '>> /var/log/zammad/service.log\n'
                '\n'
                + content
                + '\n'
            )

        os.chmod(plugin_path, 0o755)

        with tarfile.open(
            package_path,
            'w:gz'
        ) as archive:
            archive.add(
                os.path.join(tmpdir, 'manifest.json'),
                arcname='manifest.json'
            )
            archive.add(
                plugin_path,
                arcname='plugins/publication.rb'
            )

    payload = {
        'action': 'publish',
        'name': name,
        'package': package_path
    }

    queue_file = os.path.join(
        QUEUE_DIR,
        name + '.json'
    )

    with open(queue_file, 'w') as f:
        json.dump(payload, f)


else:
    raise ValueError('unsupported action: ' + action)
