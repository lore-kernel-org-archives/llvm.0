Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621423;
	b=cvR9nbMxCfcS6FNqyB4RcDTgYN5k0BnDeJRTqFB9scOkOm55vUFJpRiWco35Yg9+9uPr
	 UewYP6NypH2f2IoU4gTV4zAj6c4R1n6GrRsYFUwi4Z5yf3H6wi8DGaiE5jQl7JV8aA0Mr
	 E/Zluux4eZFIGm99ljuuTdU5eWgtqQQrjAVlNCwTvgyIRTJuJ8YngG2lJCB5sAgBOLf6n
	 4OFqWzhi/C6NAQXCNZfeL5oRvWuis1f1ihYcgqPnxKW0tsXiksNGqECUr8HW8G+0i7rDd
	 q9lgLp9tjBX5bTD64VeN8xdTqTk9GzMpo0JtRywkaxkPx4pkYsXxRBJSDDBMnan94Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
	b=lyIXUePyGGWeN1H5QshLkMksdVuJJEtmeHlkRf7bubK6+3NPpLjmkyx07TrGw3pRIBV8
	 ToDrseMG4Mc27ijRRGi2AsdipykirMUkicR52uQvZgdXXjvbFDFHr61TY4AkNHXxKwdzE
	 nQvWHQ/6IpRb9sMaAvDuMco4+JKSQ6/WekJ7wOMQAQKfIDadWwaXnT2bmqx0Muffcclty
	 jVAVO/CD82d7BhynP+iPasPY0/Gvc28qhcHVze9J5MQI29LYMCeYQziKeVd0bs7/mzBb3
	 hAnTLqHgrtESogSFDvalLEQIARI2Q1eYU0pT4oGRR2br4kFgTu1/yd0FQwW0PMkDmKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eBFbNk+Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83E0606A33D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D83E0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eBFbNk+Z
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-923f5ac8741so22977156d6.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:17:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621422; cv=none;
        d=google.com; s=arc-20260327;
        b=TZCaGOo498kjZb/6OYmS791If1UJK6QQ1vQeZFmQHwKkN5/947e7pQ6peI1pHGPvG9
         c88rVTZ+pA9nTnKkz+eU3J4fzgl5weIl3T1cKzPM+TDOckLiI0oB2cnYfim0P3dUpGZT
         SP/qlQ+wqmmhDjQVgMXP8w5WvwHiukCLR+fsh7ObKBIlgu4a03yAWe9aQqT1lYH4RRea
         KlbB+zNp8ehTpo9BQCCwcx0DuvvnloYUFalW9S58hEhvDITQt2tktZQw0dTY2FTIiJYi
         ++g4Cd7L4+2xy03Rl/FHw6cDa0jfgqpbvrZ25hV3Aee8odrGs8dx/d4MpOWDHtNFBCvE
         vN6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
        fh=SCuOyqoMYJzdOnQk7X8tqzwUE4g8/qBnV43DGB/d/mw=;
        b=d92gFVL36tELZuZBnlbtbdGrhsOxaVSK76OtcaorRI72SXyVRS89Pk/z6vIMnsKj1A
         hP8Z1AutQC+9OnqFuLDutJh48TbyaUQOiI4TJsy0ddWc8T302NvXRx+HCmWX3EIpNsXY
         qK/KhY3oGC8kvNv4Op5lD3d52gkRmBFsSRz9JSKJGOLmp5bsLwWEYiPv1X3M0r0Wc9fP
         GJR1pLFo4v/QQDUftVFT3UKHFUdsFTzFj4rZ8NSNXfLkp+w/guIL9EKsxM6NnPAV823l
         aYdBJevo3syQ/BKdX+t03+l4XTP6S26CD7a/WunzlbvgeDr5G0g+t3Idj1fsKsi13Rvw
         0pmA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621422; x=1798226222; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
        b=eBFbNk+ZeJpmAV0GhGXAIj1h9ea+cWlIe7vyZ6mHQALtFrZPqz6q92fjHPj2YQETJv
         d/k9jbpet4lpvjBKNr3/sAFyvnqg0okvt6WSlHnD4bYm13CAkzyjebzIcSvR43VwpNYE
         /qIRzrZVuT+Ghr4qbd5kftA9yhwZaO1AXjVikIWtZLAdyHL3/CIikxcnxgmgu3jaYZz0
         g3Qlv8J13piP0HRNGoCGJPfuJcr9ZfxZpg2bAn8kS+rbbHQvhUER779WtrjT6M76ydee
         b2TkNqaHaE/R6ZTIOzR5V0C2fgTDd2Ppma6dJ9OWD993n4lMeDl65+RFHrAOt1keqCqz
         cP/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621422; x=1798226222;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
        b=nXe/9ugdmLjYLySxrLOy/XS6PMuZ00AqQXk/9zDIU+kB9NUq+TtGTbFeibpLUMYDSm
         4l80mycTDxXc6opoTKP3rYP3iQvK4K3KDzS134t3hOMUnviirntId9IRLWAkwiMHZOii
         jMp9rDGDUs1fOwMuMIIDw/hR/tvVt+sFNj48Fd2YQuVL+GVz966kudRmTg693GWdiJyE
         J4Z+lSI6TiIW5EyjdqP73QCh5Ox5nMlXhg8glSpiPGruj3VBIIcIdfS4EsTObvSycH6T
         CqGfjCr6POSQaXyMgcK+cx5iSNdf8EzTpOmcwfRquBv/lr3tMbfGmVM/MLCw1St0d/SP
         hhpg==
X-Forwarded-Encrypted: i=1; AL+hErFmWoHBHJN5eQL3egfiuUeHz4jwaOwc6IFDJsDLOQ4I9ewjAJbo1KKgtiXt4mWu1II4cZ1r@lists.linux.dev
X-Gm-Message-State: AB4q+uEClZTQH6lJfArV1y2KnJHx/JeQFa8oGnkudvmMIz8D3+Ce45mg
	oja2r9VvJouBVsiE85bmSvMejlL/rAaZGyEaJNlaM87j3umVNXZdZTGdFNblRn3udzDTKgCA/fS
	i/iut7oiklK8F9l021emXPsTtR3WA13Lm338f6AjM
X-Gm-Gg: AZFdTZenItnypKgtHZcL5Ripw4i4wEMt9KrUNz8m6DzfN/XE3ZjZquq0WKnan85h3CY
	BMDqikna7fUY5Ti8fg7vGmqwBOV6mN+LLB9HyRGqYvVPKBKDVcWc0vKJXzi1gM+EV0ER02KFGX/
	HAwH/k5/Q3XNKB6cn//BgAbbTSQ8legg23c2ZTslUAbN4/zOhrn8qTvqmIJUg6SpvM1mBdDfdAB
	GooE+f4m7pKPSV4EC4Ypfg40tM8kfMKqGmntUPSqOkKYPKvdXO+EpXhH5aWx/9Hr4JYz8bndvcH
	DSK5OX4OQjutaXEDbbs6UcdMuUZOy12lGqjfjkxTYJ7S0sp1QjcURKFdEfqt2BQZMeMqLSigFdU
	kg15lpjSDDkq44X6Nw+1VAQbiwr24UQnkFZLDAB3MlCc573bupn/ZZ6hNiyKi19jNQtuqTpauWj
	JNDSPNDH0/zQ==
X-Received: by 2002:a05:620a:5414:20b0:949:7270:b95 with SMTP id
 af79cd13be357-94f122e6a56mr875994785a.32.1797621421201; Fri, 18 Dec 2026
 11:17:01 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:00 -0800
In-Reply-To: <20261218-vkms-all-config-v8-18-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-18-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:00 -0800
X-Gm-Features: Aa3M54ok61vrUZG0-zPqZjv7vzkn1FqbfAKwTe1vK4tMr5U1kjrmdnaFNZr33dU
Message-ID: <CAC0gqY6TGavF34DOXcN=aEruRKak6juW-3w2w20rEBpeEUcWnA@mail.gmail.com>
Subject: Re: [PATCH v8 18/42] drm/vkms: Introduce configfs for plane rotation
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

On Fri, Dec 18, 2026 at 19:28:07 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	ret = kstrtouint(page, 0, &val);

Because base 0 accepts leading-zero octal (for instance, `"010"` -> 8)
while Documentation/ABI/testing/configfs-vkms says decimal or 0x hex, it
is worth either mentioning base 0 in the ABI doc or handling decimal vs
`0x` explicitly. Also, configfs-vkms documents decimal read-back for
`supported_rotations` and could state the same for `default_rotation`.

Nit: the `*_show()` callbacks here (and in patches 20, 22, 27, 30, 34, 36,
40, 42) use `sprintf()`, while the v4 changelog mentions `sysfs_emit()`.

Thanks,
Mark
