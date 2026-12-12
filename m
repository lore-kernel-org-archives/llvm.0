Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050923;
	b=C87vzJfDuN/3XIxPnqjm4kvtN/58wEfeM6ONXYjySiS9tOPW3wrL6r8yQsxT5hdRblaP
	 cWTzoeZuXGdoHjc7vX5/mtWUihvm6xMax7I5LzAam2Zp8GsKY7Lu0BJlHnq73+FAlrA5d
	 4lO30FUQQsQYJMdBSpXvIvhGq9cjMj5zlGDm1hbPcZOGt6EB38l5RwGMozUcubpK4G+Pu
	 bVfYRBK6x/RIV+AtQBAdgN8I2E9oEk7m9mNY9TQ+jG/88BfsCUNqriONXJoZviSSktk9N
	 goahQDiipyOv48V1ktkHqN2xb5uUZHtA94GL0J68ROqnmQwBcFIbaM3jrdT/dgsxPGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050923;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=mC9gmoPqmdlMynNoS2zPDldMx2Dz0jnnB0RRTkNrwOk=;
	b=ZT5Eq5kTuSkDKO1trSLv2nSJ90LCrzt6FIq34UhBFakdoD6snghLg5Vjqjhizh/riy9u
	 6Xn5J7/Ys5N0CGGRuhHKjFOZ1Ua2UGu36JWmTzJghok0g0+e/ucte9fjc08/ip4S+Z5wt
	 NTNOkce1xX8GO7JrU6x+OyJnKE4HTr90fWUShUo9//1/TbNa6/mt4a1dcHxaxtVFuRh1/
	 smWN1ml2oA5I0fjCJzc5C4P76GN0NzE8AQHOhC51qzK8G9YdebhISaCf6RtOSz4jBRbgT
	 SDFte5ygS/BjgepIWuWIm7opB2zDtjhrlSxTpo21OO0ELyYOrvsTd8HCL5OPMMd9wEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LQrUf49U;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51593606A31A;
	Sat, 12 Dec 2026 04:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51593606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LQrUf49U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797050923; x=1828586923;
  h=date:from:to:cc:subject:message-id;
  bh=mC9gmoPqmdlMynNoS2zPDldMx2Dz0jnnB0RRTkNrwOk=;
  b=LQrUf49UJOS1WvLo7MMTbF+4Dyqb5wm4yzVpcFV9ebnN/uZk6XSWQ8QY
   bq8fU2GTKQx3PbuQf0yOkgY/gEezyXLohjPOkt5UPKzEERGo65lEvtNU4
   G0xSIoT747bOwtR+rinaMXdztInhYcYOtDsuc6EcG68rsrUa0LxfB3LvV
   OE6lelPqp4tlOhvR6Zkm/+G7kSJRGA7yl3SW2yPi48LFvIA+1jBqfpwl3
   zQfO2sIS5Tczauht1gTDSXiYHusHSQg34KqC1T+aEpo/qAiydF/GA61We
   a141cek/uXgFYsDuH7K+OatG54fXflmzW0n16h+A1yUzjjG0y+fVZq5mG
   g==;
X-CSE-ConnectionGUID: PaEOxa5qSyufAonUjip9iw==
X-CSE-MsgGUID: wD3LuLqNQTOt+4paIViE6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6054022"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6054022"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 20:48:42 -0800
X-CSE-ConnectionGUID: vXUHevbKRwe8nqxjXmishg==
X-CSE-MsgGUID: LkJ0fX0HSD2J0cxbx2QQ+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16052570"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 11 Dec 2026 20:48:40 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcF2D-0000000026c-3zNP;
	Sat, 12 Dec 2026 04:48:37 +0000
Date: Sat, 12 Dec 2026 05:48:36 +0100
From: kernel test robot <lkp@intel.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [linux-next:master 10762/20321] vmlinux.o: warning: objtool:
 bmi323_read_raw(): unexpected end of section .text.bmi323_read_raw
Message-ID: <20261212053950.k0iqQdgu-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
commit: 2eacc75d7040580a540952f9d2eaee60fbe072a1 [10762/20321] iio: imu: bmi323: check the config fields used as table indices
config: loongarch-randconfig-2000-20261211 (https://download.01.org/0day-ci/archive/20261212/20261212053950.k0iqQdgu-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212053950.k0iqQdgu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212053950.k0iqQdgu-lkp@intel.com/

All warnings (new ones prefixed by >>):

   vmlinux.o: warning: objtool: __efistub_efi_boot_kernel() falls through to next function __efistub_exit_boot_func()
>> vmlinux.o: warning: objtool: bmi323_read_raw(): unexpected end of section .text.bmi323_read_raw

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
