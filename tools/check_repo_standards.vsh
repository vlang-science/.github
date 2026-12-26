#!/usr/bin/env -S v run

// Automated compliance checker for Vlang Science repository standards.
//
// Checks repositories against STANDARDS_CHECKLIST.md (canonicalized from
// vlang-science/vsl, vlang-science/vtl, and vlang-science/.github).
import os
import regex
import json2

const pinned_v_sha = 'd339825c9603448b2cbff630078ffc2b746d5269'
const allowed_v_shas = [
	pinned_v_sha,
	'd2b01321dec1f438454c0f9cd3c19784381e1564', // V 0.5.3 post-unsafe-nil vc sync commit
	'2ff4c3d01a9ea175e91a617c0330681a184a3760', // V 0.5.3 vlib/mcp skills commit (science-mcp)
	'60dc7622e6bc12996707172281b0e2dc8ee8445a', // legacy V 0.5.3 baseline
]
const std_labels = ['bug', 'documentation', 'enhancement', 'good first issue', 'help wanted']

struct CheckResult {
	id       string
	category string
	status   string // PASS, FAIL, WARN, SKIP
	detail   string
	severity string = 'mandatory' // mandatory | recommended
}

struct RepoReport {
	repo_name string
	repo_path string
	repo_type string
mut:
	checks  []CheckResult
	summary map[string]int
}

fn (mut r RepoReport) add(check_id string, category string, passed bool, detail string, severity string, skip bool) {
	status := if skip {
		'SKIP'
	} else if passed {
		'PASS'
	} else if severity == 'recommended' {
		'WARN'
	} else {
		'FAIL'
	}
	r.checks << CheckResult{
		id:       check_id
		category: category
		status:   status
		detail:   detail
		severity: severity
	}
}

fn (mut r RepoReport) add_m(check_id string, category string, passed bool, detail string) {
	r.add(check_id, category, passed, detail, 'mandatory', false)
}

fn (mut r RepoReport) add_r(check_id string, category string, passed bool, detail string) {
	r.add(check_id, category, passed, detail, 'recommended', false)
}

fn (mut r RepoReport) finalize() {
	mut counts := {
		'PASS': 0
		'FAIL': 0
		'WARN': 0
		'SKIP': 0
	}
	for c in r.checks {
		counts[c.status] = counts[c.status] + 1
	}
	r.summary = counts.move()
}

fn infer_repo_type(name string, path string) string {
	if name in ['.github', 'vlang-science-dot-github'] {
		return 'dot-github'
	}
	if name == 'vlang-science.github.io' {
		return 'portal'
	}
	if os.exists(os.join_path(path, 'astro.config.mjs'))
		|| (os.exists(os.join_path(path, 'package.json')) && !os.exists(os.join_path(path, 'v.mod'))) {
		return 'portal'
	}
	if os.exists(os.join_path(path, 'profile', 'README.md')) {
		return 'dot-github'
	}
	return 'v-module'
}

fn canonical_repo_name(name string) string {
	if name == 'vlang-science-dot-github' {
		return '.github'
	}
	return name
}

struct VModData {
	fields       map[string]string
	dependencies []string
}

fn parse_vmod(vmod_text string) VModData {
	mut fields := map[string]string{}
	valid_keys := ['name', 'description', 'version', 'license', 'repo_url']
	for raw_line in vmod_text.split_into_lines() {
		line := raw_line.trim_space()
		colon_idx := line.index_(':')
		if colon_idx <= 0 {
			continue
		}
		key := line[..colon_idx].trim_space()
		if key !in valid_keys {
			continue
		}
		val_part := line[colon_idx + 1..].trim_space()
		if val_part.len >= 2 && val_part.starts_with("'") {
			end_q := val_part.index_after_("'", 1)
			if end_q > 0 {
				fields[key] = val_part[1..end_q]
			}
		}
	}
	mut deps := []string{}
	mut pos := 0
	for {
		idx := vmod_text.index_after_('dependencies', pos)
		if idx < 0 {
			break
		}
		after_key := vmod_text[idx + 'dependencies'.len..].trim_left(' \t\r\n')
		if !after_key.starts_with(':') {
			pos = idx + 'dependencies'.len
			continue
		}
		after_colon := after_key[1..].trim_left(' \t\r\n')
		if after_colon.starts_with('[') {
			close_idx := after_colon.index_(']')
			if close_idx >= 0 {
				inner := after_colon[1..close_idx]
				mut q_re := regex.regex_opt(r"'([^']+)'") or { panic(err) }
				for m in q_re.find_all_str(inner) {
					if m.len >= 2 {
						deps << m[1..m.len - 1]
					}
				}
			}
		}
		break
	}
	return VModData{
		fields:       fields
		dependencies: deps
	}
}

fn read_text(path string) string {
	return os.read_file(path) or { '' }
}

fn find_files_recursive(dir string, predicate fn (string) bool) []string {
	mut out := []string{}
	if !os.is_dir(dir) {
		return out
	}
	entries := os.ls(dir) or { return out }
	for entry in entries {
		if entry == '.git' {
			continue
		}
		full := os.join_path(dir, entry)
		if os.is_dir(full) {
			out << find_files_recursive(full, predicate)
		} else if predicate(full) {
			out << full
		}
	}
	return out
}

fn check_v_module(mut report RepoReport, root string, run_local_gates bool) {
	name := report.repo_name
	expected_vmod_name := if name == 'science-mcp' { 'science_mcp' } else { name }
	is_legacy_vsl_vtl := name in ['vsl', 'vtl']

	// 1. Manifest & License
	vmod_path := os.join_path(root, 'v.mod')
	mut deps := []string{}
	if os.exists(vmod_path) {
		vmod := parse_vmod(read_text(vmod_path))
		deps = vmod.dependencies.clone()
		mod_name := vmod.fields['name'] or { '' }
		report.add_m('1.1-vmod-name', 'Manifest', mod_name == expected_vmod_name, "v.mod name='${mod_name}' (expected '${expected_vmod_name}')")
		lic := vmod.fields['license'] or { '' }
		report.add_m('1.1-vmod-license', 'Manifest', lic == 'MIT', "v.mod license='${lic}'")
		expected_url := 'https://github.com/vlang-science/${name}'
		repo_url := vmod.fields['repo_url'] or { '' }
		report.add_m('1.1-vmod-repo-url', 'Manifest', repo_url == expected_url, "v.mod repo_url='${repo_url}' (expected '${expected_url}')")
		ver := vmod.fields['version'] or { '' }
		desc := vmod.fields['description'] or { '' }
		report.add_m('1.1-vmod-version', 'Manifest', ver.len > 0 && desc.len > 0, "v.mod version='${ver}', description present=${desc.len > 0}")
		if name == 'vpqc' {
			report.add_m('1.1-vpqc-zero-deps', 'Domain Exception', deps.len == 0, 'vpqc dependencies=${deps} (must be [])')
		}
	} else {
		report.add_m('1.1-vmod-exists', 'Manifest', false, 'Missing v.mod')
	}

	lic_path := os.join_path(root, 'LICENSE')
	report.add_m('1.3-license', 'Manifest', os.exists(lic_path) && read_text(lic_path).contains('MIT'),
		if os.exists(lic_path) { 'LICENSE exists with MIT terms' } else { 'Missing LICENSE' })

	// 2. Core governance & community health files
	mandatory_docs := [
		['2.1-readme', 'README.md'],
		['2.2-agents', 'AGENTS.md'],
		['2.3-contributing', 'CONTRIBUTING.md'],
		['2.4-security', 'SECURITY.md'],
		['2.5-maintainers', 'MAINTAINERS.md'],
		['2.6-roadmap', 'ROADMAP.md'],
		['2.7-changelog', 'CHANGELOG.md'],
		['2.8-citation', 'CITATION.cff'],
		['2.9-coc', 'CODE_OF_CONDUCT.md'],
	]
	for pair in mandatory_docs {
		cid := pair[0]
		rel := pair[1]
		p := os.join_path(root, rel)
		ok := os.exists(p) && os.file_size(p) > 20
		report.add_m(cid, 'Governance Docs', ok, '${rel} present=${os.exists(p)}')
	}

	cff_path := os.join_path(root, 'CITATION.cff')
	if os.exists(cff_path) {
		cff := read_text(cff_path)
		report.add_m('2.8-citation-valid', 'Governance Docs', cff.contains('cff-version:')
			&& cff.contains('MIT') && cff.contains('vlang-science/${name}'), 'CITATION.cff contains cff-version, MIT license, and vlang-science repo URL')
	}

	// 3. README Visual & Structural checks
	readme_path := os.join_path(root, 'README.md')
	if os.exists(readme_path) {
		readme := read_text(readme_path)
		has_center := readme.contains('<div align="center">') && readme.contains('<h1>')
		report.add_m('3.1-readme-hero', 'Visual & README', has_center, 'README has centered hero <div align="center"> + <h1>')

		mut logo_patterns := ['assets/${name}-logo.svg', 'assets/${name}-logo.png']
		if is_legacy_vsl_vtl {
			logo_patterns << 'static/${name}-logo.svg'
			logo_patterns << 'static/${name}-logo.png'
		}
		mut matched_logo := ''
		for lp in logo_patterns {
			if readme.contains(lp) {
				matched_logo = lp
				break
			}
		}
		logo_file_ok := matched_logo.len > 0 && os.exists(os.join_path(root, matched_logo))
		logo_detail := if matched_logo.len > 0 {
			"README logo='${matched_logo}' file_exists=${logo_file_ok}"
		} else {
			'README missing local SVG/PNG logo reference (expected assets/${name}-logo.svg)'
		}
		report.add_m('3.1-readme-logo', 'Visual & README', logo_file_ok, logo_detail)

		mut svg_candidate := os.join_path(root, 'assets', '${name}-logo.svg')
		if !os.exists(svg_candidate) && is_legacy_vsl_vtl {
			svg_candidate = os.join_path(root, 'static', '${name}-logo.svg')
		}
		if os.exists(svg_candidate) {
			svg_txt := read_text(svg_candidate)
			mut dark_bg_re := regex.regex_opt(r'<rect[^>]+width="100%"[^>]+height="100%"[^>]+fill="#0') or {
				panic(err)
			}
			s_idx, _ := dark_bg_re.find(svg_txt)
			svg_hygiene := svg_txt.contains('<title') && svg_txt.contains('<desc')
				&& svg_txt.contains('viewBox="0 0 ') && s_idx < 0
			rel_svg := svg_candidate.replace(root + os.path_separator, '')
			report.add_m('3.1-logo-svg-hygiene', 'Visual & README', svg_hygiene, '${rel_svg} has viewBox, <title>, <desc>, and transparent background')
		}
		has_badges := (readme.contains('actions/workflows/') || readme.contains('img.shields.io/badge'))
			&& readme.contains('License')
		report.add_m('3.1-readme-badges', 'Visual & README', has_badges, 'README includes CI/license badges')
		has_install := readme.contains('## ')
			&& (readme.contains('Installation') || readme.contains('Quick'))
		report.add_m('3.3-readme-install', 'Visual & README', has_install, 'README includes Installation / Quick Start')
		if name == 'science-mcp' {
			report.add_m('1.2-science-mcp-symlink', 'Domain Exception', readme.contains('science_mcp'),
				'science-mcp README documents science_mcp symlink/import')
		}
	}

	// 4. Architecture, ADRs, Examples & Benchmarks
	arch_ok := os.exists(os.join_path(root, 'docs', 'ARCHITECTURE.md'))
	report.add_m('4.1-architecture', 'Docs & Examples', arch_ok, 'docs/ARCHITECTURE.md exists')

	adr_dir := os.join_path(root, 'docs', 'adr')
	mut adr_count := 0
	if os.is_dir(adr_dir) {
		for entry in os.ls(adr_dir) or { []string{} } {
			if entry.ends_with('.md') {
				adr_count++
			}
		}
	}
	report.add_m('4.2-adrs', 'Docs & Examples', adr_count >= 1, 'docs/adr/*.md count=${adr_count}')

	ex_dir := os.join_path(root, 'examples')
	ex_readme := os.exists(os.join_path(ex_dir, 'README.md'))
	mut ex_mains := 0
	if os.is_dir(ex_dir) {
		for entry in os.ls(ex_dir) or { []string{} } {
			if os.exists(os.join_path(ex_dir, entry, 'main.v')) {
				ex_mains++
			}
		}
	}
	report.add_m('4.3-examples', 'Docs & Examples', ex_readme && ex_mains >= 2, 'examples/README.md=${ex_readme}, runnable examples=${ex_mains} (min 2)')

	bench_dir := os.join_path(root, 'benchmarks')
	bench_readme := os.exists(os.join_path(bench_dir, 'README.md'))
	bench_results := os.exists(os.join_path(bench_dir, 'RESULTS.md'))
	bench_code := find_files_recursive(bench_dir, fn (p string) bool {
		fname := os.file_name(p)
		return (fname.contains('bench') && fname.ends_with('.v')) || fname.ends_with('.vsh')
			|| fname.ends_with('.py')
	})
	report.add_m('4.4-benchmarks', 'Docs & Examples', bench_readme && bench_results
		&& bench_code.len >= 1, 'benchmarks/README.md=${bench_readme}, RESULTS.md=${bench_results}, scripts=${bench_code.len}')

	// 5. Tooling, Runner & Lint configs
	bin_test := os.join_path(root, 'bin', 'test')
	bin_test_exists := os.exists(bin_test)
	bin_test_exec := bin_test_exists && os.is_executable(bin_test)
	mut bin_test_flags := false
	if bin_test_exists {
		bt_src := read_text(bin_test)
		bin_test_flags = bt_src.contains('--prod') && bt_src.contains('--skip-examples')
			&& bt_src.contains('--examples-only') && bt_src.contains('--help')
	}
	report.add_m('5.1-bin-test', 'Tooling & Config', bin_test_exec && bin_test_flags, 'bin/test exists=${bin_test_exists}, executable=${bin_test_exec}, std_flags=${bin_test_flags}')

	audit_dir := if name == 'langchainv' { 'scripts' } else { 'tools' }
	auditor_vsh := os.join_path(root, audit_dir, 'audit_public_docs.vsh')
	auditor_py := os.join_path(root, audit_dir, 'audit_public_docs.py')
	auditor_exists := os.exists(auditor_vsh) || os.exists(auditor_py)
	auditor_label := if os.exists(auditor_vsh) {
		'${audit_dir}/audit_public_docs.vsh'
	} else if os.exists(auditor_py) {
		'${audit_dir}/audit_public_docs.py'
	} else {
		'${audit_dir}/audit_public_docs.vsh'
	}
	report.add_m('5.2-audit-public-docs', 'Tooling & Config', auditor_exists, '${auditor_label} exists=${auditor_exists}')

	makefile := os.join_path(root, 'Makefile')
	mut mk_ok := false
	if os.exists(makefile) {
		mk_src := read_text(makefile)
		mk_ok = mk_src.contains('test') && mk_src.contains('fmt-verify')
			&& mk_src.contains('audit-docs')
	}
	report.add_m('5.3-makefile', 'Tooling & Config', mk_ok, 'Makefile exists=${os.exists(makefile)} with standard targets=${mk_ok}')

	for pair in [
		['5.4-editorconfig', '.editorconfig'],
		['5.4-gitattributes', '.gitattributes'],
		['5.4-gitignore', '.gitignore'],
	] {
		p := os.join_path(root, pair[1])
		report.add_m(pair[0], 'Tooling & Config', os.exists(p), '${pair[1]} exists=${os.exists(p)}')
	}

	for pair in [
		['5.5-markdownlint', '.markdownlint.json'],
		['5.5-shellcheckrc', '.shellcheckrc'],
		['5.5-devskim', '.devskim.json'],
		['5.5-megalinter-yml', '.mega-linter.yml'],
	] {
		p := os.join_path(root, pair[1])
		report.add_r(pair[0], 'Tooling & Config', os.exists(p), '${pair[1]} exists=${os.exists(p)}')
	}

	// 6. Issue & PR templates
	it_dir := os.join_path(root, '.github', 'ISSUE_TEMPLATE')
	issue_checks := [
		['6.1-issue-bug-report', 'bug-report.yml', 'bug_report.yml'],
		['6.1-issue-feature-request', 'feature-request.yml', 'feature_request.yml'],
		['6.1-issue-documentation', 'documentation.yml', ''],
		['6.1-issue-config', 'config.yml', ''],
	]
	for ic in issue_checks {
		cid := ic[0]
		c1 := ic[1]
		c2 := ic[2]
		found := if os.exists(os.join_path(it_dir, c1)) {
			c1
		} else if c2.len > 0 && os.exists(os.join_path(it_dir, c2)) {
			c2
		} else {
			''
		}
		report.add_m(cid, 'Templates', found.len > 0, '.github/ISSUE_TEMPLATE/${if found.len > 0 {
			found
		} else {
			c1
		}} exists=${found.len > 0}')
	}

	pr_tmpl := os.join_path(root, '.github', 'PULL_REQUEST_TEMPLATE.md')
	pr_ok := os.exists(pr_tmpl) && read_text(pr_tmpl).contains('Closes #')
	report.add_m('6.2-pr-template', 'Templates', pr_ok, '.github/PULL_REQUEST_TEMPLATE.md exists=${os.exists(pr_tmpl)} with Closes #')

	// 7. DangerJS & repo automation
	df := os.join_path(root, 'dangerfile.js')
	mut df_ok := false
	if os.exists(df) {
		df_src := read_text(df)
		df_ok = !df_src.contains('child_process') && !df_src.contains('execSync')
			&& !df_src.contains('spawnSync') && !df_src.contains('execFile')
			&& !df_src.contains('readFileSync')
	}
	report.add_m('7.1-dangerfile-fork-safe', 'DangerJS', df_ok, 'dangerfile.js exists=${os.exists(df)} and fork-safe=${df_ok}')

	for fname in ['danger-core.mjs', 'auto-close-unlinked-pr.mjs', 'dangerfile.test.mjs', 'package.json',
		'package-lock.json'] {
		p := os.join_path(root, '.github', 'danger', fname)
		report.add_m('7.2-danger-${fname}', 'DangerJS', os.exists(p), '.github/danger/${fname} exists=${os.exists(p)}')
	}

	danger_core := os.join_path(root, '.github', 'danger', 'danger-core.mjs')
	if os.exists(danger_core) {
		dc_src := read_text(danger_core)
		mut found_known := false
		mut inner := ''
		kidx := dc_src.index_('knownTopLevelDirs')
		if kidx >= 0 {
			after_k := dc_src[kidx + 'knownTopLevelDirs'.len..].trim_left(' \t\r\n')
			if after_k.starts_with(':') {
				after_c := after_k[1..].trim_left(' \t\r\n')
				if after_c.starts_with('[') {
					cidx := after_c.index_(']')
					if cidx >= 0 {
						found_known = true
						inner = after_c[1..cidx]
					}
				}
			}
		}
		if found_known {
			mut q_re := regex.regex_opt(r"'([^']+)'") or { panic(err) }
			mut known := map[string]bool{}
			for m in q_re.find_all_str(inner) {
				if m.len >= 2 {
					known[m[1..m.len - 1]] = true
				}
			}
			mut missing_known := []string{}
			for entry in os.ls(root) or { []string{} } {
				if entry in ['.git', 'build', 'dist', 'node_modules', '__pycache__'] {
					continue
				}
				if os.is_dir(os.join_path(root, entry)) && entry !in known {
					missing_known << entry
				}
			}
			missing_known.sort()
			report.add_m('7.2-known-top-dirs-sync', 'DangerJS', missing_known.len == 0,
				if missing_known.len > 0 {
					'unregistered top-level dirs in danger-core.mjs: ${missing_known}'
				} else {
					'knownTopLevelDirs matches all top-level dirs'
				})
		} else {
			report.add_m('7.2-known-top-dirs-sync', 'DangerJS', false, 'knownTopLevelDirs not found in danger-core.mjs')
		}
	}

	danger_wf := os.join_path(root, '.github', 'workflows', 'danger.yml')
	if os.exists(danger_wf) {
		dw_src := read_text(danger_wf)
		dw_ok := dw_src.contains('pull_request_target')
			&& dw_src.contains('persist-credentials: false')
			&& dw_src.contains('auto-close-unlinked-pr.mjs')
		report.add_m('7.3-danger-workflow', 'DangerJS', dw_ok, 'danger.yml uses fork-safe pull_request_target + auto-close')
	} else {
		report.add_m('7.3-danger-workflow', 'DangerJS', false, 'Missing .github/workflows/danger.yml')
	}

	for pair in [
		['7.4-zizmor', '.github/zizmor.yml'],
		['7.4-dependabot', '.github/dependabot.yml'],
		['7.4-funding', '.github/FUNDING.yml'],
	] {
		p := os.join_path(root, pair[1])
		report.add_r(pair[0], 'Automation', os.exists(p), '${pair[1]} exists=${os.exists(p)}')
	}

	// 8. CI & V-Lint Workflows
	wf_dir := os.join_path(root, '.github', 'workflows')
	mut all_wfs := []string{}
	if os.is_dir(wf_dir) {
		for entry in os.ls(wf_dir) or { []string{} } {
			if entry.ends_with('.yml') || entry.ends_with('.yaml') {
				all_wfs << os.join_path(wf_dir, entry)
			}
		}
	}
	mut has_systemd_in_ci := false
	for w in all_wfs {
		if read_text(w).contains('systemd-run') {
			has_systemd_in_ci = true
			break
		}
	}
	report.add_m('8.0-no-systemd-in-ci', 'CI Workflows', !has_systemd_in_ci, 'No systemd-run inside .github/workflows/')

	mut unpinned_actions := []string{}
	mut any_action_re := regex.regex_opt(r'uses:\s*([A-Za-z0-9_.\-]+/[A-Za-z0-9_.\-]+(?:/[^@\s]+)?)@([^\s#]+)') or {
		panic(err)
	}
	mut sha40_re := regex.regex_opt(r'^[0-9a-f]{40}$') or { panic(err) }
	for w in all_wfs {
		wname := os.file_name(w)
		for line in read_text(w).split_into_lines() {
			s, e := any_action_re.find(line)
			if s >= 0 && e > s {
				action := any_action_re.get_group_by_id(line, 0)
				ref := any_action_re.get_group_by_id(line, 1)
				if !sha40_re.matches_string(ref) {
					unpinned_actions << '${wname}:${action}@${ref}'
				}
			}
		}
	}
	report.add_m('8.0-pinned-actions', 'CI Workflows', unpinned_actions.len == 0,
		if unpinned_actions.len > 0 {
			'Unpinned actions: ${unpinned_actions}'
		} else {
			'All workflow actions pinned by 40-char SHA'
		})

	ci_yml := os.join_path(wf_dir, 'ci.yml')
	if os.exists(ci_yml) {
		ci_src := read_text(ci_yml)
		report.add_m('8.1-ci-permissions', 'CI Workflows', ci_src.contains('contents: read'),
			'ci.yml sets contents: read')
		report.add_m('8.1-ci-concurrency', 'CI Workflows', ci_src.contains('concurrency:'),
			'ci.yml defines concurrency')
		report.add_r('8.1-ci-changes-filter', 'CI Workflows', ci_src.contains('\n  changes:'),
			'ci.yml has changes path-filter job')
		mut ci_gate_re := regex.regex_opt(r'^\s*name:\s*CI Gate\s*$') or { panic(err) }
		mut has_exact_ci_gate := false
		for line in ci_src.split_into_lines() {
			if ci_gate_re.matches_string(line) {
				has_exact_ci_gate = true
				break
			}
		}
		report.add_m('8.1-ci-gate-job', 'CI Workflows', has_exact_ci_gate, "ci.yml exposes exact 'CI Gate' aggregator job")
		mut matched_v_sha := ''
		for sha in allowed_v_shas {
			if ci_src.contains(sha) {
				matched_v_sha = sha
				break
			}
		}
		mut short_allowed := []string{}
		for sha in allowed_v_shas {
			short_allowed << sha[..7]
		}
		report.add_m('8.1-ci-v-pin', 'CI Workflows', matched_v_sha.len > 0, if matched_v_sha.len > 0 {
			'ci.yml pins V commit ${matched_v_sha[..7]}'
		} else {
			'ci.yml does not pin an allowed V commit (${short_allowed.join(', ')})'
		})
		report.add_m('8.1-ci-prod', 'CI Workflows', ci_src.contains('--prod')
			|| ci_src.contains('-prod'), 'ci.yml exercises --prod build')

		mut dep_repos := []string{}
		for d in deps {
			dep_repos << d.all_before('@')
		}
		mut missing_dep_checkouts := []string{}
		for d in dep_repos {
			if !ci_src.contains('vlang-science/${d}') {
				missing_dep_checkouts << d
			}
		}
		report.add_m('8.1-ci-dep-checkouts', 'CI Workflows', missing_dep_checkouts.len == 0,
			if missing_dep_checkouts.len > 0 {
				'Missing dependency checkouts in ci.yml: ${missing_dep_checkouts}'
			} else {
				'ci.yml checks out all v.mod deps: ${dep_repos}'
			})
	} else {
		report.add_m('8.1-ci-exists', 'CI Workflows', false, 'Missing .github/workflows/ci.yml')
	}

	vlint_name := if name == 'vtl' { 'docs-check.yml' } else { 'v-lint.yml' }
	vlint_yml := os.join_path(wf_dir, vlint_name)
	if os.exists(vlint_yml) {
		vl_src := read_text(vlint_yml)
		gate_label := if name == 'vtl' { 'Docs Check' } else { 'V Lint Gate' }
		mut vl_gate_re := regex.regex_opt('^\\s*name:\\s*${gate_label}\\s*$') or { panic(err) }
		mut has_exact_vlint_gate := false
		for line in vl_src.split_into_lines() {
			if vl_gate_re.matches_string(line) {
				has_exact_vlint_gate = true
				break
			}
		}
		report.add_m('8.2-vlint-gate', 'CI Workflows', has_exact_vlint_gate, "${vlint_name} exposes exact '${gate_label}' job")
		runs_auditor := vl_src.contains('audit_public_docs.vsh')
			|| vl_src.contains('audit_public_docs.py')
		auditor_ref := if vl_src.contains('audit_public_docs.vsh') {
			'audit_public_docs.vsh'
		} else {
			'audit_public_docs.py'
		}
		report.add_m('8.2-vlint-docs-audit', 'CI Workflows', runs_auditor, '${vlint_name} runs ${auditor_ref}')
		report.add_m('8.2-vlint-check-md', 'CI Workflows', vl_src.contains('check-md'),
			'${vlint_name} runs v check-md')
		if name != 'vtl' {
			report.add_m('8.2-vlint-fmt', 'CI Workflows', vl_src.contains('fmt -verify'),
				'v-lint.yml runs v fmt -verify')
		}
		mut dep_repos := []string{}
		for d in deps {
			dep_repos << d.all_before('@')
		}
		if dep_repos.len > 0 && vl_src.contains('check-md') {
			mut missing_vl_deps := []string{}
			for d in dep_repos {
				if !vl_src.contains('vlang-science/${d}') {
					missing_vl_deps << d
				}
			}
			report.add_r('8.2-vlint-dep-checkouts', 'CI Workflows', missing_vl_deps.len == 0,
				if missing_vl_deps.len > 0 {
					'v-lint.yml missing sibling dep checkout for v check-md: ${missing_vl_deps}'
				} else {
					'v-lint.yml checks out sibling deps for v check-md'
				})
		}
	} else {
		report.add_m('8.2-vlint-exists', 'CI Workflows', false, 'Missing ${vlint_name}')
	}

	ml_exists := os.exists(os.join_path(wf_dir, 'mega-linter.yml'))
	report.add_r('8.3-megalinter-wf', 'CI Workflows', ml_exists, 'mega-linter.yml exists=${ml_exists}')

	if run_local_gates {
		if os.exists(auditor_vsh) {
			proc := os.exec(['v', 'run', auditor_vsh, '--root', root, '--summary'])
			out := proc.output.trim_space()
			report.add_m('G1-public-docs-zero', 'Local Gates', proc.exit_code == 0
				&& out.contains('missing_public_docs=0'), out)
		} else if os.exists(auditor_py) {
			proc := os.exec(['python3', auditor_py, '--root', root, '--summary'])
			out := proc.output.trim_space()
			report.add_m('G1-public-docs-zero', 'Local Gates', proc.exit_code == 0
				&& out.contains('missing_public_docs=0'), out)
		}
		danger_test := os.join_path(root, '.github', 'danger', 'dangerfile.test.mjs')
		if os.exists(danger_test) {
			proc := os.exec(['node', '--test', danger_test])
			report.add_m('G1-danger-unit-tests', 'Local Gates', proc.exit_code == 0, 'node --test exit=${proc.exit_code}')
		}
		if bin_test_exists {
			proc := os.exec(['bash', '-n', bin_test])
			report.add_m('G1-bin-test-syntax', 'Local Gates', proc.exit_code == 0, 'bash -n bin/test exit=${proc.exit_code}')
		}
	}
}

fn check_dot_github(mut report RepoReport, root string) {
	items := [
		['ORG-profile-readme', 'profile/README.md'],
		['ORG-readme', 'README.md'],
		['ORG-contributing', 'CONTRIBUTING.md'],
		['ORG-security', 'SECURITY.md'],
		['ORG-coc', 'CODE_OF_CONDUCT.md'],
		['ORG-support', 'SUPPORT.md'],
		['ORG-assets-md', 'ASSETS.md'],
		['ORG-responsible-ai', 'RESPONSIBLE_AI.md'],
		['ORG-release-policy', 'RELEASE_POLICY.md'],
		['ORG-standards-checker', 'tools/check_repo_standards.vsh'],
		['ORG-pr-template', '.github/PULL_REQUEST_TEMPLATE.md'],
		['ORG-issue-config', '.github/ISSUE_TEMPLATE/config.yml'],
		['ORG-funding', '.github/FUNDING.yml'],
	]
	for pair in items {
		ok := os.exists(os.join_path(root, pair[1]))
		report.add_m(pair[0], 'Org Health', ok, '${pair[1]} exists=${ok}')
	}

	expected_logos := [
		'vlang-science-logo',
		'vsl-logo',
		'vtl-logo',
		'vql-logo',
		'vpqc-logo',
		'langchainv-logo',
		'vdl-logo',
		'vsciml-logo',
		'studio-logo',
		'science-mcp-logo',
		'vsim-logo',
	]
	mut missing_assets := []string{}
	for stem in expected_logos {
		for ext in ['svg', 'png'] {
			if !os.exists(os.join_path(root, 'assets', '${stem}.${ext}')) {
				missing_assets << '${stem}.${ext}'
			}
		}
	}
	report.add_m('ORG-brand-assets', 'Visual & Brand', missing_assets.len == 0, if missing_assets.len > 0 {
		'Missing SVG/PNG assets: ${missing_assets}'
	} else {
		'All 11 SVG+PNG brand logos present'
	})
}

fn check_portal(mut report RepoReport, root string) {
	items := [
		['PORTAL-readme', 'README.md'],
		['PORTAL-package-json', 'package.json'],
		['PORTAL-astro-config', 'astro.config.mjs'],
		['PORTAL-verify-site', 'scripts/verify-site.mjs'],
		['PORTAL-verify-browser', 'scripts/verify-browser.mjs'],
		['PORTAL-build-api-docs', 'scripts/build-api-docs.mjs'],
		['PORTAL-ci-yml', '.github/workflows/ci.yml'],
		['PORTAL-deploy-yml', '.github/workflows/deploy.yml'],
	]
	for pair in items {
		ok := os.exists(os.join_path(root, pair[1]))
		report.add_m(pair[0], 'Portal', ok, '${pair[1]} exists=${ok}')
	}
}

fn gh_api_json(endpoint string) !json2.Any {
	res := os.exec(['gh', 'api', endpoint])
	if res.exit_code != 0 {
		return error('gh api exit=${res.exit_code}')
	}
	return json2.decode[json2.Any](res.output)
}

fn check_github_remote(mut report RepoReport) {
	gh_repo := 'vlang-science/${report.repo_name}'
	meta_any := gh_api_json('repos/${gh_repo}') or {
		report.add_m('9.3-github-api', 'GitHub Metadata', false, 'gh api failed: ${err}')
		return
	}
	meta := meta_any.as_map()
	desc := (meta['description'] or { json2.Any('') }).str()
	report.add_m('9.3-description', 'GitHub Metadata', desc.len > 0, "description='${desc}'")
	if report.repo_type == 'v-module' {
		expected_hp := 'https://vlang-science.github.io/${report.repo_name}/'
		hp := (meta['homepage'] or { json2.Any('') }).str()
		report.add_m('9.3-homepage', 'GitHub Metadata', hp == expected_hp, "homepage='${hp}' (expected '${expected_hp}')")
	}
	topics_arr := (meta['topics'] or { json2.Any([]json2.Any{}) }).as_array()
	mut topics := []string{}
	for t in topics_arr {
		topics << t.str()
	}
	report.add_m('9.3-topics', 'GitHub Metadata', topics.len >= 3, 'topics(${topics.len})=${topics}')

	if report.repo_type == 'v-module' {
		if rs_any := gh_api_json('repos/${gh_repo}/rulesets') {
			mut names := []string{}
			for r in rs_any.as_array() {
				rmap := r.as_map()
				names << (rmap['name'] or { json2.Any('') }).str()
			}
			report.add_m('9.1-ruleset', 'GitHub Metadata', 'main-branch-governance' in names,
				'rulesets=${names}')
		} else {
			report.add_m('9.1-ruleset', 'GitHub Metadata', false, 'rulesets check failed: ${err}')
		}
	}

	if pvr_any := gh_api_json('repos/${gh_repo}/private-vulnerability-reporting') {
		pvr := pvr_any.as_map()
		enabled := (pvr['enabled'] or { json2.Any(false) }).bool()
		report.add_m('9.2-pvr', 'GitHub Metadata', enabled, 'PVR enabled=${enabled}')
	} else {
		report.add_m('9.2-pvr', 'GitHub Metadata', false, 'PVR check failed: ${err}')
	}

	if labels_any := gh_api_json('repos/${gh_repo}/labels?per_page=100') {
		mut label_names := map[string]bool{}
		for lb in labels_any.as_array() {
			lmap := lb.as_map()
			lname := (lmap['name'] or { json2.Any('') }).str().to_lower()
			label_names[lname] = true
		}
		mut missing_labels := []string{}
		for sl in std_labels {
			if sl !in label_names {
				missing_labels << sl
			}
		}
		report.add_m('9.4-labels', 'GitHub Metadata', missing_labels.len == 0, if missing_labels.len > 0 {
			'missing standard labels: ${missing_labels}'
		} else {
			'${label_names.len} labels present'
		})
	} else {
		report.add_m('9.4-labels', 'GitHub Metadata', false, 'labels check failed: ${err}')
	}
}

fn audit_repo(path string, repo_name string, repo_type string, check_github bool, run_local_gates bool) RepoReport {
	root := os.real_path(path)
	raw_name := if repo_name.len > 0 { repo_name } else { os.file_name(root) }
	name := canonical_repo_name(raw_name)
	rtype := if repo_type.len > 0 { repo_type } else { infer_repo_type(name, root) }
	mut report := RepoReport{
		repo_name: name
		repo_path: root
		repo_type: rtype
	}

	if rtype == 'v-module' {
		check_v_module(mut report, root, run_local_gates)
	} else if rtype == 'dot-github' {
		check_dot_github(mut report, root)
	} else if rtype == 'portal' {
		check_portal(mut report, root)
	}

	if check_github {
		check_github_remote(mut report)
	}

	report.finalize()
	return report
}

struct TargetRepo {
	path string
	name string
}

fn discover_local_repos() []TargetRepo {
	home := os.home_dir()
	candidates := [
		TargetRepo{os.join_path(home, '.vmodules', 'vsl'), 'vsl'},
		TargetRepo{os.join_path(home, '.vmodules', 'vtl'), 'vtl'},
		TargetRepo{os.join_path(home, '.vmodules', 'vql'), 'vql'},
		TargetRepo{os.join_path(home, '.vmodules', 'vpqc'), 'vpqc'},
		TargetRepo{os.join_path(home, '.ai-workspace', 'repos', 'langchainv'), 'langchainv'},
		TargetRepo{os.join_path(home, '.vmodules', 'vdl'), 'vdl'},
		TargetRepo{os.join_path(home, '.vmodules', 'vsciml'), 'vsciml'},
		TargetRepo{os.join_path(home, '.vmodules', 'studio'), 'studio'},
		TargetRepo{os.join_path(home, '.vmodules', 'science-mcp'), 'science-mcp'},
		TargetRepo{os.join_path(home, '.vmodules', 'vsim'), 'vsim'},
		TargetRepo{os.join_path(home, '.ai-workspace', 'repos', 'vlang-science-dot-github'), '.github'},
		TargetRepo{os.join_path(home, '.ai-workspace', 'repos', 'vlang-science.github.io'), 'vlang-science.github.io'},
	]
	mut out := []TargetRepo{}
	for c in candidates {
		if os.exists(c.path) {
			out << c
		}
	}
	return out
}

fn format_text(reports []RepoReport) string {
	mut lines := []string{}
	for rep in reports {
		p := rep.summary['PASS']
		f := rep.summary['FAIL']
		w := rep.summary['WARN']
		lines << '=== ${rep.repo_name} (${rep.repo_type}) [${rep.repo_path}] PASS=${p} FAIL=${f} WARN=${w} ==='
		for c in rep.checks {
			if c.status in ['FAIL', 'WARN'] {
				lines << '  [${c.status}] ${c.id} (${c.category}): ${c.detail}'
			}
		}
	}
	return lines.join('\n')
}

fn format_markdown(reports []RepoReport) string {
	mut lines := [
		'| Repo | Type | Pass | Fail | Warn | Top Gaps |',
		'|---|---|---|---|---|---|',
	]
	for rep in reports {
		p := rep.summary['PASS']
		f := rep.summary['FAIL']
		w := rep.summary['WARN']
		mut gaps := []string{}
		for c in rep.checks {
			if c.status == 'FAIL' {
				gaps << '`${c.id}`'
			}
		}
		gap_str := if gaps.len > 8 {
			gaps[..8].join(', ') + ' (+${gaps.len - 8} more)'
		} else if gaps.len > 0 {
			gaps.join(', ')
		} else {
			'None'
		}
		lines << '| `${rep.repo_name}` | `${rep.repo_type}` | ${p} | ${f} | ${w} | ${gap_str} |'
	}
	return lines.join('\n')
}

fn print_help() {
	println('Usage: check_repo_standards.vsh [OPTIONS]')
	println('')
	println('Automated compliance checker for Vlang Science repository standards.')
	println('')
	println('Options:')
	println('  --repo PATH               Path to repository root (repeatable)')
	println('  --repo-name NAME          Override repository name (single --repo only)')
	println('  --repo-type TYPE          Override repo type: v-module, portal, dot-github')
	println('  --all-local               Audit all discovered local Vlang Science repos')
	println('  --github                  Also verify GitHub rulesets, PVR, topics, homepage, labels via gh api')
	println('  --run-local-gates         Run non-V local gates (audit_public_docs.vsh, node --test, bash -n)')
	println('  --format FMT              Output format: text, json, markdown (default: text)')
	println('  --strict                  Exit non-zero if any FAIL check occurs')
	println('  -h, --help                Show this help message and exit')
}

fn main() {
	mut repos := []string{}
	mut repo_name := ''
	mut repo_type := ''
	mut all_local := false
	mut check_github := false
	mut run_local_gates := false
	mut format := 'text'
	mut strict := false

	args := os.args[1..]
	mut i := 0
	for i < args.len {
		arg := args[i]
		if arg == '-h' || arg == '--help' {
			print_help()
			exit(0)
		} else if arg == '--all-local' {
			all_local = true
		} else if arg == '--github' {
			check_github = true
		} else if arg == '--run-local-gates' {
			run_local_gates = true
		} else if arg == '--strict' {
			strict = true
		} else if arg == '--repo' {
			if i + 1 >= args.len {
				eprintln('Error: --repo requires an argument')
				exit(2)
			}
			i++
			repos << args[i]
		} else if arg.starts_with('--repo=') {
			repos << arg.all_after('--repo=')
		} else if arg == '--repo-name' {
			if i + 1 >= args.len {
				eprintln('Error: --repo-name requires an argument')
				exit(2)
			}
			i++
			repo_name = args[i]
		} else if arg.starts_with('--repo-name=') {
			repo_name = arg.all_after('--repo-name=')
		} else if arg == '--repo-type' {
			if i + 1 >= args.len {
				eprintln('Error: --repo-type requires an argument')
				exit(2)
			}
			i++
			repo_type = args[i]
		} else if arg.starts_with('--repo-type=') {
			repo_type = arg.all_after('--repo-type=')
		} else if arg == '--format' {
			if i + 1 >= args.len {
				eprintln('Error: --format requires an argument')
				exit(2)
			}
			i++
			format = args[i]
		} else if arg.starts_with('--format=') {
			format = arg.all_after('--format=')
		} else {
			eprintln('Unknown option: ${arg}')
			exit(2)
		}
		i++
	}

	if repo_type.len > 0 && repo_type !in ['v-module', 'portal', 'dot-github'] {
		eprintln('Error: invalid --repo-type: ${repo_type}')
		exit(2)
	}
	if format !in ['text', 'json', 'markdown'] {
		eprintln('Error: invalid --format: ${format}')
		exit(2)
	}

	mut targets := []TargetRepo{}
	if all_local {
		targets << discover_local_repos()
	}
	for r in repos {
		targets << TargetRepo{r, repo_name}
	}
	if targets.len == 0 {
		targets << TargetRepo{'.', repo_name}
	}

	mut reports := []RepoReport{}
	for t in targets {
		reports << audit_repo(t.path, t.name, repo_type, check_github, run_local_gates)
	}

	if format == 'json' {
		println(json2.encode(reports, prettify: true))
	} else if format == 'markdown' {
		println(format_markdown(reports))
	} else {
		println(format_text(reports))
	}

	if strict {
		for rep in reports {
			if rep.summary['FAIL'] > 0 {
				exit(1)
			}
		}
	}
}
