Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891053;
	b=BpseqpiYY4PCaD3OSwXAFgnYPiv8NezGB5O6H38ysEVYuRk9Wgy7THkeuWhKcS/JznwR
	 kkGaeHjLT7BcrrqEPXk3fJ5F6ddCHKOpdfgEIo0B+pxRu3PmlXiChXG70y+E4XpithmVI
	 8p/eC0Pc5aZsZ8/POi+PHh84ieQmd7S/4Ncwsn2vYh4Pv11XO52mbwOAczNHFUPTVgnma
	 G5OLGRlTZOCK/GI8y7mNIRyL3OzXVbAJY4w/VykHed6PQvIPazMBuSH4/vM6T9S9QdiBk
	 DbZ10vjUUbqGCQDS3ap9dH74ZTEdGzqQ1kQcXi51bLnM5RIny3s7hwdFamJ3x3DJvwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891053;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oawJvTtCp+VQ3MTz4fLDAdg6UqezuiJcVcOHZ2v5sms=;
	b=vuarL9HOZ3XGZEfEfZwOKtgT9BtQc67NjYcY577jYhzX++iCoGTUIBpKekKmgH8tm9pr
	 ss0FdinHrwaA8yjN/uW6No+4r00RzP4NzoAam7yDYVky2uUL4obBr/AIQrG5gevJjB7sW
	 i4ficYQeJuoIQXHEj+42hR0NHc2y82QPTa7XYF9q+CtuqxjT+k9igp9VHrzR7V418XfZE
	 Rc8u3xNpGWCsJ6v8lSuc1bU9JtgsoilAhbatEUawmKNHWlfQ555q3Iv3D3RxfeqA+0Yco
	 RZ1v/yMagKuWazy+XNI5y9fh/KbeO6vE8CCeadsnHe2uQBG9InCAmmaGM6auJFZXm5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gyid535k;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E7A606A31A;
	Thu, 10 Dec 2026 08:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7E7A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gyid535k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796891053; x=1828427053;
  h=date:from:to:cc:subject:message-id;
  bh=oawJvTtCp+VQ3MTz4fLDAdg6UqezuiJcVcOHZ2v5sms=;
  b=Gyid535kf9C3dOvKqp1DGlrj5s2Se8u8CZcUzmml7HpydpPvP5QQzqMf
   r5vd/yrdr6Rubo1vqqFpVSX7esi6JxHwKIuBraAQpz8fQ23Cl5V/rA51C
   b9PTnPkbNRJH4iPI5Z4pfXI4P7XFPS2QA9UQUkmwrRfNnpyfAwHqyUrcW
   jLxBBNnQV65Jwqe0YH6kVeMTSi1sMT307JiKwtcgGhrCmlG+ZhCD0/y2F
   tVOHMSgpsrX8xhx9+vAF+d/o16/hj8FhVSNhsusUt2n92Bhp983Xk7icT
   sJTySOKdYr0Gk+d4XV6T7tyZ11kjw53imuoYdwUxcsJ50C8YoDmoQiANv
   g==;
X-CSE-ConnectionGUID: 2h46Cx0VQGK4VLPx08KzsA==
X-CSE-MsgGUID: mvpRYYTBQ9K0EjMs0XTPew==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5799506"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5799506"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:24:12 -0800
X-CSE-ConnectionGUID: Zbb6k56kRTq55kF2atiQog==
X-CSE-MsgGUID: uxAFcuxBRb+sjzZdf2n7Nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15474685"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 10 Dec 2026 00:24:10 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbZRf-000000005GJ-2Ord;
	Thu, 10 Dec 2026 08:24:07 +0000
Date: Thu, 10 Dec 2026 16:23:06 +0800
From: kernel test robot <lkp@intel.com>
To: Sven Peter <sven@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 Janne Grunau <j@jannau.net>
Subject: [asahilinux:bits/270-thunderbolt 17/18]
 drivers/thunderbolt/apple.c:815:50: error: incomplete definition of type
 'struct typec_thunderbolt_switch_data'
Message-ID: <20261210160949.oI5897al-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/AsahiLinux/linux bits/270-thunderbolt
head:   ca075c627e0fa830154fa90215f561cb783a165d
commit: d02d44ad183351c9c8fea9f10e98bfa870b48787 [17/18] thunderbolt: Add Apple Silicon support
config: um-allmodconfig (https://download.01.org/0day-ci/archive/20261210/20261210160949.oI5897al-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210160949.oI5897al-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210160949.oI5897al-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/thunderbolt/apple.c:82:
   In file included from include/linux/interrupt.h:11:
   In file included from include/linux/hardirq.h:11:
   In file included from arch/um/include/asm/hardirq.h:24:
   In file included from include/linux/irq.h:20:
   In file included from include/linux/io.h:12:
   In file included from arch/um/include/asm/io.h:24:
   include/asm-generic/io.h:1209:55: warning: performing pointer arithmetic on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
    1209 |         return (port > MMIO_UPPER_LIMIT) ? NULL : PCI_IOBASE + port;
         |                                                   ~~~~~~~~~~ ^
   drivers/thunderbolt/apple.c:809:22: warning: declaration of 'struct typec_thunderbolt_switch_data' will not be visible outside of this function [-Wvisibility]
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:811:27: error: call to undeclared function 'typec_thunderbolt_switch_get_drvdata'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     811 |         struct apple_cio *acio = typec_thunderbolt_switch_get_drvdata(sw);
         |                                  ^
   drivers/thunderbolt/apple.c:811:27: note: did you mean 'typec_switch_get_drvdata'?
   include/linux/usb/typec_mux.h:41:7: note: 'typec_switch_get_drvdata' declared here
      41 | void *typec_switch_get_drvdata(struct typec_switch_dev *sw);
         |       ^
   drivers/thunderbolt/apple.c:811:20: error: incompatible integer to pointer conversion initializing 'struct apple_cio *' with an expression of type 'int' [-Wint-conversion]
     811 |         struct apple_cio *acio = typec_thunderbolt_switch_get_drvdata(sw);
         |                           ^      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/thunderbolt/apple.c:815:50: error: incomplete definition of type 'struct typec_thunderbolt_switch_data'
     815 |         dev_dbg(acio->dev, "set cable state: %d\n", data->state);
         |                                                     ~~~~^
   include/linux/dev_printk.h:165:39: note: expanded from macro 'dev_dbg'
     165 |         dynamic_dev_dbg(dev, dev_fmt(fmt), ##__VA_ARGS__)
         |                                              ^~~~~~~~~~~
   include/linux/dynamic_debug.h:285:19: note: expanded from macro 'dynamic_dev_dbg'
     285 |                            dev, fmt, ##__VA_ARGS__)
         |                                        ^~~~~~~~~~~
   include/linux/dynamic_debug.h:261:59: note: expanded from macro '_dynamic_func_call'
     261 |         _dynamic_func_call_cls(_DPRINTK_CLASS_DFLT, fmt, func, ##__VA_ARGS__)
         |                                                                  ^~~~~~~~~~~
   include/linux/dynamic_debug.h:259:65: note: expanded from macro '_dynamic_func_call_cls'
     259 |         __dynamic_func_call_cls(__UNIQUE_ID(ddebug), cls, fmt, func, ##__VA_ARGS__)
         |                                                                        ^~~~~~~~~~~
   include/linux/dynamic_debug.h:231:15: note: expanded from macro '__dynamic_func_call_cls'
     231 |                 func(&id, ##__VA_ARGS__);                       \
         |                             ^~~~~~~~~~~
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:817:14: error: incomplete definition of type 'struct typec_thunderbolt_switch_data'
     817 |         switch (data->state) {
         |                 ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:818:7: error: use of undeclared identifier 'TYPEC_THUNDERBOLT_SWITCH_OFF'
     818 |         case TYPEC_THUNDERBOLT_SWITCH_OFF:
         |              ^
   drivers/thunderbolt/apple.c:821:7: error: use of undeclared identifier 'TYPEC_THUNDERBOLT_SWITCH_TBT'
     821 |         case TYPEC_THUNDERBOLT_SWITCH_TBT:
         |              ^
   drivers/thunderbolt/apple.c:824:11: error: incomplete definition of type 'struct typec_thunderbolt_switch_data'
     824 |                 if (data->tbt.cable_mode & TBT_CABLE_ACTIVE_PASSIVE) {
         |                     ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:826:14: error: incomplete definition of type 'struct typec_thunderbolt_switch_data'
     826 |                         if (!(data->tbt.cable_mode & TBT_CABLE_LINK_TRAINING))
         |                               ~~~~^
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:830:23: error: incomplete definition of type 'struct typec_thunderbolt_switch_data'
     830 |                 if (TBT_ADAPTER(data->tbt.device_mode))
         |                                 ~~~~^
   include/linux/usb/typec_tbt.h:29:48: note: expanded from macro 'TBT_ADAPTER'
      29 | #define TBT_ADAPTER(_vdo_)              FIELD_GET(BIT(16), _vdo_)
         |                                                            ^~~~~
   include/linux/bitfield.h:177:31: note: expanded from macro 'FIELD_GET'
     177 |                 __BF_FIELD_CHECK_REG(_mask, _reg, "FIELD_GET: ");       \
         |                                             ^~~~
   include/linux/bitfield.h:80:24: note: expanded from macro '__BF_FIELD_CHECK_REG'
      80 |                          __bf_cast_unsigned(reg, ~0ull),                \
         |                                             ^~~
   note: (skipping 3 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/compiler_types.h:702:22: note: expanded from macro 'compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                             ^~~~~~~~~
   include/linux/compiler_types.h:690:23: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |                              ^~~~~~~~~
   include/linux/compiler_types.h:682:9: note: expanded from macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:830:23: error: incomplete definition of type 'struct typec_thunderbolt_switch_data'
     830 |                 if (TBT_ADAPTER(data->tbt.device_mode))
         |                                 ~~~~^
   include/linux/usb/typec_tbt.h:29:48: note: expanded from macro 'TBT_ADAPTER'
      29 | #define TBT_ADAPTER(_vdo_)              FIELD_GET(BIT(16), _vdo_)
         |                                                            ^~~~~
   include/linux/bitfield.h:177:31: note: expanded from macro 'FIELD_GET'
     177 |                 __BF_FIELD_CHECK_REG(_mask, _reg, "FIELD_GET: ");       \
         |                                             ^~~~
   include/linux/bitfield.h:80:24: note: expanded from macro '__BF_FIELD_CHECK_REG'
      80 |                          __bf_cast_unsigned(reg, ~0ull),                \
         |                                             ^~~
   note: (skipping 3 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
   include/linux/compiler_types.h:702:22: note: expanded from macro 'compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |                             ^~~~~~~~~
   include/linux/compiler_types.h:690:23: note: expanded from macro '_compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |                              ^~~~~~~~~
   include/linux/compiler_types.h:682:9: note: expanded from macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   drivers/thunderbolt/apple.c:809:22: note: forward declaration of 'struct typec_thunderbolt_switch_data'
     809 |                                     const struct typec_thunderbolt_switch_data *data)
         |                                                  ^
   drivers/thunderbolt/apple.c:830:23: error: incomplete definition of type 'struct typec_thunderbolt_switch_data'
     830 |                 if (TBT_ADAPTER(data->tbt.device_mode))
         |                                 ~~~~^
   include/linux/usb/typec_tbt.h:29:48: note: expanded from macro 'TBT_ADAPTER'
      29 | #define TBT_ADAPTER(_vdo_)              FIELD_GET(BIT(16), _vdo_)
         |                                                            ^~~~~


vim +815 drivers/thunderbolt/apple.c

   795	
   796	/**
   797	 * apple_cio_tbt_switch_set - Handle a USB4/Thunderbolt cable transition
   798	 * @sw: USB4/Thunderbolt switch
   799	 * @data: New cable state and negotiated cable details
   800	 *
   801	 * Translate the cable details into the Apple host-router representation and
   802	 * synchronously power ACIO up or down. The Type-C PD driver must configure
   803	 * the PHY before an active transition and must request the inactive state
   804	 * before shutting the PHY down.
   805	 *
   806	 * Return: 0 on success or a negative error code on failure.
   807	 */
   808	static int apple_cio_tbt_switch_set(struct typec_thunderbolt_switch_dev *sw,
   809					    const struct typec_thunderbolt_switch_data *data)
   810	{
   811		struct apple_cio *acio = typec_thunderbolt_switch_get_drvdata(sw);
   812	
   813		guard(mutex)(&acio->lock);
   814	
 > 815		dev_dbg(acio->dev, "set cable state: %d\n", data->state);
   816	
   817		switch (data->state) {
   818		case TYPEC_THUNDERBOLT_SWITCH_OFF:
   819			acio->target_cable_info = 0;
   820			break;
   821		case TYPEC_THUNDERBOLT_SWITCH_TBT:
   822			acio->target_cable_info = TB_VSE_CAP_APPLE_CABLE_INFO_PRESENT;
   823			acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_TBT2_3;
   824			if (data->tbt.cable_mode & TBT_CABLE_ACTIVE_PASSIVE) {
   825				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ACTIVE_CABLE;
   826				if (!(data->tbt.cable_mode & TBT_CABLE_LINK_TRAINING))
   827					acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_BIDIR_LSRX;
   828			}
   829			/* bit 16 of the Device Discover Mode VDO is 1 for a legacy TBT2 adapter */
   830			if (TBT_ADAPTER(data->tbt.device_mode))
   831				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_LEGACY_ADAPTER;
   832			if (TBT_CABLE_SPEED(data->tbt.cable_mode) == TBT_CABLE_10_AND_20GBPS)
   833				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_20_GBPS;
   834			if (data->orientation == TYPEC_ORIENTATION_REVERSE)
   835				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ORIENTATION_REVERSE;
   836			dev_dbg(acio->dev,
   837				"TBT cable: cable_mode 0x%x, device_mode 0x%x, enter_vdo 0x%x, orientation %d -> cable info 0x%x\n",
   838				data->tbt.cable_mode, data->tbt.device_mode,
   839				data->tbt.enter_vdo, data->orientation,
   840				acio->target_cable_info);
   841			break;
   842		case TYPEC_THUNDERBOLT_SWITCH_USB4:
   843			acio->target_cable_info = TB_VSE_CAP_APPLE_CABLE_INFO_PRESENT;
   844			if (FIELD_GET(EUDO_CABLE_TYPE_MASK, data->usb4.eudo) != EUDO_CABLE_TYPE_PASSIVE)
   845				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ACTIVE_CABLE;
   846			if (FIELD_GET(EUDO_CABLE_SPEED_MASK, data->usb4.eudo) == EUDO_CABLE_SPEED_USB4_GEN3)
   847				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_20_GBPS;
   848			if (data->orientation == TYPEC_ORIENTATION_REVERSE)
   849				acio->target_cable_info |= TB_VSE_CAP_APPLE_CABLE_INFO_ORIENTATION_REVERSE;
   850			dev_dbg(acio->dev, "USB4 cable: eudo 0x%x, orientation %d -> cable info 0x%x\n",
   851				data->usb4.eudo, data->orientation, acio->target_cable_info);
   852			break;
   853		}
   854	
   855		if (acio->target_cable_info == acio->current_cable_info)
   856			return 0;
   857	
   858		/*
   859		 * Transitions between different cables without a shutdown inbetween are invalid and can
   860		 * only happen when there's a bug inside the Type-C PD driver. If we tried such a
   861		 * transition, ACIO would crash and then trigger some watchdog that would reset the entire
   862		 * SoC a few seconds later. Shutting down instead only makes the connected device not work
   863		 * but we should be able to recover once the next cable is plugged in.
   864		 */
   865		if (acio->current_cable_info && acio->target_cable_info) {
   866			dev_err(acio->dev,
   867				"Invalid cable transition from 0x%x to 0x%x, shutting down instead\n",
   868				acio->current_cable_info, acio->target_cable_info);
   869			acio->target_cable_info = 0;
   870		}
   871	
   872		/*
   873		 * Bring up or power down the ACIO complex
   874		 * current_cable_info will be updated in the start/stop functions
   875		 */
   876		if (acio->target_cable_info)
   877			return apple_cio_start(acio);
   878	
   879		apple_cio_stop(acio);
   880		return 0;
   881	}
   882	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
