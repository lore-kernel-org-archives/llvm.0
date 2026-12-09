Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784334;
	b=MThqVEH4FutXt7zrR0DghX3fOmyDaNTHzYwvMqNcrmNGKLumZbAufgycEnPWZucHfKvK
	 mCamPd08dVRFoCImv3E6fphKmkUGUHf+3+e3lAD7/jv7eufaVFS3TU6ovpBRInd5MDj4i
	 +GT1qX2+e9ZZXc03N68t1xAt5c8NvAVzZjBd64U2u4KGCZLt4DrGZY2XzestEeZhOtgsM
	 E0MeoqeLxcdBt/tXBp1g9io7S8p9g7sKszxizVxtAWkAY3Qp/GnZQIZIRijccr4yNEE57
	 Wf2jmJqEVGukfNX0ECEV9+IhAhOXYHpZY25eqS0P/20Pj94WtNFxU8xCcx9pyqd0afQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784334;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=f735sz9kEjHn9FDcalZYU0khFn4FHaW/968Nd61o40A=;
	b=0U8bx+odCxLLhmgSjNp/cHu6/YcwPXoTSwHpO6XX2cfWoEvdzpc86S4AbfcXSEU36DgI
	 3lXNluMdKCKww7+Uz9CwKJIRfsADeZu/8VHSpjY7sS15PJfhfIb6SC5qxWRbAN5yRzdNe
	 68ZH+kdlAOwgsB33N9DDVCNSHPG/EmuWjyMqS4OY5rVHNl+8xBrWCsnjl6Du0w1uetUbW
	 NrDJ5nIfN2q1eOvQxBtNi9odHf/iWWTvhp94JHXvRejmQeSW23pOUeyQ3MSvQYocGExVh
	 NJHq5d7okQgORUbyRA75z+SxCNsZL3ycGdbHYFLnkx+Wf2NlKnNJWBfOmZhr6/rd9gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G2afsO6D;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927C6606A32D;
	Wed,  9 Dec 2026 02:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G2afsO6D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796784334; x=1828320334;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=f735sz9kEjHn9FDcalZYU0khFn4FHaW/968Nd61o40A=;
  b=G2afsO6DuVPzQZKe3Sg6W+dBGbGz/ItrIFo/UA62bqtFpGq20wIdpIYc
   T8ae/uuzA1SStJazt30YjKJMth4LDH2/HilZk2OqM0bwIjZp/ixvbDOmU
   XN2W/ooo/RfoiUKwjuEDHs5iiVRqyiVGAIc36lKEyCA33XYRu1CuBs3Bh
   fxcxabtFBwpLxAED0R0z+Ip8rzi/5AOgFZmLl43vdz4luwjOWi4Il+OZJ
   5XbfozEvNzyuKadSP7lizjF/tvN01tQDqmoe4CWkZK0/tb8HS3paMlyvs
   1FMqJUJpLU+pa5vKXuxnRYkHv0LHZl6G050QKtQpHLCqwGy5igPjTBhTr
   g==;
X-CSE-ConnectionGUID: XajykvAyStOAs0zuo3kMqQ==
X-CSE-MsgGUID: 1oB9v1NRTrCOAfBx9C6EwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5633865"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5633865"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 18:45:34 -0800
X-CSE-ConnectionGUID: vRdd1+PmQnmmpVjCOIQhOQ==
X-CSE-MsgGUID: abv/VW/jTZuwsIJfhkYONQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15266943"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 08 Dec 2026 18:45:30 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb7gO-0000000019L-1dxw;
	Wed, 09 Dec 2026 02:45:28 +0000
Date: Wed, 09 Dec 2026 03:44:44 +0100
From: kernel test robot <lkp@intel.com>
To: "Christoph =?utf-8?Q?B=C3=B6hmwalder"?= <christoph.boehmwalder@linbit.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 Jens Axboe <axboe@kernel.dk>
Subject: [linux-next:master 16870/18515]
 drivers/block/drbd/drbd_protocol.h:654:2: warning: field  within 'struct
 p_twopc_request' is less aligned than 'union p_twopc_request::(anonymous at
 drivers/block/drbd/drbd_protocol.h:654:2)' and is usually due to 'struct
 p_twopc_request' being packed, wh...
Message-ID: <20261209033830.p8L0Frod-lkp@intel.com>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git=
 master
head:   9506959bd8b31926e29de94eb4edadf4ff2b1653
commit: 0f9f9b83b2f99c9db645485f40ea0a56301a379a [16870/18515] drbd: remove=
 BROKEN for DRBD
config: arm-randconfig-2004-20261209 (https://download.01.org/0day-ci/archi=
ve/20261209/20261209033830.p8L0Frod-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5=
222e489298337fbb5876f8dcaf072c5cca)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261209/20261209033830.p8L0Frod-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209033830.p8L0Frod-lkp=
@intel.com/

All warnings (new ones prefixed by >>):

   In file included from drivers/block/drbd/drbd_main.c:38:
   In file included from drivers/block/drbd/drbd_int.h:30:
   In file included from drivers/block/drbd/drbd_config.h:10:
>> drivers/block/drbd/drbd_protocol.h:654:2: warning: field  within 'struct=
 p_twopc_request' is less aligned than 'union p_twopc_request::(anonymous a=
t drivers/block/drbd/drbd_protocol.h:654:2)' and is usually due to 'struct =
p_twopc_request' being packed, which can lead to unaligned accesses [-Wunal=
igned-access]
     654 |         union {
         |         ^
   1 warning generated.


vim +654 drivers/block/drbd/drbd_protocol.h

4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  638 =20
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  639  struct p_twopc_re=
quest {
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  640  	__be32 tid;  /* =
transaction identifier */
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  641  	union {
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  642  		struct { /* whe=
n DRBD_FF_2PC_V2 is set */
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  643  			__be32 flags;
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  644  			__be16 _pad;
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  645  			int8_t  s8_ini=
tiator_node_id;  /* initiator of the transaction */
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  646  			int8_t  s8_tar=
get_node_id;  /* target of the transaction (or -1) */
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  647  		};
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  648  		struct { /* ori=
ginal packet version */
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  649  			__be32 u32_ini=
tiator_node_id;  /* initiator of the transaction */
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  650  			__be32 u32_tar=
get_node_id;  /* target of the transaction (or -1) */
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  651  		};
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  652  	};
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  653  	__be64 nodes_to_=
reach;
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07 @654  	union {
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  655  		union { /* TWOP=
C_STATE_CHANGE */
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  656  			struct {    /*=
 P_TWOPC_PREPARE */
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  657  				__be64 _compa=
t_pad;
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  658  				__be32 mask;
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  659  				__be32 val;
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  660  			};
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  661  			struct { /* P_=
TWOPC_COMMIT */
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  662  				__be64 primar=
y_nodes;
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  663  				__be64 reacha=
ble_nodes; /* when TWOPC_HAS_RECHABLE flag is set */
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  664  			};
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  665  		};
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  666  		union {	 /* TWO=
PC_RESIZE */
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  667  			struct {    /*=
 P_TWOPC_PREP_RSZ */
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  668  				__be64 user_s=
ize;
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  669  				__be16 dds_fl=
ags;
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  670  			};
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  671  			struct {    /*=
 P_TWOPC_COMMIT	*/
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  672  				__be64 diskfu=
l_primary_nodes;
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  673  				__be64 expose=
d_size;
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  674  			};
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  675  		};
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  676  	};
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  677  } __packed;
4b86158126635d Christoph B=C3=B6hmwalder 2026-12-07  678 =20

:::::: The code at line 654 was first introduced by commit
:::::: 4b86158126635d9e3725329ddc46d57ccd0c9c77 drbd: extend wire protocol =
definitions for DRBD 9

:::::: TO: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>
:::::: CC: Jens Axboe <axboe@kernel.dk>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
