Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621518;
	b=pRujlZ1Z5cbDOWihjT9c4Lv05fYshIjzX/r8Zi4e4EZB26scTvSV/3g1HThcVU+sJwdj
	 nmouoHTdf/nWxS1vjcwgrU7wH6tqqg1kiIDPhKojfQu5VYp6xtF1TjHSDIhTssT7dE2Pc
	 yub62fF52p8QSpJRj/0st2Gju+P5lm95MN+eT0ted1B5UXG5oWEa64OnI8Inf/3POTwHl
	 BfyzGsWm6w+SscPjsnFfew/chEBd86LltZMksoCUMakRzEUzYZmDPJY0ZRFpkwsQn8k5i
	 Ul6r5d+CgQkWNqedB48NYq6LIPj/5vMGQy4BwvaRAyj5MkY/SlYnB8AoPAThuoeFzsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
	b=40lPO8BA1/tT83bpmGyY2I4bPXePs11PssvUhWHOjbEEV9nrpt2R9O61pIvDqS/BCw4x
	 zQT+zUxtrMpbX8a0//7LCUEp6IpWLcUCGXwvJbjyvT4t5MmMe/9xBXiNb1oB/pMDafM7r
	 r2sJ16PS2lcO7NBGDAoePxJqZ7U/7AhWjHAa2/EoJNjRd26LUjX5dJ4m7JbQdaL43UE1o
	 a1RQS7GJBdCwzBdiBH6oFmy0hDsuoywgCL8crie2g7ig+0sIGzKjKjo3f8vKsS72HDnUH
	 Px8plXf4qZGYFryRnrv0wKBmla+OmDV7dZL70akff7IKJtV9E2Eu0PyqkRQGNv5fc5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q5F2stDE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B772606A680
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B772606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q5F2stDE
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-949dcf80821so229056385a.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621517; cv=none;
        d=google.com; s=arc-20260327;
        b=QQ99aSx+GsBSkPfwpJEdyBWTZkXREy9taOGIPiNV9STtkvJQnpG5hNofT6G7xWnz7d
         ahafgHnfwHtRZpWuGvTqpFIXw0TMQEj28D1uDPCPyQ5PbGxYhiJSIdvvW/33mT4bb7In
         BCCVymFh7GmX7x1LeeV2JWvOiejJt0tzMax4lWnxqeaLzpcNSj3jh54t9Eav/MchmdWk
         QmhOvEdJ80x9JWWwSMwEmGVteF1zmhZdNAo5ww1fe8jf0PB0PXNrjkfb2dCLJNmSI5OY
         kPF6x8jobemYhdGlPFOPKbnriVvV1aZDMsREeujWe14DK5u7M4czRek3njcFlVjM1X51
         ZT3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
        fh=FtgEdoUxOeMGHBsJkto7cvAR6MJPYKKPd75iSF9lwK4=;
        b=C27IFU4EgbuNkEgmtWANJorDEwa0uLmZd8rpkOpAE23/EZhAVkm8wduFAmxMOFa0CR
         hYXkYe8D9n3yo2PfQgcJOtQEUSvyR/KbQUCuO2oe/beZSKDKzremfX1ZPl1umfCFMuoA
         yu1PnmCQAtdQe9BxHoSeSwL+/+Iobe8Msfie8r6QFDwOcovOoKdoWsj05lr9ky55yEjv
         3bdw2sLC0c0ua0ayDsohgkFy+d3N5xn8Nofa9VWmACGFsDQcQBvkU5URhT7h6SBILFcv
         d8NO/Wl7QuzZ0v718IxET2CoNswNkN/gQrWoYkF5jEVSoXE36j8Nl1eS8Y+TYPqSnWzU
         ZzsA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621517; x=1798226317; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
        b=Q5F2stDE/PblEJvEoLZ81CpREhH8EZ8o7AMJ1kbKD3Nui6E90Tg7pYBD0HUj56CN2u
         /F/lsKXX6LMuwJ1vDLKPIyKMw0cvDGz6nNy7CMhHZHvUVjtuqI8BqdjMMlKpqV22ARJ7
         81el/Uk9FycSwdHPuTfXwMmYrf/U9TFL7M/qmBGuYrqmeEPopjTPeI5JcRjSwelgjnSE
         Hy1DfXsd96dRAG5W4hctiPDOK5SjyF0mCyTM0MjWnQlUPgD4mm/BpBK5EXG0j7gFi7o6
         Nl+Vej2oIU/1FZZ6lBpugxrXxB5BiBb4/HOWWGBXJicgw+tadneX6FpcBVJUkmsusTEn
         Yb6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621517; x=1798226317;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
        b=ZM04Aua01B+xu9UCaOF9sT38FGTn66pqNoK4yM0ySGGV9EXdu9Zi5cZ6PKL5/XTtfA
         lqPQzTJRcwJ+ik3p2ZUzQqx5hxQ6PBHr+NjEKPwl4vyrCg/58+Y3+hFWeRk1VvCvdn6H
         7ulb4+0VGJjhiP9PL7fyJZvy6UQW8R0SvgP4Ej0cdTGIhUrQMWSNHTJJPGn7qF8NpTCp
         FcAgYtf8nf9r7mvcukLRZwiaPunsLQExK4wllOuPa9G9WFmgf1GC33/pd8mslTosKVCL
         9TE28HfNUNTAw91q7X4kwexBKxD9/Hhogl0De/ruKMkb74e1pimM7cS3q9QLrEhfwdc0
         kdQg==
X-Forwarded-Encrypted: i=1; AL+hErHaQJIQO5lwsmfkkBkd3IdGQ9+aw7lMGnBNgOFZgZXfLldTO/GP9Y/pTCTYjaqxeMqt3iMN@lists.linux.dev
X-Gm-Message-State: AB4q+uGe73I7g5cCzrQDDn4DXiOTgvWw3uT+fGzpwGa6yGnV1IGBkcfq
	hcSNUXM7UBLV0Qwtnn2HOehiAyUcGBMtcxP0qvCSQ2NfquihSbA+K0FPoQh3P7gQDx6V3DhtRqD
	u4vevr/jrksqyaMYWnsaGftd8UxtcwPfxnuZoZM46
X-Gm-Gg: AZFdTZeshBjM35o0Va+DEHlDUP85MVKDD5voQM+OQSXObdwNApSq83Lc+uHXTZiU5+y
	Pq95PtEPCUsgCHx/5cXNlz3/jfjpde87aLYvVAzDZQQO0pkEq0S6tupmS56J7IP7igl54wBtVnw
	u1zaHGXHjGf7dt/Tufma231gD9MzEomK/90QgGk7zj1cCXnMQEgKXbc9dPrJ7X0VjAa9Oi/fiR3
	dIfOFL8OW7KphRnq5BccZ0gTRwMiY+OCmJkxugwm3hoyJCls4vN8mBdiO8Q1AMD9MO/Ya+aBrsG
	PiPecfK/vseRtK/07lLqibK8xF7ZU/5el6Xk9hnsiAIr/QKu62wMYJHtU7pc557vs/EoKfsOn8t
	xQwYO9ZCQ1Pj1pF/XzHVgCjDwDMkQRJnQQ4nwDihHfhVPD2XDLf0ry1ArWReOHXSCj3mlNcUAmk
	PkLdYq4xXdFQ==
X-Received: by 2002:a05:620a:28ce:b0:94d:817a:353d with SMTP id
 af79cd13be357-94f0f233d2emr1245832285a.5.1797621516792; Fri, 18 Dec 2026
 11:18:36 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:36 -0800
In-Reply-To: <20261218-vkms-all-config-v8-36-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-36-009c1c59b71a@bootlin.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:36 -0800
X-Gm-Features: Aa3M54pL5CmyJ3ftbqe4IXxlUwhrBSNcubFdg9oDvKsmXNexorpSe8C71bka-mk
Message-ID: <CAC0gqY5okXQLfXYJwXT4KKxGvs61vsxZK94M2--UR_aEaWYayA@mail.gmail.com>
Subject: Re: [PATCH v8 36/42] drm/vkms: Introduce configfs for connector EDID
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:25 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +CONFIGFS_ATTR(connector_, edid);

Using a standard `CONFIGFS_ATTR` for binary EDID hits three real issues in
`fs/configfs/file.c`:

1. `SIMPLE_ATTR_SIZE` is hardcoded to 4096 and `fill_write_buffer()` only
   reads up to `SIMPLE_ATTR_SIZE - 1` (4095 bytes). Writing a 4096-byte
   (32-block) EDID splits into 4095 + 1, so the second `store()` call
   overwrites the EDID with 1 garbage byte. Multi-chunk writes from shell
   pipes or buffered writers break the same way since `CONFIGFS_ATTR` has
   no offset parameter.
2. `configfs-vkms` states that writing zero bytes clears the EDID, which
   is impossible here: `vfs_write()` short-circuits 0-byte writes without
   calling `.write_iter()`, and `fill_write_buffer()` returns `-EFAULT` on
   `copied == 0`.
3. On 16K/64K page kernels (such as 16K arm64 Android), `connector_edid_show()`
   clamps `copy_len` to `PAGE_SIZE`, whereas `fill_read_buffer()` rejects
   `count > SIMPLE_ATTR_SIZE` (4096) with `WARN_ON_ONCE` and `-EIO`.

Using `CONFIGFS_BIN_ATTR(connector_, edid, NULL, 256 * EDID_LENGTH)` avoids
the 4095-byte cap, handles offsets cleanly across multi-block EDIDs, and
sidesteps `PAGE_SIZE > 4096` warnings. Also update `configfs-vkms` to match
how clearing works (e.g. via `edid_enabled=0`).

Note for Android Cuttlefish: our EDID tests currently write only to
`edid` without setting `edid_enabled=1`, so we will adapt userspace on our
side to set `edid_enabled=1` too.

Nit: commit message typos `edid_enable` (the attribute is `edid_enabled`)
and cites `PAGE_SIZE` instead of `SIMPLE_ATTR_SIZE - 1`.

Thanks,
Mark
