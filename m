Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464564;
	b=zzKZeK6NlwJfwz8gbBfFm6ogrXcm1Nr3x/T9NlL5YhKfv+TA90dS3gns/UvUjRQCBkue
	 fCQQya/PIJPmhHBXa7+46XeCKoH7Flfad0O+ck3pQXWquvLBD6rQPczAw1Ijm3xGD00++
	 KoTQxfXYHoBHdVNePY8MKeawKNlW/+LMLmbvsWRuAndcQUsazmdRUv1o1/jKNKLaOUALq
	 bP8Gk6DHZ88klKn0l5ZlAl/8ALQDqE8hbMp8MCVbP2D2Tg6WLWl8ZG7vMrcqrVVh2rb7B
	 dGMCY/wGkt/GNUPJndMB6CbW4rJQCr2WAhhoOKjYbNA35bJ1EC6nH33fVttkF89bpLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464564;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=POsD34GI8jPr06j7N9aNAC/8FvGt1aOB7sMF3CYpRL4=;
	b=VBkbG440x1tzSgyissDW0ex0eeFLUe0fF9hnAVB28Yu46z67PkB5a6BnhKCOZTiJNzaE
	 j35XStwPvicfeOHPiScWJG3LxH/ed31ms3Tyv/ZM1mK+It7kNQUqIyP/ZkaIWqh7bP44q
	 H3p9/WdoF9HRodNqZb4Ik4UVgzBS6jGDPzC+GYsUoSf7Qh7ZEGuSu0idJnoseifmNHLRt
	 Bc0UgMJxKQFHqLqNkuuEOjZ+gvURJALJ0EF4Iy3cyL9/xu24dFljd+tBLuS3cyX+PSDUN
	 LP03nG4z5664Csn61rd4tmzneRwcbbS5DkXtji+g8+U7gU9og+LrwqEc+qDJ/WtR/zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T90BLNZx;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C09A606A690;
	Sat,  5 Dec 2026 09:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C09A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T90BLNZx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464563; x=1828000563;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=POsD34GI8jPr06j7N9aNAC/8FvGt1aOB7sMF3CYpRL4=;
  b=T90BLNZxwia6JzsGGyLvyQ3wZhell4omtaZFYfK+cI5iCRR01XRXMvlB
   LFw02yOiRHw/SvFaTYGvGq9oK9kvNvYz5yNxP0ctStEq1uVThL4wqFLIp
   4VBmo3AuJNiIK4Uht3ttBVKvMsiWWV9q6PH9+fc9KsF+wsSgRfxQwfizF
   iYIyBtxjANQRZSJK63Aqz2mBqZ1dXpdQ6UP4X5469KC1NMSsvC5Hq+gza
   Bg9t+tV6mxIGXhaBCTpultJGb97A8GqFudN6uTOe1SqWLu/5LOfCgIQFZ
   dNdzOlBmJ4+ydwqmGWDg0bWJk9pnvD2h4JbDA+k3TpZ4lOGlYQkKkSqgt
   w==;
X-CSE-ConnectionGUID: I3DYIlTgS+ma0A68ytghsQ==
X-CSE-MsgGUID: vOT6+5fdT861gNKH1qyU/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5457051"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5457051"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:01 -0800
X-CSE-ConnectionGUID: t1Lt9IwpS3aE0UF5WaUcTw==
X-CSE-MsgGUID: +yQRUR/GRQ23b5k7dEOqhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14169177"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 05 Dec 2026 01:56:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUm-00000001m1s-4ANc;
	Sat, 05 Dec 2026 09:55:56 +0000
Date: Sat, 5 Dec 2026 17:55:40 +0800
From: kernel test robot <lkp@intel.com>
To: Jani Nikula <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	jani.nikula@intel.com
Subject: Re: [PATCH 4/8] drm/intel-display: introduce new kernel module for
 Intel display
Message-ID: <20261205085839.7IMchyer-lkp@intel.com>
References: <89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula@intel.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula@intel.com>

Hi Jani,

kernel test robot noticed the following build errors:

[auto build test ERROR on 510efc2b4932f99250fd283990d633498e301ce2]

url:    https://github.com/intel-lab-lkp/linux/commits/Jani-Nikula/drm-xe-Enable-unclaimed-register-detection-on-xe-for-pre-LNL/20261203-153053
base:   510efc2b4932f99250fd283990d633498e301ce2
patch link:    https://lore.kernel.org/r/89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula%40intel.com
patch subject: [PATCH 4/8] drm/intel-display: introduce new kernel module for Intel display
config: s390-allmodconfig (https://download.01.org/0day-ci/archive/20261205/20261205085839.7IMchyer-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205085839.7IMchyer-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205085839.7IMchyer-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/i915/display/intel_vga.c:167:10: error: call to '_inb' declared with 'error' attribute: inb()) requires CONFIG_HAS_IOPORT
     167 |                 return inb(reg);
         |                        ^
   include/asm-generic/io.h:677:13: note: expanded from macro 'inb'
     677 | #define inb _inb
         |             ^
   include/asm-generic/io.h:576:14: note: expanded from macro '_inb'
     576 | #define _inb _inb
         |              ^
   drivers/gpu/drm/i915/display/intel_vga.c:167:10: note: called by function 'intel_vga_read'
>> drivers/gpu/drm/i915/display/intel_vga.c:175:3: error: call to '_outb' declared with 'error' attribute: outb() requires CONFIG_HAS_IOPORT
     175 |                 outb(val, reg);
         |                 ^
   include/asm-generic/io.h:689:14: note: expanded from macro 'outb'
     689 | #define outb _outb
         |              ^
   include/asm-generic/io.h:630:15: note: expanded from macro '_outb'
     630 | #define _outb _outb
         |               ^
   drivers/gpu/drm/i915/display/intel_vga.c:175:3: note: called by function 'intel_vga_write'
   drivers/gpu/drm/i915/display/intel_vga.c:242:2: note: inlined by function 'intel_vga_disable'
     242 |         intel_vga_write(display, VGA_SEQ_I, 0x01, mmio);
         |         ^
>> drivers/gpu/drm/i915/display/intel_vga.c:167:10: error: call to '_inb' declared with 'error' attribute: inb()) requires CONFIG_HAS_IOPORT
     167 |                 return inb(reg);
         |                        ^
   include/asm-generic/io.h:677:13: note: expanded from macro 'inb'
     677 | #define inb _inb
         |             ^
   include/asm-generic/io.h:576:14: note: expanded from macro '_inb'
     576 | #define _inb _inb
         |              ^
   drivers/gpu/drm/i915/display/intel_vga.c:167:10: note: called by function 'intel_vga_read'
   drivers/gpu/drm/i915/display/intel_vga.c:243:8: note: inlined by function 'intel_vga_disable'
     243 |         sr1 = intel_vga_read(display, VGA_SEQ_D, mmio);
         |               ^
>> drivers/gpu/drm/i915/display/intel_vga.c:175:3: error: call to '_outb' declared with 'error' attribute: outb() requires CONFIG_HAS_IOPORT
     175 |                 outb(val, reg);
         |                 ^
   include/asm-generic/io.h:689:14: note: expanded from macro 'outb'
     689 | #define outb _outb
         |              ^
   include/asm-generic/io.h:630:15: note: expanded from macro '_outb'
     630 | #define _outb _outb
         |               ^
   drivers/gpu/drm/i915/display/intel_vga.c:175:3: note: called by function 'intel_vga_write'
   drivers/gpu/drm/i915/display/intel_vga.c:245:2: note: inlined by function 'intel_vga_disable'
     245 |         intel_vga_write(display, VGA_SEQ_D, sr1, mmio);
         |         ^
>> drivers/gpu/drm/i915/display/intel_vga.c:167:10: error: call to '_inb' declared with 'error' attribute: inb()) requires CONFIG_HAS_IOPORT
     167 |                 return inb(reg);
         |                        ^
   include/asm-generic/io.h:677:13: note: expanded from macro 'inb'
     677 | #define inb _inb
         |             ^
   include/asm-generic/io.h:576:14: note: expanded from macro '_inb'
     576 | #define _inb _inb
         |              ^
   drivers/gpu/drm/i915/display/intel_vga.c:167:10: note: called by function 'intel_vga_read'
   drivers/gpu/drm/i915/display/intel_vga.c:247:8: note: inlined by function 'intel_vga_disable'
     247 |         msr = intel_vga_read(display, VGA_MIS_R, mmio);
         |               ^
>> drivers/gpu/drm/i915/display/intel_vga.c:175:3: error: call to '_outb' declared with 'error' attribute: outb() requires CONFIG_HAS_IOPORT
     175 |                 outb(val, reg);
         |                 ^
   include/asm-generic/io.h:689:14: note: expanded from macro 'outb'
     689 | #define outb _outb
         |              ^
   include/asm-generic/io.h:630:15: note: expanded from macro '_outb'
     630 | #define _outb _outb
         |               ^
   drivers/gpu/drm/i915/display/intel_vga.c:175:3: note: called by function 'intel_vga_write'
   drivers/gpu/drm/i915/display/intel_vga.c:267:2: note: inlined by function 'intel_vga_disable'
     267 |         intel_vga_write(display, VGA_MIS_W, msr, mmio);
         |         ^
   6 errors generated.


vim +167 drivers/gpu/drm/i915/display/intel_vga.c

cc6ed470caa201 Ville Syrjälä 2025-12-08  161  
3acd8cbbd738eb Ville Syrjälä 2025-12-08  162  u8 intel_vga_read(struct intel_display *display, u16 reg, bool mmio)
3acd8cbbd738eb Ville Syrjälä 2025-12-08  163  {
3acd8cbbd738eb Ville Syrjälä 2025-12-08  164  	if (mmio)
3acd8cbbd738eb Ville Syrjälä 2025-12-08  165  		return intel_de_read8(display, _MMIO(reg));
3acd8cbbd738eb Ville Syrjälä 2025-12-08  166  	else
3acd8cbbd738eb Ville Syrjälä 2025-12-08 @167  		return inb(reg);
3acd8cbbd738eb Ville Syrjälä 2025-12-08  168  }
3acd8cbbd738eb Ville Syrjälä 2025-12-08  169  
3acd8cbbd738eb Ville Syrjälä 2025-12-08  170  static void intel_vga_write(struct intel_display *display, u16 reg, u8 val, bool mmio)
3acd8cbbd738eb Ville Syrjälä 2025-12-08  171  {
3acd8cbbd738eb Ville Syrjälä 2025-12-08  172  	if (mmio)
3acd8cbbd738eb Ville Syrjälä 2025-12-08  173  		intel_de_write8(display, _MMIO(reg), val);
3acd8cbbd738eb Ville Syrjälä 2025-12-08  174  	else
3acd8cbbd738eb Ville Syrjälä 2025-12-08 @175  		outb(val, reg);
3acd8cbbd738eb Ville Syrjälä 2025-12-08  176  }
3acd8cbbd738eb Ville Syrjälä 2025-12-08  177  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
