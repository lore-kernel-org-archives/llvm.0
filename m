Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032212;
	b=ToNn7z/3ew0ZmnbFzrKg6lN2j/f4QdC7kt6Dhwr+I5x3Frvo1b9xeG5/dvMiCpY0ZXo5
	 M0PE+UtVT6G4VskWE10q3yLzhfDt+j6eq6tgJawvJUE4eICC6NaT9Oi/iIrOh3kDRPSyT
	 Hsg9YX0rrZplPz3OE2hw0F5jYi+ApcPZbxKhMBjwYTUhIVTwvlEwykG7kO8kJkE0qP6ku
	 7faO5Gerrup7SsnF5dCSoI5wU4Iv2ZfpZ18qAyI00q5J7AU+W0G79kfED0oBZDcsoni9p
	 YQ2WIhqGw6lbsf8Ggt/tpeTaDOSWlBMO6+n3tiMSazNUkHyMvaWHx+1DfKLs9SMF25w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032212;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=XEE8L5z7Vmu54uJlvdyrToc8VAPrXemoF8Pa6xbQPr4=;
	b=Jhuy4S7Is5nKhCFCCGF6d8zT456YUffRbiZPmKTn8MpMe0jwXFWXefQLet5FKdPtw6AP
	 eRG3WkA4z4Dg6M5Uh3SWTJ+Bw4qoBZohDBHBIUtvKe/8KchE8zsf9r50VZj2MkSPcCtPZ
	 h+kJ1BlgKEpa921spq5WJfVFdHOJUXtskVfUgd3DvQin53bnf/BXxGDVxuT8KoEzKOCLh
	 /Ozdxav1QwmrkNITG5RpMggJduPao+OSkz5qywOK48zjsP112LFd7X/n0zUDJ6LQsWP7F
	 C9FP/t7L+VI563AkGdyytlU7t1mjQ/RgjzI/lojDWA18KSri88PXz1Po7AsxgWTNKDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NGuiXP1R;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ADD606A33C;
	Wed, 23 Dec 2026 13:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07ADD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NGuiXP1R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798032212; x=1829568212;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=XEE8L5z7Vmu54uJlvdyrToc8VAPrXemoF8Pa6xbQPr4=;
  b=NGuiXP1RsJ+VsAvzXO8BFxtFge6tSHA/TrtF2b6Xz8pvTccvGa2Vol0r
   DYSL2XjKPJER8C1PFQ+2+AlfnZLNjWccWIj/GvSzhXUC5OQlGGGfks0EP
   4enqd3c8kVYqdMdC1F0dpbUUaQNw4DZtQxzaGLAVnkHXMjxrGc4glTiWd
   OlAvIhy7lyG/3LOLm+foSgPuiFCYXT2s1P0wB3jsfnHYY8lrvrX1JiC8s
   Hd9uF3Pl3etltrb/lqbVOgoZUezre/ureICdiSN23gewkjkSFYv4KHExD
   vy8u19R2k2sIxRgI5CgFYtob867aOfVG1JdX1GziyQO/hzbH7vHmftDnA
   Q==;
X-CSE-ConnectionGUID: NQSLRVDATc+9xAp8ohNN7Q==
X-CSE-MsgGUID: 8XPJr5ATQfi/JrYcD/ZNAg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7121056"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7121056"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 05:23:30 -0800
X-CSE-ConnectionGUID: F/wsufqKQOmIZ0QfHTIm9w==
X-CSE-MsgGUID: YNIJIiCvTcOYQghS0WjfhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19620860"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 23 Dec 2026 05:23:28 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgMJS-000000001Jt-38iX;
	Wed, 23 Dec 2026 13:23:26 +0000
Date: Wed, 23 Dec 2026 14:22:41 +0100
From: kernel test robot <lkp@intel.com>
To: Mike Snitzer <snitzer@kernel.org>, Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH] NFS: Commit O_DIRECT writes to the DS when the layout
 came late
Message-ID: <20261223141737.D1d2KWph-lkp@intel.com>
References: <20261223025404.99246-1-snitzer@kernel.org>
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
Content-Disposition: inline
In-Reply-To: <20261223025404.99246-1-snitzer@kernel.org>

Hi Mike,

kernel test robot noticed the following build errors:

[auto build test ERROR on 089be476fb959ce5a348be492fbb8b707e976f7e]

url:    https://github.com/intel-lab-lkp/linux/commits/Mike-Snitzer/NFS-Commit-O_DIRECT-writes-to-the-DS-when-the-layout-came-late/20261222-215403
base:   089be476fb959ce5a348be492fbb8b707e976f7e
patch link:    https://lore.kernel.org/r/20261223025404.99246-1-snitzer%40kernel.org
patch subject: [PATCH] NFS: Commit O_DIRECT writes to the DS when the layout came late
config: hexagon-defconfig (https://download.01.org/0day-ci/archive/20261223/20261223141737.D1d2KWph-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223141737.D1d2KWph-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223141737.D1d2KWph-lkp@intel.com/

All errors (new ones prefixed by >>):

>> fs/nfs/direct.c:790:35: error: no member named 'ops' in 'struct pnfs_ds_commit_info'
     790 |         if (hdr->lseg && !dreq->ds_cinfo.ops)
         |                           ~~~~~~~~~~~~~~ ^
   1 error generated.


vim +790 fs/nfs/direct.c

   765	
   766	static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
   767	{
   768		struct nfs_direct_req *dreq = hdr->dreq;
   769		struct nfs_commit_info cinfo;
   770		struct inode *inode = dreq->inode;
   771		int flags = NFS_ODIRECT_DONE;
   772	
   773		trace_nfs_direct_write_completion(dreq);
   774	
   775		nfs_init_cinfo_from_dreq(&cinfo, dreq);
   776	
   777		spin_lock(&dreq->lock);
   778		if (test_bit(NFS_IOHDR_REDO, &hdr->flags)) {
   779			spin_unlock(&dreq->lock);
   780			goto out_put;
   781		}
   782	
   783		nfs_direct_count_bytes(dreq, hdr);
   784		if (test_bit(NFS_IOHDR_UNSTABLE_WRITES, &hdr->flags) &&
   785		    !test_bit(NFS_IOHDR_ERROR, &hdr->flags)) {
   786			if (!dreq->flags)
   787				dreq->flags = NFS_ODIRECT_DO_COMMIT;
   788			flags = dreq->flags;
   789		}
 > 790		if (hdr->lseg && !dreq->ds_cinfo.ops)
   791			pnfs_init_ds_commit_info_ops(&dreq->ds_cinfo, inode);
   792		spin_unlock(&dreq->lock);
   793	
   794		spin_lock(&inode->i_lock);
   795		nfs_direct_file_adjust_size_locked(inode, dreq->io_start, dreq->count);
   796		nfs_update_delegated_mtime_locked(dreq->inode);
   797		spin_unlock(&inode->i_lock);
   798	
   799		while (!list_empty(&hdr->pages)) {
   800			struct nfs_page *req;
   801	
   802			req = nfs_list_entry(hdr->pages.next);
   803			nfs_list_remove_request(req);
   804			if (flags == NFS_ODIRECT_DO_COMMIT) {
   805				kref_get(&req->wb_kref);
   806				memcpy(&req->wb_verf, &hdr->verf.verifier,
   807				       sizeof(req->wb_verf));
   808				nfs_mark_request_commit(req, hdr->lseg, &cinfo,
   809					hdr->ds_commit_idx);
   810			} else if (flags == NFS_ODIRECT_RESCHED_WRITES) {
   811				kref_get(&req->wb_kref);
   812				nfs_mark_request_commit(req, NULL, &cinfo, 0);
   813			}
   814			nfs_unlock_and_release_request(req);
   815		}
   816	
   817	out_put:
   818		if (put_dreq(dreq))
   819			nfs_direct_write_complete(dreq);
   820		hdr->release(hdr);
   821	}
   822	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
