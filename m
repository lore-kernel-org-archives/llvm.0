Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545542;
	b=vovG25O/WdIbzgK6hyveco9h8XQSRhjgnzeU1WpCr1BMSP/cQzq8Gkne91fQ+Cc+HI7K
	 D0QUwHt0weJnYgss0ZtMrQ916Zb4+KOAv3rgImS65KieKreVhjOn0Cd2IBkU4esygC7SD
	 OzoXHPx1pX4nR45O6pEYjWmpT9iHKcn3HCIiLf6BTVdGKsENNk/DGyI/aNh0T7oF54s55
	 d1ROgou95y6DtSMnvol/G4DTY5AEhw3mtE7sUtP7XuSe7b3taSTc9uK7bpNqudNSUTcqz
	 sYMTDdsWPJrGHDIdSSOewXqUn51NpxLk7g4qVxhDfKJun5I1NJhwfbyB1nWzqkFNALg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545542;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=4AvhZ+W1iOUxubreIGTuJFE9cxFR87OQKfqzNXUBeMo=;
	b=B5UAtv+UpHgqg1z79SRSg+i4a2nJR7ZhAX82SOSAsKZflHMb0o5HWnrYqCPvpLP1CQNv
	 JKfU+ljD9rcClVWkp843T5eVRMELH9PKqSVtOWWxmlmyIwnDf6oSyRFiXDRumgq+1FZN3
	 HXfuFg6ecY1Fk8Ehg4vEDMQtsoIVaiK3hZ7NITEz8joEdM4CKy0BS0/eg7LWQc1Rl0Cad
	 fqiwfSoMvOc08dGoaXeWXgMRtMlJhB8lZhB7tWBDO3DiOlBWzp7gtAdCwFoe9AbrMrECy
	 34PVOCbh7RdQgx9xiptprB1KwNcbix4T/Pbl6jqND8KJj3aJ7CiMyp9daZSBuCPblIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MvTmVRGW;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048FD606A330;
	Tue, 29 Dec 2026 11:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 048FD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MvTmVRGW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798545541; x=1830081541;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=4AvhZ+W1iOUxubreIGTuJFE9cxFR87OQKfqzNXUBeMo=;
  b=MvTmVRGWvADLeBRR+Lbc3aQ2XWRYZDhFSbPEwTIr8vXAfDYWSWkzFm7y
   8CBJjvvPcwI2qOfU/3TEErFqLkyQ916If/Z3jryHwpfddOWGHlENDHTbC
   yyCkInkwwsedoq24e90Nb1MX4Zh4nLXyGzmHF8g/aRblU5f8n1Uh6HNsD
   meBAvgAK6Yy6HPkw1757o/+uvb7lo+vjBLFx7u9cST/0XPGhaFuPmAzTF
   8E/za453Rdb3eQb4KCIlGhI+1KAP6Jj6Qvt0DGT1v3CB4IdxKI9lbPXjQ
   Gt+Iy4BiVZuZzeM/lb1gUG8rt4psxc65ek7PbvuP7fE9jRfVmHzgZdB2H
   A==;
X-CSE-ConnectionGUID: Yu6e+QKTTnGQfdlr94fFQg==
X-CSE-MsgGUID: gxJ+2hBnTxuU/cHLYw7d5g==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7389236"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7389236"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 03:59:00 -0800
X-CSE-ConnectionGUID: eWtoxrFORa+BbP+12kljrQ==
X-CSE-MsgGUID: jpT6r6v3S5uYbsVqrsXUuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="18257317"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 29 Dec 2026 03:58:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiVqy-000000004CD-1ESg;
	Tue, 29 Dec 2026 11:58:56 +0000
Date: Tue, 29 Dec 2026 12:58:49 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 53/56] WARNING:
 modpost: vmlinux: section mismatch in reference: kobject_synth_uevent+0x128
 (section: .text) -> initcall_level_names (section: .init.data)
Message-ID: <20261229124907.BVd2tGwd-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/auxclock-nanosleep
head:   d5affc603ede669f9b92c093144b37805e8fd384
commit: 71d360aedf8096bc6b4e057e545ba501ce06aa96 [53/56] drop
config: mips-randconfig-2002-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229124907.BVd2tGwd-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229124907.BVd2tGwd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229124907.BVd2tGwd-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: rcu_exp_sel_wait_wake+0x4f4 (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_exp_sel_wait_wake+0x53c (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_exp_sel_wait_wake+0x56c (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_nocb_cpu_toggle_offload+0x15c (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_nocb_cpu_toggle_offload+0x1a4 (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_nocb_cpu_toggle_offload+0x1e0 (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_gp_kthread+0xa4 (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_gp_kthread+0xd0 (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_gp_kthread+0xec (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_gp_fqs_loop+0x1d8 (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_gp_fqs_loop+0x250 (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_gp_fqs_loop+0x26c (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_nocb_rdp_deoffload+0x154 (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_nocb_rdp_deoffload+0x19c (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_nocb_rdp_deoffload+0x1d8 (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_nocb_cb_kthread+0x108 (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_nocb_cb_kthread+0x16c (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nocb_gp_wait+0x584 (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nocb_gp_wait+0x5cc (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nocb_gp_wait+0x5ec (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nocb_gp_sleep+0x54 (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nocb_gp_sleep+0x84 (section: .text) -> handle_vced (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nocb_gp_sleep+0x9c (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nsfs_export_open+0x3c (section: .text) -> frame_info_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sys_open_by_handle_at+0x540 (section: .text) -> frame_info_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: process_sysctl_arg+0x170 (section: .text) -> frame_info_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: start_this_handle+0x26c (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: wait_transaction_locked+0x68 (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xfs_alloc_small_error+0x28 (section: .text) -> trace_init_flags_sys_enter (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xfs_alloc_small_error+0x2c (section: .text) -> trace_init_flags_sys_enter (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xfs_alloc_vextent_check_args+0x4c4 (section: .text) -> trace_init_flags_sys_exit (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_xattr_stash_parentadd+0x38 (section: .text) -> detect_magic (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_xattr_stash_parentadd+0x3c (section: .text) -> detect_magic (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_xattr_stash_parentremove+0x38 (section: .text) -> early_parse_mem (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_xattr_stash_parentremove+0x3c (section: .text) -> early_parse_mem (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_dir_recover_dirblock+0x3c (section: .text) -> early_parse_memmap (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_dir_recover_dirblock+0x40 (section: .text) -> early_parse_memmap (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_dir_reset_fork+0x38 (section: .text) -> resource_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_dir_reset_fork+0x3c (section: .text) -> resource_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_parent_reset_dotdot+0x38 (section: .text) -> command_line (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_parent_reset_dotdot+0x3c (section: .text) -> command_line (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_dir_salvage_entry+0x38 (section: .text) -> bootmem_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_dir_salvage_entry+0x3c (section: .text) -> bootmem_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_adoption_reparent+0x38 (section: .text) -> setcoherentio (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_adoption_reparent+0x3c (section: .text) -> setcoherentio (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_xattr_replay_parentadd+0x38 (section: .text) -> __setup_str_early_parse_mem (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_xattr_replay_parentadd+0x3c (section: .text) -> __setup_str_early_parse_mem (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_xattr_replay_parentremove+0x38 (section: .text) -> __setup_early_parse_memmap (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_xattr_replay_parentremove+0x3c (section: .text) -> __setup_early_parse_memmap (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_parent_replay_parentadd+0x38 (section: .text) -> __setup_setcoherentio (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_parent_replay_parentadd+0x3c (section: .text) -> __setup_setcoherentio (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_xattr_replay_pptr_update+0x2a8 (section: .text) -> __setup_str_early_parse_memmap (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: trace_xrep_dir_stash_removename+0xe4 (section: .text) -> setnocoherentio (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_dir_replay_removename+0x1b4 (section: .text) -> bootcmdline_append (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_dir_salvage_entry+0x2f4 (section: .text) -> check_kernel_sections_mem (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_dir_reset_fork+0x1ac (section: .text) -> arch_mem_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_parent_replay_update+0x1f0 (section: .text) -> __setup_str_setcoherentio (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_parent_replay_update+0x258 (section: .text) -> __setup_setnocoherentio (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_parent_reset_dotdot+0x208 (section: .text) -> bootcmdline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rq_qos_wait+0xa8 (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: __io_cqring_wait+0x2fc (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: sbitmap_prepare_to_wait+0x5c (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: lineinfo_watch_read+0x164 (section: .text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: lineevent_read+0x140 (section: .text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: linereq_read+0x140 (section: .text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: devm_lcd_device_release+0x28 (section: .text) -> cpu_has_mfc0_count_bug (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_atomic_helper_commit_modeset_disables+0x3c (section: .text) -> set_raw_show_trace (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_fb_xfrm+0xe0 (section: .text) -> nol2parity (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_fb_xfrm+0x140 (section: .text) -> nol2parity (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_fb_xfrm+0x168 (section: .text) -> nol2parity (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_fb_xrgb8888_to_mono+0xb0 (section: .text) -> nol2parity (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_fb_xrgb8888_to_gray2+0xb0 (section: .text) -> nol2parity (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __drm_gem_shadow_plane_state_init+0x38 (section: .text) -> nol1parity (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_gem_create_shadow_plane_state+0x84 (section: .text) -> nol1parity (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __drm_gem_duplicate_shadow_plane_state+0x44 (section: .text) -> l1parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: drm_gem_duplicate_shadow_plane_state+0x9c (section: .text) -> l1parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: __drm_gem_destroy_shadow_plane_state+0x24 (section: .text) -> l2parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: drm_gem_destroy_shadow_plane_state+0x24 (section: .text) -> l2parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: __drm_helper_update_and_validate+0x1f8 (section: .text) -> __setup_nol1parity (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: drm_kms_helper_poll_init_release+0x24 (section: .text) -> trap_pm_init (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: drm_plane_helper_display_panic_screen+0x108 (section: .text) -> __setup_set_rdhwr_noopt (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: drm_atomic_test_dummy_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: drm_panic_helper_draw_screen_user_default+0x30 (section: .text) -> __setup_set_rdhwr_noopt (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: mipi_dbi_buf_copy+0x210 (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_mipi_dbi_crtc_helper_mode_valid+0x38 (section: .text) -> __setup_str_set_raw_show_trace (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: drm_mipi_dbi_connector_helper_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: komeda_kms_attach+0x17c (section: .text) -> trap_pm_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: komeda_kms_detach+0x34 (section: .text) -> trap_pm_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: panel_anbernic_td4310_get_mode+0x54 (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: boe_td4320_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: boe_tv101wum_ll2_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: hx83112a_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: hx83112b_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: ili7836a_get_modes+0x34 (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: ili9488_get_modes+0x3c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: lincoln_lcd197_panel_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: lg_ld070wx3_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: m9189_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: mot_panel_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: nt35532_get_modes+0x34 (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: nt36532_get_modes+0x34 (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: nt37700f_tianma_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: novatek_nt37801_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: nt51021_novatek_get_modes+0x34 (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: raydium_rm67200_get_modes+0x30 (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: raydium_rm69220_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: rm69380_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: renesas_r61307_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: renesas_r63419_get_modes+0x34 (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: renesas_r69328_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: ams581vf01_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: s6e3fc2x01_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: s6e3ha8_get_modes+0x34 (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: s6e8aa5x01_ams561ra01_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: sharp_panel_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: summit_get_modes+0x4c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: visionox_r66451_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: drm_sysfb_plane_helper_atomic_check+0xf0 (section: .text) -> nol2parity (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_sysfb_plane_helper_atomic_update+0x210 (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_sysfb_crtc_helper_mode_valid+0x38 (section: .text) -> __setup_str_set_raw_show_trace (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: drm_sysfb_connector_helper_get_modes+0x6c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: arcpgu_probe+0x100 (section: .text) -> trap_pm_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: arcpgu_remove+0x30 (section: .text) -> trap_pm_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pixpaper_connector_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: repaper_connector_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: repaper_plane_helper_atomic_update+0x260 (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: repaper_crtc_helper_mode_valid+0x38 (section: .text) -> __setup_str_set_raw_show_trace (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: st7920_primary_plane_atomic_check+0xfc (section: .text) -> nol2parity (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: st7920_primary_plane_atomic_update+0x37c (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: st7920_crtc_mode_valid+0x38 (section: .text) -> __setup_str_set_raw_show_trace (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: st7920_connector_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: ssd130x_primary_plane_atomic_check+0xfc (section: .text) -> nol2parity (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ssd130x_primary_plane_atomic_update+0x570 (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ssd132x_primary_plane_atomic_check+0xfc (section: .text) -> nol2parity (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ssd132x_primary_plane_atomic_update+0x3d8 (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ssd133x_primary_plane_atomic_update+0x27c (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ssd135x_primary_plane_atomic_update+0x1fc (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ssd130x_crtc_mode_valid+0x38 (section: .text) -> __setup_str_set_raw_show_trace (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: ssd130x_connector_get_modes+0x2c (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: gb_connection_put+0x210 (section: .text) -> init_vdso_image (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __lock_sock+0x8c (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: __skb_wait_for_more_packets+0x6c (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_udp_fail_queue_rcv_skb+0x38 (section: .text) -> __setup_str_dsp_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_udp_fail_queue_rcv_skb+0x3c (section: .text) -> __setup_str_dsp_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: nft_flow_offload_unbind+0x30c (section: .text) -> htw_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: inet_csk_accept+0x1b4 (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: udp_queue_rcv_one_skb+0x47c (section: .text) -> __setup_dsp_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: unix_wait_for_peer+0x68 (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: pn_socket_connect+0x1ec (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
>> WARNING: modpost: vmlinux: section mismatch in reference: kobject_synth_uevent+0x128 (section: .text) -> initcall_level_names (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: kobject_synth_uevent+0x130 (section: .text) -> initcall_level_names (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: init_uevent_argv+0xb4 (section: .text) -> __setup_str_debug_kernel (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: init_uevent_argv+0xb8 (section: .text) -> __setup_str_debug_kernel (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: alloc_uevent_skb+0x74 (section: .text) -> __setup_warn_bootconfig (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: alloc_uevent_skb+0x78 (section: .text) -> __setup_warn_bootconfig (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: uevent_net_init+0x134 (section: .text) -> __setup_str_rdinit_setup (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: uevent_net_init+0x13c (section: .text) -> __setup_str_rdinit_setup (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: logic_pio_trans_hwaddr+0x6c (section: .text) -> early_hostname (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: logic_pio_trans_hwaddr+0x74 (section: .text) -> early_hostname (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: logic_pio_trans_cpuaddr+0x7c (section: .text) -> __setup_str_early_hostname (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: logic_pio_trans_cpuaddr+0x80 (section: .text) -> __setup_str_early_hostname (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xfs_alloc_vextent_badargs+0x0 (section: .data) -> trace_init_flags_sys_exit (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: event_xfs_alloc_small_error+0xc (section: .data) -> trace_init_flags_sys_enter (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_dir_reset_fork+0x0 (section: .data) -> arch_mem_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_parent_reset_dotdot+0x0 (section: .data) -> bootcmdline_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_dir_salvage_entry+0x0 (section: .data) -> check_kernel_sections_mem (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_dir_stash_removename+0x0 (section: .data) -> setnocoherentio (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_dir_replay_removename+0x0 (section: .data) -> bootcmdline_append (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_xattr_replay_parentremove+0x0 (section: .data) -> __setup_str_early_parse_memmap (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_parent_replay_parentadd+0x0 (section: .data) -> __setup_str_setcoherentio (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_parent_replay_parentremove+0x0 (section: .data) -> __setup_setnocoherentio (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_xattr_stash_parentadd+0xc (section: .data) -> detect_magic (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_xattr_stash_parentremove+0xc (section: .data) -> early_parse_mem (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_dir_recover_dirblock+0xc (section: .data) -> early_parse_memmap (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_dir_reset_fork+0xc (section: .data) -> resource_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_parent_reset_dotdot+0xc (section: .data) -> command_line (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_dir_salvage_entry+0xc (section: .data) -> bootmem_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_adoption_reparent+0xc (section: .data) -> setcoherentio (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_xattr_replay_parentadd+0xc (section: .data) -> __setup_str_early_parse_mem (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_xattr_replay_parentremove+0xc (section: .data) -> __setup_early_parse_memmap (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_parent_replay_parentadd+0xc (section: .data) -> __setup_setcoherentio (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_clk_set_rate+0x0 (section: .data) -> topology_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_gb_connection_release+0x0 (section: .data) -> init_vdso_image (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_udp_fail_queue_rcv_skb+0x0 (section: .data) -> __setup_dsp_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: event_udp_fail_queue_rcv_skb+0xc (section: .data) -> __setup_str_dsp_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: io_range_mutex+0x20 (section: .data) -> __setup_early_hostname (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __wait_on_bit_lock+0x60 (section: .sched.text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: drm_kms_helper_exit+0x10 (section: .exit.text) -> set_rdhwr_noopt (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
