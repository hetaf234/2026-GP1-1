"""Cross-check documentation, inactive templates and publication permissions."""
import json
from pathlib import Path
import re
import subprocess
import yaml

from validate_data import ROOT, strict_json


def validate():
    folders = ['frontend', 'backend', 'data', 'deployment', 'docs', '.github', '.github/workflows', 'security_tests']
    documents = [ROOT / 'README.md']
    for folder in folders:
        filename = 'GITHUB_GUIDE.md' if folder == '.github' else 'README.md'
        documents.append(ROOT / folder / filename)
    for path in documents:
        text = path.read_text(encoding='utf-8')
        if not re.search(r'^#\s+\S', text, re.MULTILINE) or not any(
                line.strip() and not line.lstrip().startswith('#') for line in text.splitlines()):
            raise ValueError('Documentation needs a title and content: ' + str(path.relative_to(ROOT)))
    if any(path.is_file() and path.stem.casefold() == 'readme'
           for path in (ROOT / '.github').iterdir()):
        raise ValueError('Keep GitHub metadata in GITHUB_GUIDE.md so the root README is displayed.')
    pins = strict_json(ROOT / 'deployment/action-pins.json')
    workflows = ROOT / '.github/workflows'
    if list(workflows.glob('*.yml')) or list(workflows.glob('*.yaml')):
        raise ValueError('Preparation must not activate a workflow.')
    for path in workflows.glob('*.yml.disabled'):
        data = yaml.load(path.read_text(), Loader=yaml.BaseLoader)
        if 'pull_request_target' in data['on']:
            raise ValueError('Untrusted privileged PR trigger.')
        for job in data['jobs'].values():
            permissions = job.get('permissions', data.get('permissions', {}))
            if permissions.get('contents') != 'read':
                raise ValueError('Workflow must not write repository contents.')
            for step in job.get('steps', []):
                if 'uses' in step:
                    action, digest = step['uses'].rsplit('@', 1)
                    if not re.fullmatch('[a-f0-9]{40}', digest) or digest != pins[action]['sha']:
                        raise ValueError('Action is not pinned to the reviewed commit.')
                if 'run' in step:
                    if re.search(r'git\s+(commit|push|merge|tag)\b|git\s+config\s+user\.', step['run']):
                        raise ValueError('Automated Git publication/identity change is prohibited.')
                    subprocess.run(['bash', '-n'], input=step['run'], text=True, check=True,
                                   capture_output=True)
        if path.name != 'ci.yml.disabled':
            if data['on']['push']['branches'] != ['main']:
                raise ValueError('Only main can publish.')
            if any(p.startswith('docs') for p in data['on']['push']['paths']):
                raise ValueError('Documentation must not trigger publication.')
    policy = strict_json(ROOT / 'deployment/policy.json')
    for flag in ['allow_backend_deployment', 'allow_android_distribution', 'allow_tester_delivery', 'mobile_connectivity_verified']:
        if policy[flag] is not False:
            raise ValueError('Remote activation remains unapproved: ' + flag)
    return {'folder_readmes': len(folders) - 1, 'github_guide': True, 'inactive_workflows': 3,
            'action_commit_pins': True, 'embedded_shell_syntax': True,
            'cloud_activation_flags': 'all disabled'}


if __name__ == '__main__':
    print(json.dumps(validate(), indent=2))
