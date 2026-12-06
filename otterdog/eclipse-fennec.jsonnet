local orgs = import 'vendor/otterdog-defaults/otterdog-defaults.libsonnet';

local branchProtectionRule(branchName) = orgs.newBranchProtectionRule(branchName) {
  required_approving_review_count: 1,
  requires_linear_history: false,
  requires_strict_status_checks: true,
};

local newFennecRepo(repoName, default_branch = 'snapshot') = orgs.newRepo(repoName) {
  allow_squash_merge: false,
  allow_update_branch: false,
  default_branch: default_branch,
  delete_branch_on_merge: false,
  dependabot_security_updates_enabled: true,
  has_wiki: false,
  homepage: "https://projects.eclipse.org/projects/modeling.fennec",
  branch_protection_rules: [
    branchProtectionRule('main') {},
  ],
};

orgs.newOrg('modeling.fennec', 'eclipse-fennec') {
  settings+: {
    description: "",
    name: "Eclipse Fennec project",
    workflows+: {
      actions_can_approve_pull_request_reviews: false,
    },
  },
  secrets+: [
    orgs.newOrgSecret('DOCKER_USERNAME') {
      value: "pass:bots/modeling.fennec/docker.com/username",
    },
    orgs.newOrgSecret('DOCKER_API_TOKEN') {
      value: "pass:bots/modeling.fennec/docker.com/api-token",
    },
    orgs.newOrgSecret('GITLAB_API_TOKEN') {
      value: "pass:bots/modeling.fennec/gitlab.eclipse.org/api-token",
    },
    orgs.newOrgSecret('GPG_KEY_ID') {
      value: "pass:bots/modeling.fennec/gpg/key_id",
    },
    orgs.newOrgSecret('GPG_PASSPHRASE') {
      value: "pass:bots/modeling.fennec/gpg/passphrase",
    },
    orgs.newOrgSecret('GPG_PRIVATE_KEY') {
      value: "pass:bots/modeling.fennec/gpg/secret-subkeys.asc",
    },
    orgs.newOrgSecret('CENTRAL_SONATYPE_TOKEN_PASSWORD') {
      value: "pass:bots/modeling.fennec/central.sonatype.org/token-password",
    },
    orgs.newOrgSecret('CENTRAL_SONATYPE_TOKEN_USERNAME') {
      value: "pass:bots/modeling.fennec/central.sonatype.org/token-username",
    },
    orgs.newOrgSecret('SCP_KEY') {
      value: "pass:bots/modeling.fennec/projects-storage.eclipse.org/id_ed25519",
    },
    orgs.newOrgSecret('SCP_PASSPHRASE') {
      value: "pass:bots/modeling.fennec/projects-storage.eclipse.org/id_ed25519.passphrase",
    },
    orgs.newOrgSecret('SCP_USERNAME') {
      value: "pass:bots/modeling.fennec/projects-storage.eclipse.org/username",
    },
    orgs.newOrgSecret('NPMJS_TOKEN') {
      value: "pass:bots/modeling.fennec/npmjs.com/api-token",
    },
  ],
  _repositories+:: [
    newFennecRepo('.github', 'main') {
      description: "github organisation repository, defaults for all other Repositories",
    },
    newFennecRepo('eclipse-fennec.github.io', 'main') {
      description: "Fennec Documentation",
      gh_pages_build_type: "workflow",
      gh_pages_source_branch: "main",
      gh_pages_source_path: "/",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main"],
        },
      ],
    },
    newFennecRepo('emf.osgi') {
      description: "OSGi extension for EMF",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('emf.search') {
      description: "Lucene index extension for EMF",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('emf.services') {
      description: "EMF based OSGi influenced service registry framework",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('emf.streaming') {
      description: "EMF based streaming API and framework",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('emf.codegen-maven') {
      description: "Maven Codegen for EMF OSGi",
    },
    newFennecRepo('emf.util') {
      description: "Utilities and commons for Fennec EMF OSGi",
      allow_merge_commit: true,
      allow_rebase_merge: false,
      allow_squash_merge: true,
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('emf.codec') {
      description: "Jackson3 based EMF serializer/de-serialiazer",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('emf.m2x') {
      description: "EMF Validation, Transformation and Generation",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('emf.persistence-jpa') {
      description: "EMF JPA-like persistence using Eclipselink",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('emf.odata') {
      description: "EMF OData 4 Server",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('emf.odata.ui') {
      description: "TypeScript OData UI",
    },
    newFennecRepo('model.metadata') {
      description: "Common Model Metadata Framework",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('common.models') {
      description: "Common EMF models (ecore models)",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('fennec.models') {
      description: "Fennec related EMF models (ecore models)",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('emf.osgi-mcp') {
      description: "MCP OSGi Whiteboard using EMF Models as sturctured output",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('emf.ogc.features') {
      description: "EMF OData based OGC Features API implementation",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('emf.editors') {
      description: "Custom EMF Eclipse Editors",
    },
    newFennecRepo('emf.ts') {
      description: "TypeScript based EMF",
    },
    newFennecRepo('emf.ts.ui') {
      description: "TypeScript UI based EMF editor model",
    },
    newFennecRepo('emf.ts.codegen') {
      description: "TypeScript based EMF Codegen",
    },
    newFennecRepo('emf.ts.codec.jsonschema') {
      description: "TypeScript based EMF codec jsonschema",
    },
    newFennecRepo('emf.ts.vue.registry') {
      description: "TypeScript based EMF",
    },
    newFennecRepo('ocl.langium') {
      description: "ocl langium grammar",
    },
    newFennecRepo('ocl.lsp.worker') {
      description: "ocl langium worker",
    },
    newFennecRepo('ocl.model') {
      description: "OCL Model",
    },
    newFennecRepo('ocl.engine') {
      description: "OCL Engine",
    },
    newFennecRepo('emf.py') {
      description: "EMF implementation for Python",
    },
    newFennecRepo('emf.py.codegen') {
      description: "EMF code generator for Python",
    },
    newFennecRepo('camel') {
      description: "EMF Camel Whiteboard",
    },
    newFennecRepo('fennec.bnd.libraries') {
      description: "Fennec Workspace and Project Libraries",
      allow_merge_commit: true,
      allow_rebase_merge: false,
      allow_squash_merge: true,
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('dcat.atlas') {
      description: "Fennec DCAT-AP Open Data Portal",
      allow_merge_commit: true,
      allow_rebase_merge: false,
      allow_squash_merge: true,
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('dcat.atlas.ui') {
      description: "Fennec DCAT-Atlas UI",
      allow_merge_commit: true,
      allow_rebase_merge: false,
      allow_squash_merge: true,
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('model.atlas') {
      description: "Fennec Model Atlas",
      allow_merge_commit: true,
      allow_rebase_merge: false,
      allow_squash_merge: true,
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('event.atlas') {
      description: "Fennec Event Atlas",
      allow_merge_commit: true,
      allow_rebase_merge: false,
      allow_squash_merge: true,
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('data.atlas') {
      description: "Fennec Data Atlas",
      allow_merge_commit: true,
      allow_rebase_merge: false,
      allow_squash_merge: true,
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    },
    newFennecRepo('qvt.langium') {
      description: "Language Server for QVT",
      allow_merge_commit: false,
      allow_rebase_merge: true,
      allow_squash_merge: true,
    },
    newFennecRepo('emf.jakarta.rest') {
      description: "Dynamic Jakarta REST based on Dynamic EMF Models",
      gh_pages_build_type: "workflow",
      environments: [
        orgs.newEnvironment('github-pages') {
          deployment_branch_policy: "selected",
          branch_policies+: ["main","snapshot"],
        },
      ],
    }
  ],
}
