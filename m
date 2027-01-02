Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873987;
	b=VMPzU/YFjt2Kb6r0gHU6jqGjKSeoTVmM5U559kkntbvobwm4EQBRQyVMy8q1FM6QOE73
	 z4R64dAwhIehEF9QFBPI3QUdtzRUZyz+nD3SSjM+E4JI7B9vOuQwk4o08uzn5GAentBJy
	 /51WafdxQDnmkSPP5GMMOtRn99ddwtDjYWj+RDOwRiIOKxhPm/VnRUNxMXQdzkWJBbnAZ
	 CXA09XLtf8K8AE9EN9JwigEV5qsPe/TSD+ZLGD3Y7sxv/7RnaB/EdtblOxX7s9bm4EFHJ
	 0kTiaRaFFs0ZyA0wAEIed1B1aZBEKH8zwDypjS78XNnJchPR5hJWjdEL+CjceDgX/qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873987;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=2eJj1PbHMWoHKALV831NZhNfup7ZLoGz+FBbZeLttN8=;
	b=ZYPSMaVSMKUXRpNjGLv+6yWMaxrw0YdKORiw5y3B6YeOuEDSCUskVDUAMpfFv1HlSovq
	 mVB/f3fEHQDfmvhUiy2FJXRkw7ATW4BkYq9Acp+xMzqt/mFQiLei+UKgJKa3pNRAi+pgF
	 mhrwyLc7Oif35w9IlcpGqJPxNROIqrNiJLHvJDjdwI81DtyVUJgkzdgbpa6Gt8phXoz/C
	 I5iY8jGcSqEbPPtYzU+Gxq5RjOZG/bQ+gaYHa2V4Aq/56jxa14n7e+uj2K9PTdIL10nJ9
	 TjU32fxBLYiBjPC/UPliWrG2sO7QsewpvK2d4GHzPBAmVq1Y1LrDCHpO6NrJPXlT/eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cnr2fmBh;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32947606A31F;
	Sat,  2 Jan 2027 07:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32947606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cnr2fmBh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798873987; x=1830409987;
  h=date:from:to:cc:subject:message-id;
  bh=2eJj1PbHMWoHKALV831NZhNfup7ZLoGz+FBbZeLttN8=;
  b=cnr2fmBhvisSRwSXre2Xd6nDxS+VdVSuwaRIubIor3dKHlcBx9fRzzBP
   CfsnNDHSE3ecEOGlOp+5xWaLz7mFg0bQbBPB4RWI7d0P1ne3L73gYck6F
   V7ngRXUelauZQvWL8AiQdutpp7sbfF3JU6pKI/7zW8W0X1qhgnv8QQvv2
   DyO8sv4T7vWLqqOy+MQHQ6Kt6Fyy1RL0ZNgEbhHhCVpsmmJIJsvZdZlEs
   me9bDBDS/YFpBbCXYMAk+3Fs0iw62NELMPHbLOGZyd6XW1GO9EGNQy6rx
   OYVlzslW0ffJnv+NKTwdtV4ehyHtbIR39HBkm11n0SvXvTPiaIb9/0CDT
   w==;
X-CSE-ConnectionGUID: V+/DlsuDTR6XzQ5nnzMHRw==
X-CSE-MsgGUID: jdwTTIgsTZ+4QGJ0+0ql3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7589305"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7589305"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 23:13:06 -0800
X-CSE-ConnectionGUID: XgvgXqzATkOHCzZkUrjd/Q==
X-CSE-MsgGUID: uPjwineiT46UMZyFirND1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="17862062"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 01 Jan 2027 23:13:04 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjtIU-000000001Ax-1HpY;
	Sat, 02 Jan 2027 07:13:02 +0000
Date: Sat, 02 Jan 2027 08:12:50 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 544/612] Warning:
 drivers/scsi/lpfc/lpfc_els.c:9617 function parameter 'phba' not described in
 'lpfc_els_timeout_collect'
Message-ID: <20270102080901.FPaWEy6q-lkp@intel.com>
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
commit: 08861e7f917c4e50d7a46a0f15b0aa2e26f4df41 [544/612] scsi: Replace __context_unsafe() with context annotations
config: loongarch-defconfig (https://download.01.org/0day-ci/archive/20270102/20270102080901.FPaWEy6q-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102080901.FPaWEy6q-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102080901.FPaWEy6q-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/scsi/lpfc/lpfc_els.c:9617 function parameter 'phba' not described in 'lpfc_els_timeout_collect'
>> Warning: drivers/scsi/lpfc/lpfc_els.c:9617 function parameter 'pring' not described in 'lpfc_els_timeout_collect'
>> Warning: drivers/scsi/lpfc/lpfc_els.c:9617 function parameter 'abort_list' not described in 'lpfc_els_timeout_collect'
>> Warning: drivers/scsi/lpfc/lpfc_els.c:9617 function parameter 'timeout' not described in 'lpfc_els_timeout_collect'
>> Warning: drivers/scsi/lpfc/lpfc_els.c:9617 function parameter 'els_command' not described in 'lpfc_els_timeout_collect'
>> Warning: drivers/scsi/lpfc/lpfc_els.c:9617 function parameter 'remote_ID' not described in 'lpfc_els_timeout_collect'
>> Warning: drivers/scsi/lpfc/lpfc_els.c:9617 function parameter 'ulp_command' not described in 'lpfc_els_timeout_collect'
>> Warning: drivers/scsi/lpfc/lpfc_els.c:9617 function parameter 'iotag' not described in 'lpfc_els_timeout_collect'
>> Warning: drivers/scsi/lpfc/lpfc_els.c:9617 expecting prototype for lpfc_els_timeout_handler(). Prototype was for lpfc_els_timeout_collect() instead
>> Warning: drivers/scsi/lpfc/lpfc_els.c:9757 function parameter 'phba' not described in 'lpfc_els_flush_collect_txcmpl'
>> Warning: drivers/scsi/lpfc/lpfc_els.c:9757 function parameter 'pring' not described in 'lpfc_els_flush_collect_txcmpl'
>> Warning: drivers/scsi/lpfc/lpfc_els.c:9757 function parameter 'abort_list' not described in 'lpfc_els_flush_collect_txcmpl'
>> Warning: drivers/scsi/lpfc/lpfc_els.c:9757 function parameter 'mbx_tmo_err' not described in 'lpfc_els_flush_collect_txcmpl'
>> Warning: drivers/scsi/lpfc/lpfc_els.c:9757 expecting prototype for lpfc_els_flush_cmd(). Prototype was for lpfc_els_flush_collect_txcmpl() instead
--
>> Warning: drivers/scsi/lpfc/lpfc_sli.c:12868 function parameter 'phba' not described in 'lpfc_sli_abort_taskmgmt_iocb'
>> Warning: drivers/scsi/lpfc/lpfc_sli.c:12868 function parameter 'iocbq' not described in 'lpfc_sli_abort_taskmgmt_iocb'
>> Warning: drivers/scsi/lpfc/lpfc_sli.c:12868 function parameter 'lpfc_cmd' not described in 'lpfc_sli_abort_taskmgmt_iocb'
>> Warning: drivers/scsi/lpfc/lpfc_sli.c:12868 function parameter 'abts_out' not described in 'lpfc_sli_abort_taskmgmt_iocb'
>> Warning: drivers/scsi/lpfc/lpfc_sli.c:12868 expecting prototype for lpfc_sli_abort_taskmgmt(). Prototype was for lpfc_sli_abort_taskmgmt_iocb() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
