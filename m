Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134549;
	b=YCroJumKqeArQTkyB3WpKCJ+0Phj+KfIm1p1Osk6QOkk4S9jpsJhq52zFzx4+mH7ZCPM
	 6jd/Dhae8K/OF9KriQ5YwDja9nDGypQaJj9yT+HRU9e4GqmVtml0v1I1OuD5gcS6aOepw
	 c4K5kM8Ewx4y5oeoZ/etLFzfnxQFrkLOlaiWcg0tMJ9uW69+1WPdJMiVUldqhL90OqPcE
	 47LlZgL7tlNFBRTxwf7ZaUcxY7tssqUm4GWx/fyRqYnQMLh7dIGSyrgHJrDrOch/Z6SjQ
	 bkF/bG4pE15UzrIr+n4TAncKgMYZ5i7+KQ3M6lqctuALrzXOfbY5EV8BVhC35pY3YOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134549;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=iGCZ5icnQ8ONX/Xec32HvwtlLfenNis1OZL3L+Qw5hg=;
	b=Z7k99/xP0RTHlbIkIDMS2ZBVMP0TVg16kJbSObbkoSnx1ccQDqa6xBlkEpVQ64GNKAzh
	 Wgn9NwC7FfXJWv704C4CLKgsx5lSyLLMCTyH2ZVSCn/kIRxz9nUYnFvni2E5PzmwSdG+X
	 UXCRWaezrsW4gsu3FTwN5FsIWVekRkKDec/S+EXeF6q4HijNWyCQ3gmMfEwi2cfn4uOJw
	 WyJvm/v7Z3G2WP2i2pwpDC0Uu1DXdGYR7EOVRQeCjG0qkGnBK+Kgvtecf9SMJB5R841bj
	 3bx7XYxLhIRrAMRLhDy2ChUfAvyC5oNuB/AsmIRmbIwxSBy/OnhRvB9XmWwbiWHRFnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fFvDeQ5i;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0AB606A324;
	Thu, 24 Dec 2026 17:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0AB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fFvDeQ5i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798134549; x=1829670549;
  h=date:from:to:cc:subject:message-id;
  bh=iGCZ5icnQ8ONX/Xec32HvwtlLfenNis1OZL3L+Qw5hg=;
  b=fFvDeQ5i3avkS6PHmPFYMzqT4/YDZLccAhdlZOjIHuD588Cc+aRzNY0v
   4j/kX+pADFiwHv/FGGsaA0jsbN4APfgUseeDIPQYHC9swvxbdG+bvv6/7
   Gxgi3ww89u1/Ge2JZKVBJrC7jS9CEQHFhfK07ADaasngonGFM7dsW2Ftj
   fyfpiHfTOA9r0dhiFyK0D9yLozAUdBFZjaZo+1T3XtHCoeuzwpZF5dJ+t
   cI6V/7KJflQKzXydJuPYMhB51h0hr7oxOSh7hlK3fsym450dooLY257h2
   mryTSXtZa/Q6ck9nUiQr4XkXpyhkyRn5+5M4UiU2C7moKbUq1PSmh2+eZ
   w==;
X-CSE-ConnectionGUID: Wtpy3D0+Sf2YctZh4SHb3A==
X-CSE-MsgGUID: f3h1YO8ATbqxDAIYfLCIqA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7216653"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7216653"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 09:49:08 -0800
X-CSE-ConnectionGUID: LeiF3Y6tTmugdU0l5ZzN2A==
X-CSE-MsgGUID: kc6YTqTGQbucC6LT5Kjo5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="11161435"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 24 Dec 2026 09:49:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgmw3-000000001v1-46lZ;
	Thu, 24 Dec 2026 17:49:03 +0000
Date: Thu, 24 Dec 2026 18:48:22 +0100
From: kernel test robot <lkp@intel.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev
Subject: [miquelraynal:macronix/upstreaming/spi-mem-cycles 84/84]
 drivers/spi/spi-mem.c:613:7: warning: variable 'dummy_dtr' set but not used
Message-ID: <20261224184034.K4FctsRJ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/miquelraynal/linux-0day.git macronix/upstreaming/spi-mem-cycles
head:   f3ae4ecf33642ae2cfbdf230fab1a66d39f74d44
commit: f3ae4ecf33642ae2cfbdf230fab1a66d39f74d44 [84/84] spi: spi-mem: Drop the legacy dummy byte representation
config: arm-sama7_defconfig (https://download.01.org/0day-ci/archive/20261224/20261224184034.K4FctsRJ-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224184034.K4FctsRJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224184034.K4FctsRJ-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/spi/spi-mem.c:613:7: warning: variable 'dummy_dtr' set but not used [-Wunused-but-set-variable]
     613 |         bool dummy_dtr;
         |              ^
   1 warning generated.


vim +/dummy_dtr +613 drivers/spi/spi-mem.c

   590	
   591	/**
   592	 * spi_mem_exec_op() - Execute a memory operation
   593	 * @mem: the SPI memory
   594	 * @ro_op: the memory operation to execute (shall not be edited)
   595	 *
   596	 * Executes a memory operation.
   597	 *
   598	 * This function first checks that @ro_op is supported and then tries to
   599	 * execute it.
   600	 *
   601	 * Return: 0 in case of success, a negative error code otherwise.
   602	 */
   603	int spi_mem_exec_op(struct spi_mem *mem, const struct spi_mem_op *ro_op)
   604	{
   605		unsigned int tmpbufsize, xferpos = 0, totalxferlen = 0;
   606		struct spi_controller *ctlr = mem->spi->controller;
   607		struct spi_mem_op wr_op = *ro_op, *op = &wr_op;
   608		struct spi_transfer xfers[4] = { };
   609		struct spi_message msg;
   610		u8 *tmpbuf;
   611		int dummy_nbytes = 0;
   612		u8 dummy_buswidth;
 > 613		bool dummy_dtr;
   614		int ret;
   615	
   616		if (op->panic_write) {
   617			if (!spi_mem_controller_is_capable(ctlr, panic_write))
   618				return -EOPNOTSUPP;
   619	
   620			/*
   621			 * Only support panic writes if we'll go through .exec_op().
   622			 * The regular SPI path (spi_sync(), etc.) explicitly mentions
   623			 * that it can only be used from a context that may sleep, which
   624			 * is not the case on a kernel panic.
   625			 * If this changes in the future, this could be reworked, but
   626			 * for now this will have to do.
   627			 */
   628			if (WARN_ON_ONCE(!ctlr->mem_ops || !ctlr->mem_ops->exec_op))
   629				return -EOPNOTSUPP;
   630	
   631			if (spi_get_csgpiod(mem->spi, 0))
   632				return -EPERM;
   633	
   634			/* On panic IRQs are disabled so we cannot wait on locks */
   635			if (mutex_is_locked(&ctlr->bus_lock_mutex) ||
   636			    mutex_is_locked(&ctlr->io_mutex)) {
   637				return -EPERM;
   638			}
   639		}
   640	
   641		/* Make sure the operation frequency is correct before going futher */
   642		spi_mem_adjust_op_freq(mem, op);
   643	
   644		ret = spi_mem_check_op(op);
   645		if (ret)
   646			return ret;
   647	
   648		dev_vdbg(&mem->spi->dev,
   649			 "[cmd: %#04x][%dB addr: %#8llx][%u mode cycles][%u dummy cycles][%4dB %s] %d%c-%d%c-%d%c @%uHz\n",
   650			 op->cmd.opcode,
   651			 op->addr.nbytes, (op->addr.nbytes ? op->addr.val : 0),
   652			 op->dummy.nmodecycles, op->dummy.ncycles,
   653			 op->data.nbytes,
   654			 (op->data.nbytes ?
   655			  (op->data.dir == SPI_MEM_DATA_IN ? " read" : "write") :
   656			  "     "),
   657			 op->cmd.buswidth, op->cmd.dtr ? 'D' : 'S',
   658			 op->addr.buswidth, op->addr.dtr ? 'D' : 'S',
   659			 op->data.buswidth, op->data.dtr ? 'D' : 'S',
   660			 op->max_freq ? op->max_freq : mem->spi->max_speed_hz);
   661	
   662		if (!spi_mem_internal_supports_op(mem, op))
   663			return -EOPNOTSUPP;
   664	
   665		if (ctlr->mem_ops && ctlr->mem_ops->exec_op && !spi_get_csgpiod(mem->spi, 0)) {
   666			if (!op->panic_write) {
   667				ret = spi_mem_access_start(mem);
   668				if (ret)
   669					return ret;
   670			} else if (!pm_runtime_active(ctlr->dev.parent)) {
   671				return -EPERM;
   672			}
   673	
   674			trace_spi_mem_start_op(mem, op);
   675			ret = ctlr->mem_ops->exec_op(mem, op);
   676			trace_spi_mem_stop_op(mem, op);
   677	
   678			if (!op->panic_write)
   679				spi_mem_access_end(mem);
   680	
   681			/*
   682			 * Some controllers only optimize specific paths (typically the
   683			 * read path) and expect the core to use the regular SPI
   684			 * interface in other cases.
   685			 */
   686			if (!ret || (ret != -ENOTSUPP && ret != -EOPNOTSUPP)) {
   687				spi_mem_add_op_stats(ctlr->pcpu_statistics, op, ret);
   688				spi_mem_add_op_stats(mem->spi->pcpu_statistics, op, ret);
   689	
   690				return ret;
   691			}
   692	
   693			/* On panic write we can't fall back to the fallback SPI path */
   694			if (op->panic_write)
   695				return ret;
   696		}
   697	
   698		if (op->dummy.nmodecycles)
   699			return -EOPNOTSUPP;
   700	
   701		/*
   702		 * The regular SPI transfer path builds spi_transfer segments and can
   703		 * only express the dummy phase in bytes. Use the address width (or the
   704		 * command width when there is no address) and reject operations whose
   705		 * cycle count cannot be represented exactly.
   706		 */
   707		dummy_buswidth = spi_mem_compat_dummy_buswidth(op);
   708		dummy_nbytes = spi_mem_compat_dummy_nbytes(op);
   709		dummy_dtr = spi_mem_compat_dummy_dtr(op);
   710		if (dummy_nbytes < 0)
   711			return dummy_nbytes;
   712	
   713		tmpbufsize = op->cmd.nbytes + op->addr.nbytes + dummy_nbytes;
   714	
   715		/*
   716		 * Allocate a buffer to transmit the CMD, ADDR cycles with kmalloc() so
   717		 * we're guaranteed that this buffer is DMA-able, as required by the
   718		 * SPI layer.
   719		 */
   720		tmpbuf = kzalloc(tmpbufsize, GFP_KERNEL | GFP_DMA);
   721		if (!tmpbuf)
   722			return -ENOMEM;
   723	
   724		spi_message_init(&msg);
   725	
   726		tmpbuf[0] = op->cmd.opcode;
   727		xfers[xferpos].tx_buf = tmpbuf;
   728		xfers[xferpos].len = op->cmd.nbytes;
   729		xfers[xferpos].tx_nbits = op->cmd.buswidth;
   730		xfers[xferpos].speed_hz = op->max_freq;
   731		xfers[xferpos].dtr_mode = op->cmd.dtr;
   732		spi_message_add_tail(&xfers[xferpos], &msg);
   733		xferpos++;
   734		totalxferlen++;
   735	
   736		if (op->addr.nbytes) {
   737			int i;
   738	
   739			for (i = 0; i < op->addr.nbytes; i++)
   740				tmpbuf[i + 1] = op->addr.val >>
   741						(8 * (op->addr.nbytes - i - 1));
   742	
   743			xfers[xferpos].tx_buf = tmpbuf + 1;
   744			xfers[xferpos].len = op->addr.nbytes;
   745			xfers[xferpos].tx_nbits = op->addr.buswidth;
   746			xfers[xferpos].speed_hz = op->max_freq;
   747			xfers[xferpos].dtr_mode = op->addr.dtr;
   748			spi_message_add_tail(&xfers[xferpos], &msg);
   749			xferpos++;
   750			totalxferlen += op->addr.nbytes;
   751		}
   752	
   753		if (dummy_nbytes) {
   754			memset(tmpbuf + op->addr.nbytes + 1, 0xff, dummy_nbytes);
   755			xfers[xferpos].tx_buf = tmpbuf + op->addr.nbytes + 1;
   756			xfers[xferpos].len = dummy_nbytes;
   757			xfers[xferpos].tx_nbits = dummy_buswidth;
   758			xfers[xferpos].dummy_data = 1;
   759			xfers[xferpos].speed_hz = op->max_freq;
   760			xfers[xferpos].dtr_mode = spi_mem_op_is_dtr(op);
   761			spi_message_add_tail(&xfers[xferpos], &msg);
   762			xferpos++;
   763			totalxferlen += dummy_nbytes;
   764		}
   765	
   766		if (op->data.nbytes) {
   767			if (op->data.dir == SPI_MEM_DATA_IN) {
   768				xfers[xferpos].rx_buf = op->data.buf.in;
   769				xfers[xferpos].rx_nbits = op->data.buswidth;
   770			} else {
   771				xfers[xferpos].tx_buf = op->data.buf.out;
   772				xfers[xferpos].tx_nbits = op->data.buswidth;
   773			}
   774	
   775			xfers[xferpos].len = op->data.nbytes;
   776			xfers[xferpos].speed_hz = op->max_freq;
   777			xfers[xferpos].dtr_mode = op->data.dtr;
   778			spi_message_add_tail(&xfers[xferpos], &msg);
   779			xferpos++;
   780			totalxferlen += op->data.nbytes;
   781		}
   782	
   783		ret = spi_sync(mem->spi, &msg);
   784	
   785		kfree(tmpbuf);
   786	
   787		if (ret)
   788			return ret;
   789	
   790		if (msg.actual_length != totalxferlen)
   791			return -EIO;
   792	
   793		return 0;
   794	}
   795	EXPORT_SYMBOL_GPL(spi_mem_exec_op);
   796	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
