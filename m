Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669484;
	b=enZNnBtWFl7ovofNo1OmE8bSVub1df3ZiboU9f7DxIrnu9tATSkwL79d9iHHqLvM6sST
	 6m4mtwowYIpOFc3hb1bMWy894HxMdiPN063fzKSTVdjD7APbt7klr5p88GQ3G1dPSaBEh
	 ldw7STDjQz1eb0231FA7TiPWBcG3c5NZEyZRyNUBi1ehG1ZftYGaP7Ub2KT8eSv0NoSY6
	 t8bYW/TvYcTsfs23epX4sKP73jL+8QeXCIovB70FZD0n8r0DnVgxa2ubVHLgJ/KsMKeym
	 jkxzwt29ZPhi+54uDvnRiwMEUNm+2XstNUa9IzxLCIn2iB7saiBwtWt7GbMCMOuTFqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=6Sm9Qh4t8oYvm32bM9bvMSMGmcbzb4c5TeSZcs1RXak=;
	b=TWVBtTkla8xxFvWyZN3LJqSZFR48dwsPfpKbf+7ob365Edz+K/vcm0666bmgDNxEUEDb
	 lSkpux8LbCO1nlGOBPhwAQhM2kfa8FG5GwmHANu1p/IZc4fzpoNRJgZkKpEtKNCn0yS3f
	 H0xgiJIC1kV9VFjutm848YJr5NZAgh0XOGasnO3Igv5GWQUrKq/0L/riZUfLBZgupgBBk
	 sxH0sCvFlbEL/tLYfXru1UPKh/2y9JEMjcfmZHT4Sm2zjHDCsKkmyiaoOTrIG0P4iDpeZ
	 XpwkfY/GZYQj2uRNFK0NIYN1SQ2hHlUlaOEkdSJ0UPEMS9KUcaUwk3Q8tqMOJXHY8ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFWS+6h1;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B1A9606A331
	for <llvm@lists.linux.dev>; Sat, 19 Dec 2026 08:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B1A9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFWS+6h1
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so26506395e9.1
        for <llvm@lists.linux.dev>; Sat, 19 Dec 2026 00:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797669483; x=1798274283; darn=lists.linux.dev;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Sm9Qh4t8oYvm32bM9bvMSMGmcbzb4c5TeSZcs1RXak=;
        b=PFWS+6h1x8qH/1pLpobA+TjJ71zQofARXdAgd9RgVIqgYMUtCvcf7BlHGEfvCxb9hC
         ExC785obyfE+C96fjJjLnFukK/I80pzPdIksZY45N0+eMnIhi/meJXnmtFc7FzgIdPOl
         /A59y8E18bqR0mZaCK072bk4KaNTK+yTJFKu0DWzfdg7KPIYjxwWLvbO57+tsmrggq/B
         Z6cin64NMKOwK0BwFiN2SQlgRrbBL3BhzovamZQqOKrclbu0bjC064RgkAYXJxYGXVHg
         UMfkMkcNtCLh1OxA2TVHNFH6AGlNLp98r2FQ0lh5O7CA7b1gZ3uCdjFYoaQ8DilwPNvJ
         uE1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797669483; x=1798274283;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6Sm9Qh4t8oYvm32bM9bvMSMGmcbzb4c5TeSZcs1RXak=;
        b=NSgOWRUT0dCJBIbcq8BMvIv2mQ9Jo1YrZK7/N22OW6pHAwQnaotjmyTM4zp0Of52Tr
         bi+xcJzwdnWFvemdZ5LkJudNJ+qDwPYAEoJAEFJgFCKSGF0iuYk6VYFJ5m1/FY7mc0Vc
         dJQLD/MBgvvjEOiI/63oLRnQhhN7tl8PFcJSwCzrnxOOp1ke3r9nH5ZG/r6PEn5HZLGZ
         TFbc/5Hqbf2sfpCbJInz9FSnJYUmA3cN1pOxnlzTXKOdHD1XdusCmA36AtbY1zWQmPe0
         alEpAgzcsi76p8NVFQIo6O2iW708MCmRKYEafwwgaZIQpHd3VBmLgG9a2rvS4aXgkyBq
         sILA==
X-Forwarded-Encrypted: i=1; AL+hErHqytZrBxG0hhlH68h8IqKVcNm0OHeNVRjpcR5FRVyTVhGR3/qYi+3JSN2Z4nKhcRRE6Xem@lists.linux.dev
X-Gm-Message-State: AB4q+uHjJoJo53QBAK/4u8f9Ruowp+IZosyeWxL9OU5q1a2zpvXWY72H
	cToLr5o+cLghn8ww1zFyUtblDmysG+kBqhDZ3pEcdqkqXRTZ5DeWFnmx
X-Gm-Gg: AZFdTZc5y1G7XZaXVpQLuNX0qn1Ikxow6NGpXrmKY9Ud2+Uonerkk7PAdW+9CcRx4We
	Cn9fX31KbeqLMa8mL2xCfJ5dB1uPUSZulM0oekjEE3BvoeqVaJbmkqsvEgFcH036n2JH8M+iooh
	Ohr6aPGgm/tZnJUeqUNfNfGXz8L8MkmSjI/2JDvc5SgvKZqTDUu+vgZH89ODJdGcb/h+eYZN0PI
	zabiZcIlfnRQUhj9/OPVHtntouxtHzEJ/o23QHZeGphwThFgiJnKRkJcPL8rgV1qE6bOBetX6Em
	Hs3WTap8AoPc5y14GI0VkbQzOAejLt5uGw/Srm6zgb/8uMXbRXbY0DOgifDz1JG9sO/MXiTXrrn
	lBp0NNuonQjeDqdxS3DHtlzT/WuoI8u/iJE0syzocDqG+dhX+OG2VRITmo8BmAMelb1pYy6lWKH
	kwdupjCw2P1MzorOnzzsX8vkxQeq0NmMmwYOfp9zShTCV55QngmFrF8ReOylplDqlF6+XiLK3W6
	/d5/xCqiHGq0jfjOTxSUzLk06pO65veupaTECGylxOIn7PF0kAcVNyreEzHVEbpS2l2S7bZmfVe
	PONdMyzJOmIgXIZOfbRCGLoycFIZFm98O37JgieiYRc/6n5LwYtw
X-Received: by 2002:a05:600c:4e53:b0:4bd:94ff:c1e3 with SMTP id 5b1f17b1804b1-4bdb28dae42mr13051605e9.32.1797669482661;
        Sat, 19 Dec 2026 00:38:02 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm94826405e9.2.2026.12.19.00.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:38:01 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	jose.exposito89@gmail.com,
	Jonathan Corbet <corbet@lwn.net>,
	Harry Wentland <harry.wentland@amd.com>,
	Lucas De Marchi <demarchi@kernel.org>,
	Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	sebastian.wick@redhat.com,
	victoria@system76.com,
	thomas.petazzoni@bootlin.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Simona Vetter <simona.vetter@ffwll.ch>,
	llvm@lists.linux.dev,
	=?utf-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Subject: Re: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple configFS attributes
Date: Sat, 19 Dec 2026 09:37:51 +0100
Message-ID: <ayY-W-aasU11IsyI@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAC0gqY5AUXtXh1SJDoc=E9roeHQbY67o6hFUTotVG=6=rQoBQw@mail.gmail.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com> <ayYItNsuTvvbVrTa@Oarora> <CAC0gqY5AUXtXh1SJDoc=E9roeHQbY67o6hFUTotVG=6=rQoBQw@mail.gmail.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Mark, Louis,

On Fri, Dec 18, 2026 at 11:24:42PM -0800, Mark Yacoub wrote:
> Hi Oarora, Louis,
> 
> On Sat, Dec 19, 2026 at 05:47:21 +0100 Oarora Etimis
> <oaroraetimis@gmail.com> wrote:
> > I'd like us to start by laying the foundation for VKMS: separate the
> > ConfigFS lifetime from the drm_device lifetime. The device owns its
> > runtime state, ConfigFS only builds the configuration, and ownership is
> > handed over once at the enable boundary.
> 
> That is a fair point on avoiding two mutable copies of the same fields.
> Having the drm_device be the single owner of runtime state once enabled is
> cleaner.
> 
> Two questions on how you picture that working with VKMS's runtime paths:
> 
> 1. Runtime ConfigFS updates: `connectors/<c>/status` is already upstream
>    ConfigFS ABI while the device is enabled, and live EDID swaps plus
>    dynamic connector hot-add/remove are core use cases for us. If
>    ownership moves to drm_device at enable, would ConfigFS forward those
>    stores directly into the running drm_device (guarded by
>    drm_dev_enter()/drm_dev_exit()) without keeping a duplicate runtime
>    copy, or did you have a different interface in mind?
> 2. Teardown with an open fd: even with one-time handoff at enable,
>    `echo 0 > enabled` or `rmdir` still has to tear down a live device
>    while userspace may hold `/dev/dri/cardN` open. Holding a standard
>    drm_dev_get() reference from ConfigFS and calling drm_dev_unplug() +
>    drm_dev_put() on disable/rmdir handles that overlap cleanly without
>    any custom kref or RCU.
> 
> Does forwarding runtime attrs into a drm_dev_get()-referenced device
> (instead of keeping two copies) match what you had in mind?
> 

I agree with this!

ConfigFS becomes the command interface and the drm_device owns the single copy of runtime state. Runtime stores forward into device-owned state guarded by drm_dev_enter() / drm_dev_exit(). Teardown uses the standard ConfigFS-held drm_dev_get() reference with drm_dev_unplug() + drm_dev_put() on disable/rmdir, so open fds keep the device alive without a custom kref or RCU.

One refinement: the attribute classes are different and cannot share one handler. Construction-time attributes (plane topology, encoder topology, static connector configuration) determine how the device is created and return -EBUSY while enabled, the same pattern the XE configfs attributes use once the driver is bound. Runtime attributes (connector status, EDID, dynamic connector state) describe the device's current state and remain writable while enabled.

How each runtime attribute is locked, when hotplug is sent, and how the existing faux_device/devres teardown maps onto the final drm_dev_put() are open implementation questions for the series; Louis knows the current code best.

> Thanks,
> Mark

Thanks,
Oarora
