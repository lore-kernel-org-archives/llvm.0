Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948983;
	b=qF3x/QB7Htfrm97OdBNdgkNXJuGQaqzZzn3RD9Jc0J3glj/ZERQkPrqvo9bv3G7YxhRu
	 QP+MRQRCA0Hy1Ph00pROhvkMbwhHiC3MaRGGOXNnhWoX7K0m3qmvsxixroLebrWG4C6A5
	 XoZexvKx8CHDrF6b26RhSRISt0tnloI8tcUiQ5kz08jKEFzUOzi8REn33oarhLtN86CkL
	 vl7R9u418rwg3Uk9baI/X++/MJ6FNC7FGh1dLjsj3QUmZMxJKqxdPCQLSBLXx36IC080q
	 O+VJovwGNNwmPx9UXX8BxMZzzHXLTTEGfXDeTRsEAaK+TXyi0Upb56rQ8mCSf8pssGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
	b=vkpU3PYYfco5YLe2irarnwHtlIQHc4zyb6CisHnWKMMLdcn9le1eJAZfs1ZesDWEsq7F
	 UG+qxuuOJeFVHXd6pKBvNfspJ/OqIh/QKtm2cPa6R2hmH/kLvCkPBSVCOlpFgXclSlXqG
	 apGCkFNeB4zwWGXPY4A/GHZlfLmcnCzRmt1FO1VjR4lckjfasJ4uYZm6dEbBcnJck9rEV
	 U/BfRYKOJ+vlH5sd/Y6+IuiISt7sc95G/iIBqC9mXUKwshUMcuBJh6IX4+TVnwdKVuT7g
	 hQin9R0Ew93c0T3E+dn08qqLNx2P7lO5pvD0WZiSjUp8F8WheDg4feKpblB9EDw5Gyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irNKmzNU;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCFA606A338
	for <llvm@lists.linux.dev>; Tue, 22 Dec 2026 14:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCCFA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irNKmzNU
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso1570403eec.0
        for <llvm@lists.linux.dev>; Tue, 22 Dec 2026 06:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948982; x=1798553782; darn=lists.linux.dev;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
        b=irNKmzNUuq7KSmW1pqclDd1PcMXim+ZzyWBkLjHrjnK2WrxEwGuYll4FUWMfXIrwzU
         OVH2Pit2Bs6hfMB5vfPjiCT/qdawGinf6LULCGgAWpdcvqlL6rEgMRxQbOEz4GTy551S
         0bsm+S4twHr9PRziko4qcQsF4tP87ed6N7j7z66Mt0LbtnOC0HG9Kl8x9/OzeZ96W7Xe
         cMrOLSIqTZqUUJTZMudiUO/WGHK3KcjqvRx1bpvKc0v+Ypq8vXLf3GXSnwfylhNHOvHi
         RmTSWrNyH2DkSXKewcezfup5fV+EVcU85m+U5gVmyTwwMpKpvvEr6MbLs3Ya4gYvPr9a
         SQBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948982; x=1798553782;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
        b=k25lxBKEmOC8hTUCwCtATiWTjxNJR6LHyEN8swJIEJWJYoVQXKj3QRC2ASai64kDfb
         q01Mmz2iQNXTv3q6At4/ecoEUOfRc410QAy4I1BYJiea0jZwTqd7R7DEkojK0ZjdITba
         XfDH2PF/J8yIOcwjq1C7dHfOLn1hSJNeGMyEEkUVhUf0eR8tz4DfpOQm2i/19BoqZxIt
         83185rEz7dl5pGzseZ1wbSYHEFIU0k+2mzHyncKi771Q3RZ9VPh/jSbAonxCBCSt3K0E
         tKe6N834vM+QL6q7p+WmicObtpvyb8mZ+5r9XKxwUdSaEQTIjihDLATBwcAwe3dur12B
         4NRw==
X-Forwarded-Encrypted: i=1; AL+hErHkFV2N2+nhTyXQzu+M12P2ZjW9r86t2QS0ktXOoOTVQEPiCFZ5SFRy7mEj4fzJZIK44h0R@lists.linux.dev
X-Gm-Message-State: AB4q+uEgsf6wXKY+3edB5JYYbT+j2YUooQMpxPprKIkKmPP92KV/HsS5
	EAKqJreBcBSc8VBmzmOPpchXeeQ788ECKHjSPVNl5HMeKXkRpgq4qDCO
X-Gm-Gg: AZFdTZdrxDf3V0uRoQAPm+6pkrY95HsA7cEv27mFkeEJKvoK7GEdAtV0UnEub4GTbUb
	aXQe331T6PBoMLAG2SAete+LLsUqZ6JCo4+RPepkLj6MUIrWu4phBlOOi3+g9VRCWTOvLqEVgVM
	nmjyzredGtEjxCc9sz83BzytouiG8CLJqbr2aHFNADDZzFa3KIE8eHRffyaCXsNbgKwcVqPShGB
	dpukbfEMhycAV9jWmmSdyNmpt9bsNE0i7dCt6rDwrxYyrbqMtapI2hgxsW4DVWqygwIQw0hiljc
	X++1abAIQqNpoqLP+uNWP2f4oIFeueNS4xr3WeSXxW8Fe5+6Zv52NniSuZc8bAoyg73JA7mjNWB
	RaQXBZsWtrB8Ngnm5D9Zd+u9s9wdZiQATJZ58PUClL7PBleMqolmyiquOXH5P6VdiP3yssKypvs
	LnC541Eg2OM9QvSGobldEXXL1mPbiCfag07NUXxgcLRfP3ism9bRMRSUmstqNrycY/nyIAKiWd0
	K/6juuvhxJ9dYpLAMbv/TSkfrjckd0DC91mm/bdX49+L8Ezx8+qzFGdKx0hF3rcJLtT4HS9bRQz
	DMKo9Xolv/jA7YZudfYRFHyLwgPd6Nvazm43YR1PMHh0Tagq
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr2933271eec.4.1797948981693;
        Tue, 22 Dec 2026 06:16:21 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm33666206c88.7.2026.12.22.06.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:16:21 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Alex Williamson <alex@shazbot.org>, Narayana Murty N <nnmlinux@linux.ibm.com>
Cc: David Matlack <dmatlack@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Vipin Sharma <vipinsh@google.com>, Raghavendra Rao Ananta <rananta@google.com>, Alex Mastro <amastro@fb.com>, Sean Christopherson <seanjc@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, Rubin Du <rubind@nvidia.com>, Josh Hilke <jrhilke@google.com>, Shivaprasad G Bhat <sbhat@linux.ibm.com>, Harsh Prateek Bora <harshpb@linux.ibm.com>, kvm@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, llvm@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, alex@shazbot.org, Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: Re: [PATCH 00/15] vfio: selftests: Add 64-bit PowerPC and sPAPR TCE v2 IOMMU support
In-Reply-To: <20261221080635.07eba344@shazbot.org>
Date: Tue, 22 Dec 2026 19:36:03 +0530
Message-ID: <jyl1csvo.ritesh.list@gmail.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com> <20261221080635.07eba344@shazbot.org>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list

Alex Williamson <alex@shazbot.org> writes:

> we can't even
> get SPAPR support for patches proposed on list[1][2].

> [1]https://lore.kernel.org/all/20261204102826.6541bfc6@shazbot.org/
> [2]https://lore.kernel.org/all/20261204101403.6ab8973b@shazbot.org/

Hi Alex,

These must have fallen through the cracks due to work related travels
during 1st week of December and then working through several other fixes
and patches to get in shape before v7.5 merge window.

Will get to those soon! Thanks for bringing it up.

-ritesh

