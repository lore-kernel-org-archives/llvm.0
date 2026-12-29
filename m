Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511927;
	b=iPKd2ADXmcNkY8z2ljJSu3FYyqkc19i7cnBPv8AR5Rn73jL+9vqjBpjmBkIGyZCXtMM1
	 IcoyQs6gX4MQXrqEOfZ/bvwybrdCo6SXh6YPzM3akrGR2+EmOUhrZTocXC7QzQ9nq2FtZ
	 jgWlVBJssDRJ9DBKkvp0hgX425/3qrtVhIkLm/geybX2nU3GEd6M2UW5wf46HAZ52xIc1
	 7cub6soobboV8KUZYjrwymkscJBWMV9c3Ehaf2InpYARBC+3kxOHABrRa4cTr2HwpLLVz
	 QDJb9JOV79mO1ZOVG22rO/2itGf8XzYjT+u4jTyXBUfeQ5Kr3bm8xxlgpP5qW7vRLuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511927;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=921+SqAO0pO2w+jmoyGwR/+esCIOUTbvj2Az8AIlxDs=;
	b=jv/VAZGi7rfQqRcN8dxf8vDvgt0Z8F/C7UFdPmHsVAlUQYFalNxvSvIEWiCnRXfrokWn
	 t3fQnWyLdc3sl1rxL7FlBpX4j1hMoobCAWQL0PVkC5l7DibKjjsGQzdfJ8ho/DbLleZG1
	 Z15osoRzSS7niQPF9O6lisZjdRvaDNaoyVfgK/drH8qibD4K6IukxksYPiinJ9qVOu69v
	 EmOVyimz1U3zmSd/jCryywPWA6NES2kj+08rw/BIwjVmFkRDxGIARoEVbh2BIdyrJmk6I
	 pvD7PO3mMut04uwaUROCyx4u/Tg9AoCh2zVXzxYUsqfio/szP3HfP36NVsEnjJ1P5ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cmxQE1RC;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8CB606A31F;
	Tue, 29 Dec 2026 02:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D8CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cmxQE1RC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798511926; x=1830047926;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=921+SqAO0pO2w+jmoyGwR/+esCIOUTbvj2Az8AIlxDs=;
  b=cmxQE1RCtY3np33+mrMWVn2Vz5XLdG+baMR1SIREDF43WJOYF3YwK1XT
   w5LEyo1qqRvxWDypKqg/eRWHcU4BRL3Oi6xZoWkxhfablhzqqCQVJRwp7
   VV1+eKWnt3Y1545/Yk6IQWHcOC5AB3uny7G64ccIeF4qZJKiKW2K+3LnP
   CxjPNOS48EB05ZSfJv5gKIRlj1V/q0hQnD4F+KQD5MHCm/oz/5bllvdy3
   f4T84aLD6p2tXMb7sg/IEb+j70ifXClCiKfN5SusruIgrrrA8qWMoiRrD
   qMGldD0EJg9caVBPkykBXrI+hUOrGR8+O+vZ5+cw+sQBMuJ2kO/WnRs3+
   w==;
X-CSE-ConnectionGUID: Uoa5J2x6TcuocrP7afb1wQ==
X-CSE-MsgGUID: zqM+PUw6RKqrFIEx0W7slw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7311748"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7311748"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 18:38:45 -0800
X-CSE-ConnectionGUID: MYZB/N3aR3CcLD3u/9s7bg==
X-CSE-MsgGUID: AT9tt1S0S1mSY1VuIyg4Lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="22003879"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 28 Dec 2026 18:38:44 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiN6m-0000000041P-2xDl;
	Tue, 29 Dec 2026 02:38:40 +0000
Date: Tue, 29 Dec 2026 03:38:14 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 53/56] WARNING:
 modpost: vmlinux: section mismatch in reference: kobject_synth_uevent+0xac
 (section: .text) -> ignore_unknown_bootoption (section: .init.text)
Message-ID: <20261229033027.NbXkwAl5-lkp@intel.com>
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
config: mips-randconfig-2002-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229033027.NbXkwAl5-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229033027.NbXkwAl5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229033027.NbXkwAl5-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: rcu_exp_sel_wait_wake+0x4f4 (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_exp_sel_wait_wake+0x53c (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_nocb_cpu_toggle_offload+0x15c (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_nocb_cpu_toggle_offload+0x1a4 (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_gp_kthread+0xa4 (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_gp_kthread+0xd0 (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_gp_fqs_loop+0x1d8 (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_gp_fqs_loop+0x250 (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_nocb_rdp_deoffload+0x154 (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_nocb_rdp_deoffload+0x19c (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rcu_nocb_cb_kthread+0x108 (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nocb_gp_wait+0x584 (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nocb_gp_wait+0x5cc (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nocb_gp_sleep+0x54 (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: nocb_gp_sleep+0x84 (section: .text) -> handle_vcei (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: audit_log_start+0x238 (section: .text) -> wait_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: audit_receive+0x1084 (section: .text) -> wait_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ep_poll_callback+0x290 (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: wait_for_dump_helpers+0x60 (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: start_this_handle+0x26c (section: .text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: wait_transaction_locked+0x68 (section: .text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: fuse_dev_wake_and_unlock+0x34 (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: fuse_notify_poll_wakeup+0xb4 (section: .text) -> __setup_str_wait_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: xfs_alloc_ag_vextent_small+0x480 (section: .text) -> trace_init_flags_sys_enter (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xlog_wait+0x40 (section: .text) -> wait_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xlog_wait+0x40 (section: .text) -> wait_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_xattr_stash_parentremove+0x38 (section: .text) -> usermem (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_xattr_stash_parentremove+0x3c (section: .text) -> usermem (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_dir_reset_fork+0x38 (section: .text) -> setup_rng_seed (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_dir_reset_fork+0x3c (section: .text) -> setup_rng_seed (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_dir_replay_createname+0x38 (section: .text) -> debugfs_mips (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_dir_replay_createname+0x3c (section: .text) -> debugfs_mips (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_dir_stash_removename+0x38 (section: .text) -> bootcmdline_scan_chosen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_dir_stash_removename+0x3c (section: .text) -> bootcmdline_scan_chosen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_xattr_replay_parentadd+0x38 (section: .text) -> __setup_early_parse_mem (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_xattr_replay_parentadd+0x3c (section: .text) -> __setup_early_parse_mem (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_parent_replay_parentadd+0x38 (section: .text) -> __setup_str_setnocoherentio (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_xrep_parent_replay_parentadd+0x3c (section: .text) -> __setup_str_setnocoherentio (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_xattr_stash_parentadd+0x178 (section: .text) -> detect_magic (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_xattr_stash_parentremove+0x178 (section: .text) -> early_parse_mem (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: xrep_xattr_replay_pptr_update+0x240 (section: .text) -> __setup_str_early_parse_mem (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_xattr_replay_pptr_update+0x2a8 (section: .text) -> __setup_early_parse_memmap (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_dir_salvage_entry+0x2f4 (section: .text) -> bootmem_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_dir_recover_dirblock+0x284 (section: .text) -> early_parse_memmap (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_dir_reset_fork+0x1ac (section: .text) -> resource_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_adoption_move+0x504 (section: .text) -> setcoherentio (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: xrep_parent_replay_update+0x1f0 (section: .text) -> __setup_setcoherentio (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: xrep_parent_reset_dotdot+0x208 (section: .text) -> command_line (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: rq_qos_wait+0xa8 (section: .text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __io_cqring_wait+0x2fc (section: .text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: sbitmap_prepare_to_wait+0x5c (section: .text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: devm_lcd_device_register+0x7c (section: .text) -> cpu_has_mfc0_count_bug (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: drm_atomic_helper_commit_modeset_disables+0x48 (section: .text) -> set_raw_show_trace (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_fb_xfrm+0xe0 (section: .text) -> l2parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: drm_fb_xfrm+0x140 (section: .text) -> l2parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: drm_fb_xfrm+0x168 (section: .text) -> l2parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: drm_fb_xrgb8888_to_mono+0xb0 (section: .text) -> l2parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: drm_fb_xrgb8888_to_gray2+0xb0 (section: .text) -> l2parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: __drm_gem_shadow_plane_state_init+0x38 (section: .text) -> l1parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: drm_gem_create_shadow_plane_state+0x84 (section: .text) -> l1parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: __drm_gem_duplicate_shadow_plane_state+0x44 (section: .text) -> nol2parity (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_gem_duplicate_shadow_plane_state+0x9c (section: .text) -> nol2parity (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __drm_helper_update_and_validate+0x1f8 (section: .text) -> __setup_str_nol2parity (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: drmm_kms_helper_poll_init+0x24 (section: .text) -> trap_pm_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_test_connector_helper_tv_get_modes_check+0xc4 (section: .text) -> __setup_str_nol1parity (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: mipi_dbi_buf_copy+0x64 (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_mipi_dbi_crtc_helper_mode_valid+0x38 (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: komeda_kms_attach+0x15c (section: .text) -> trap_pm_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: it6505_extcon_work+0xf8 (section: .text) -> __setup_str_set_raw_show_trace (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: it6505_irq_hpd+0x6cc (section: .text) -> __setup_str_set_raw_show_trace (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: lt8912_bridge_hpd_cb+0x30 (section: .text) -> __setup_str_set_raw_show_trace (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: ptn3460_bridge_attach+0xd0 (section: .text) -> __setup_str_set_raw_show_trace (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: sii902x_interrupt+0x80 (section: .text) -> __setup_str_set_raw_show_trace (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: analogix_dp_irq_thread+0x54 (section: .text) -> __setup_str_set_raw_show_trace (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: drm_sysfb_plane_helper_atomic_check+0xf0 (section: .text) -> l2parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: drm_sysfb_plane_helper_atomic_update+0x90 (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: drm_sysfb_crtc_helper_mode_valid+0x38 (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: arcpgu_probe+0x300 (section: .text) -> trap_pm_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: repaper_plane_helper_atomic_update+0x220 (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: repaper_crtc_helper_mode_valid+0x38 (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: st7920_primary_plane_atomic_check+0xfc (section: .text) -> l2parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: st7920_primary_plane_atomic_update+0xcc (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: st7920_crtc_mode_valid+0x38 (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: ssd130x_primary_plane_atomic_check+0xfc (section: .text) -> l2parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: ssd130x_primary_plane_atomic_update+0xcc (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ssd132x_primary_plane_atomic_check+0xfc (section: .text) -> l2parity (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: ssd132x_primary_plane_atomic_update+0xcc (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ssd133x_primary_plane_atomic_update+0xc4 (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ssd135x_primary_plane_atomic_update+0xc4 (section: .text) -> ulri_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ssd130x_crtc_mode_valid+0x38 (section: .text) -> __setup_set_raw_show_trace (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_gb_connection_create+0x28 (section: .text) -> init_vdso (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_gb_connection_create+0x2c (section: .text) -> init_vdso (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __lock_sock+0x8c (section: .text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __skb_wait_for_more_packets+0x6c (section: .text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: flow_block_cb_setup_simple+0xb4 (section: .text) -> htw_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: flow_indr_block_cb_alloc+0x48 (section: .text) -> htw_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_udp_fail_queue_rcv_skb+0x38 (section: .text) -> __setup_dsp_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __traceiter_udp_fail_queue_rcv_skb+0x3c (section: .text) -> __setup_dsp_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: netlink_table_grab+0x84 (section: .text) -> wait_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: inet_csk_accept+0x1b4 (section: .text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: udp_queue_rcv_one_skb+0x47c (section: .text) -> __setup_str_htw_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: unix_wait_for_peer+0x68 (section: .text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: x25_wait_for_connection_establishment+0x64 (section: .text) -> wait_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: x25_wait_for_data+0x64 (section: .text) -> wait_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: l2cap_sock_accept+0xa0 (section: .text) -> wait_disable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: pn_socket_connect+0x1ec (section: .text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: llcp_sock_accept+0xac (section: .text) -> wait_disable (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: kobject_synth_uevent+0xac (section: .text) -> ignore_unknown_bootoption (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: kobject_synth_uevent+0xec (section: .text) -> ignore_unknown_bootoption (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: kobject_synth_uevent+0xfc (section: .text) -> ignore_unknown_bootoption (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: kobject_synth_uevent+0x104 (section: .text) -> ignore_unknown_bootoption (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: kobject_synth_uevent+0x108 (section: .text) -> ignore_unknown_bootoption (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: kobject_synth_uevent+0x10c (section: .text) -> ignore_unknown_bootoption (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: kobject_synth_uevent+0x128 (section: .text) -> initcall_levels (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: kobject_synth_uevent+0x130 (section: .text) -> initcall_levels (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: init_uevent_argv+0xac (section: .text) -> __setup_str_debug_kernel (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: init_uevent_argv+0xb0 (section: .text) -> __setup_str_debug_kernel (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: init_uevent_argv+0xb4 (section: .text) -> __setup_debug_kernel (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: init_uevent_argv+0xb8 (section: .text) -> __setup_debug_kernel (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: alloc_uevent_skb+0x74 (section: .text) -> __setup_str_init_setup (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: alloc_uevent_skb+0x78 (section: .text) -> __setup_str_init_setup (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: uevent_net_init+0x134 (section: .text) -> __setup_rdinit_setup (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: uevent_net_init+0x13c (section: .text) -> __setup_rdinit_setup (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: logic_pio_to_hwaddr+0x98 (section: .text) -> early_hostname (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: logic_pio_to_hwaddr+0x9c (section: .text) -> early_hostname (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: logic_pio_trans_hwaddr+0x84 (section: .text) -> __setup_str_early_hostname (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: logic_pio_trans_hwaddr+0x88 (section: .text) -> __setup_str_early_hostname (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: logic_pio_trans_cpuaddr+0x7c (section: .text) -> __setup_early_hostname (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: logic_pio_trans_cpuaddr+0x80 (section: .text) -> __setup_early_hostname (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xfs_alloc_small_error+0x0 (section: .data) -> trace_init_flags_sys_enter (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_xattr_stash_parentadd+0x0 (section: .data) -> detect_magic (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_xattr_stash_parentremove+0x0 (section: .data) -> early_parse_mem (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_dir_recover_dirblock+0x0 (section: .data) -> early_parse_memmap (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_dir_reset_fork+0x0 (section: .data) -> resource_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_parent_reset_dotdot+0x0 (section: .data) -> command_line (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_dir_salvage_entry+0x0 (section: .data) -> bootmem_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_adoption_reparent+0x0 (section: .data) -> setcoherentio (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_xattr_replay_parentadd+0x0 (section: .data) -> __setup_str_early_parse_mem (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_xattr_replay_parentremove+0x0 (section: .data) -> __setup_early_parse_memmap (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_xrep_parent_replay_parentadd+0x0 (section: .data) -> __setup_setcoherentio (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_xattr_stash_parentremove+0xc (section: .data) -> usermem (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_dir_reset_fork+0xc (section: .data) -> setup_rng_seed (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_dir_replay_createname+0xc (section: .data) -> debugfs_mips (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_dir_stash_removename+0xc (section: .data) -> bootcmdline_scan_chosen (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_xattr_replay_parentadd+0xc (section: .data) -> __setup_early_parse_mem (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: event_xrep_parent_replay_parentadd+0xc (section: .data) -> __setup_str_setnocoherentio (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: event_gb_connection_create+0xc (section: .data) -> init_vdso (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __SCK__tp_func_udp_fail_queue_rcv_skb+0x0 (section: .data) -> __setup_str_htw_disable (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: event_udp_fail_queue_rcv_skb+0xc (section: .data) -> __setup_dsp_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: __wait_on_bit_lock+0x60 (section: .sched.text) -> __setup_wait_disable (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: drm_kms_helper_exit+0x10 (section: .exit.text) -> rdhwr_noopt (section: .init.data)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
