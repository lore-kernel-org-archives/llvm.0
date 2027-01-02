Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798872728;
	b=ulYspeQVddHSGuy4u4VB7j6vdWoswbwJiTbC5++SuYW+Ozu7aoGjpYAK+XYe8rC3lVm8
	 /8K0GAaPfGxtPjJvoDoIkQvSl7hJzTVFzfy+k7Lq1oGBeu9pid+8f7v3dk6OGYxjcWDCg
	 E7JLmReTFt8P/XouLeCUTR0S6QlLw5/GQIW66DgELW/O1CViMEyoy1wf9GkVOzx6Z0qJg
	 FRyWOIaKX0uw6MQamNvgsDvECvTMAGS5boKCQkiHorPCJZK51PD43iuAGIBOYshxIQ7B9
	 DEVb+dYUq+niyqdetEmjrL5SVLh1aCcZ37/rPjgPyxr38ave2Jt1YNC++kTs2Q04exw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798872728;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=RkZzgnGTw6lRuUHcvuxPO2vgAWdwNh6FQla1sBflvz4=;
	b=2zmBeiKJ2Q5CkmviKHQ9RwSOSkDCpPce/Zrji63k8VoZm2YfDeDRO+qJ1EEEVslJbYAO
	 dIdz2hzBQv//ylquw3w0pLDan8mvzs+aVVWH9aZnTvp9AuKKNk4xWTkv2XKZO3/m0wjNT
	 ID/oLOS9XRVWVJdf18phmiORTJRacSbsjngMXNYV34TYobz4+HYJaQUEL3aatNQof8VAf
	 8+pegtARredlRt2GVsEBE1wtm6eOmCN4LKiWpAyvazIeCoL2QpnkbOOgGFByxwO6HMhxE
	 ttdE7BjHswtX3dAFa9W3jMGZYKfKe/I8pZuYQY0Spq95pbAgiLUwiisJvBOOHsNXv1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SwCWXzTb;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BF4606A686;
	Sat,  2 Jan 2027 06:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BF4606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SwCWXzTb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798872728; x=1830408728;
  h=date:from:to:cc:subject:message-id;
  bh=RkZzgnGTw6lRuUHcvuxPO2vgAWdwNh6FQla1sBflvz4=;
  b=SwCWXzTbmPlsSMLBjT/8iGUFPlkgMrVYegmNKNFgDbN9yOVosOdC4+pJ
   958SNIKqVPqHNxwUDwyB6y2ayvrKJYjurIpBjtUdTNC5U32x+1175pKRK
   796he+19U2rET/C7lg/prcuVZH7pta6Nszu1IKxmZtcI6RGHKJc/g7bLV
   g8zbKaemZfZUrozjfOSdT2BZmK1wVXp2SR2lAIpunkSkAkuYNuQ2nVR/v
   O7CYwy7E9nlON0V2WoaEX2VokgIh9MS9gR4sDtlO/dHYxfJxX4Wr5F6tw
   l679Fn6dPQMjtJeijeYpLtFpRHvaqh8stYMQAlWude0+UbAs0yD0IJlQo
   Q==;
X-CSE-ConnectionGUID: QM8lZKllT56+GS125D0PTQ==
X-CSE-MsgGUID: KtV12CdkRMGN7HriqJWY0g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7558222"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7558222"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 22:52:05 -0800
X-CSE-ConnectionGUID: hdvwnHAjQKW4+NcYLiT7dw==
X-CSE-MsgGUID: vQ2fVqOMQ2W/7DotNE3CWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="18371409"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 01 Jan 2027 22:52:05 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjsyA-000000001AZ-00GG;
	Sat, 02 Jan 2027 06:52:02 +0000
Date: Sat, 02 Jan 2027 07:51:50 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 291/612] Warning:
 drivers/scsi/lpfc/lpfc_scsi.c:5511 function parameter 'vport' not described
 in 'lpfc_abort_check_iocb'
Message-ID: <20270102074328.lluYtlfH-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: d17b732e32ebd6e60800a4d35794d5ba9a59148c [291/612] scsi: Refactor locking in lpfc, qedi, qla, and scsi_debug
config: loongarch-defconfig (https://download.01.org/0day-ci/archive/20270102/20270102074328.lluYtlfH-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102074328.lluYtlfH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102074328.lluYtlfH-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/scsi/lpfc/lpfc_scsi.c:5511 function parameter 'vport' not described in 'lpfc_abort_check_iocb'
>> Warning: drivers/scsi/lpfc/lpfc_scsi.c:5511 function parameter 'lpfc_cmd' not described in 'lpfc_abort_check_iocb'
>> Warning: drivers/scsi/lpfc/lpfc_scsi.c:5511 function parameter 'iocb' not described in 'lpfc_abort_check_iocb'
>> Warning: drivers/scsi/lpfc/lpfc_scsi.c:5511 function parameter 'waitq' not described in 'lpfc_abort_check_iocb'
>> Warning: drivers/scsi/lpfc/lpfc_scsi.c:5511 function parameter 'ret' not described in 'lpfc_abort_check_iocb'
>> Warning: drivers/scsi/lpfc/lpfc_scsi.c:5511 expecting prototype for lpfc_abort_handler(). Prototype was for lpfc_abort_check_iocb() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
