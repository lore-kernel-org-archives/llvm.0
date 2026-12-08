Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703958;
	b=G2Kh5iMWHvqgVxK8X7fNiwwJ2bx5HDJGBY1pl2jZM0PyqEQq3UHj9bSkeSRATIF3CMfP
	 Vn/C8fglOzpQncfKMqbi/wmpBhOR95Dss79cMNm/fsRBAgCKRbDv9KVQIIBVI0+P7mbrW
	 7QQb5oR3wyidv150qSogv8rreR/TvIrO/Q5+AOHvx0/8xdEXSNabKdYvrEeUdwPlHlMdU
	 OouodB0w3eAhl8lBpREVULhKKjZKs5UmZXTanp8CZQEMCxKqlvu67ukkdv6bcgzVlEw1Q
	 /PczPhoydXPcIidV2OnwwnNz3nzMjdrvasD1ibPdpqYgxH4ruJesXRN+yiVa+xNNH0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
	b=VAY/tTrmC/zGeTy1qvHfMj3aUxGrDBmKtrqpdDsjLuVJCSxCfrFoiLlARdbVZLVcGiJU
	 AeusZ0rjK/3Uv2GawBiztdlG+fOgMPngh9Fo6S/DUKI15wZO7FWykcDuN6jGAIsiQKaMl
	 erYAfrEvI7Uk4QfJsrtvNVQ78XxGpwfJCzI26Dld5tkOatqWG22aR+k/t4GRTHcWw7FMx
	 z5ujqMJMfl19pQquSo1In6NuToNU17TNZF6kGdGqI5Ht3YVCYtTCKuUC4CQFGBIZ+gY14
	 BgqpgJ+fuxL56yjeM///NAVYPHLEnmkQdFT8+Er+xy/cwtfZGrMGEk7aPYfw+0hds1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYSyCTdQ;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B3C606A32F
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 04:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B3C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYSyCTdQ
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso225669a91.3
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 20:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703957; x=1797308757; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
        b=DYSyCTdQC8OFg08fyak0RzUzG4HAHHHTSMBzenw5Cpw37Dc+9DkD7zGF5h8/vGcb1Y
         9/cqNK2cPzVxF3IIp5w42u9ZQcwY8kt7KU8p31xYewKzDpgCywy0kmyb6rqJlLJ07ENI
         KcCie3xf9iY69PpM925ZzqHcMof2oy6YKFZd+NQ61k4cFzo0Vkcl2Fy9eIjhwu4Yy+gG
         8p+m1WaqtrhrN/fPKo2vxCygkZYzat/AxilihRrMHPnZINJENuT43Yr6I7e8cyNVKaaK
         jhT10P1dTOYVA8KBRezfU4Lf8ZB6/Ys7b2792xRkeqaPUMuLT+8zRYAWXPLDEwY+WV27
         YUTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703957; x=1797308757;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
        b=CwIukIS4e9GpCScGAaKntvM9MarrxVihaSSC6+pgbIjSejxP+ReAjpq6BgkkIITZx1
         Tuf32d1VJ9n04cX+bGJyBmYEtD2LufU61daNXsKx2JA3Znd1vHgVkkEic6usg1VkTlJs
         JpRl3cqkBUPUsl6SYNvVMeTmq8VfeoitqRIRlJIuyR8H00FwDewUq4knUz2lelqhBtwG
         V6+7M0OhEqCA3qpDQjIEt/KrPcgM1rbV2Ds5XhoQ/3opLCI9l92EZVcFbQxGdcnJ0ko9
         1xbQrUlO8MvBE/RSt5yjUgClvtZEfyRVep5M5EHW3ayl3Itf5WFU/nrWVWvHZ6eTtymy
         y0Ng==
X-Forwarded-Encrypted: i=1; AL+hErHrCJmKmUSRxG6wgRRZUSh7zGo17EuWgol1ovYtbxO66uG2ek6FR4mTR2TUodtkILQAIySr@lists.linux.dev
X-Gm-Message-State: AB4q+uGOfkAzwQzpiz/Rt1HOESooj6U/nRAyMKvzDAOJV4Tri08qI/UK
	DXSQxJEfDXGbCc/d98tnO8Ks+9EIUIDLtPK0JzNFQa9cOd0JSXvzZTQN
X-Gm-Gg: AZFdTZely91Ysy1FFukg3CBt6myet2z7LLIPa5qmo3GIWmttS3tzjrlppLL855WVfN7
	lHoR1Gyf4osbqY7d9OcpleaKASAKDo0Hfmm7kCmR+zUB7XdZmQVhDisf7vMbhcPW/EBtKApLBOZ
	YRtTBL6EOzABOkHJJk1eHRqjuNuYinshwKXDZ6Rief8Dj+wjsd/lOX6XbsIj22deoBRuuPoExuk
	5qIqyAxtV6wUPZ/Ww2SgOdkQvPLIrGM7Ffl2obsxnOLscnHuq+ZTZdNZ4tUoqj1R7jdFkswoTFA
	KG2ytA8ytQwFvRvbVA5A880rSlCAa+l5xEzA9eqzHqgsbBaM9wh+uRhj/HqcGDYSRkuou4a49sa
	ZROp2P7UwdPQsurnavjNm84dWssF+6bqevvb+6VGamwce/OLQmNGq11zRqtwXScM0Dr/4FyLwZl
	figMShS0b2Kv0NFZtlI2uwoI1S9Lyni+feKEjWu7xiMKf3HO5kaxn1auMi8Yz+8so5b+TB2AZur
	QSTNsZq80RLofx6IEAIlRAwU8YBfC0l7IvrqiSP4X/rE9KPXnvzQ573iR+ItGVe71biWWwQ9dS1
	wCwTrOQ3Z9yWeoFfY4wh/ySoWrdKLq4UPNlLWc+4F1wFin+f9WAsoT+cCgtqvEsD6rxomF3jqKz
	7Bv9okHllmsnLn363vFjyQSmJJLGqWPogzw==
X-Received: by 2002:a17:90b:548c:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b5e06baec8mr11189215a91.37.1796703957495;
        Mon, 07 Dec 2026 20:25:57 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd044bbsm2095174a91.1.2026.12.07.20.25.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:25:57 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:25:56 +0000
Message-Id: <DNF2EAZH47YZ.COJV5I8150K5@gmail.com>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <linux-mm@kvack.org>, <akpm@linux-foundation.org>, <chris@chrisdown.name>,
 <acme@kernel.org>, <yonghong.song@linux.dev>, <eddyz87@gmail.com>,
 <martin.lau@linux.dev>, <nathan@kernel.org>, <nsc@kernel.org>,
 <linux-kbuild@vger.kernel.org>, <ndesaulniers@google.com>,
 <morbo@google.com>, <justinstitt@google.com>, <llvm@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, <ast@kernel.org>,
 <andrii@kernel.org>, <daniel@iogearbox.net>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
In-Reply-To: <20261207192655.247988-1-vineet.gupta@linux.dev>

On Mon Dec 7, 2026 at 7:26 PM UTC, Vineet Gupta wrote:
>
>  include/linux/compiler_types.h | 8 ++++++++
>  include/linux/percpu-defs.h    | 2 +-
>  2 files changed, 9 insertions(+), 1 deletion(-)

Nathan,

this is a prep for GCC build, so kinda in your domain.
pls ack so we can take it via bpf-next.
