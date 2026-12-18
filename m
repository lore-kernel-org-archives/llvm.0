Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621365;
	b=Xn+yfTmta2t9JUDfSOvV+uYI01S3rmC85CiHcRrj4qFmO44COLsMj5etXh5nGrH/6Gj9
	 E0D5xebSjauE82wy1jAYSRpyLPDkqY4hjV9F6EZMuTNmhIYsasitVDbPoWhfmJf1GXNEi
	 Xe6XLvHt8tdGNtchVk/00a6jkZ6J4cloGxmDpP2UVeiU9F6yu+dYDOP58DsZD88rTV3uL
	 GKOVT5k8YyB3iYeM3KTKzdcQT7o7R15mR/lyvFmXrehFDV2l7mkwel/s321hdZgE0zCL2
	 WGyghD6CMXAxhFqkE3nVW1Z0f9LTD2HD70uz3yEpIqS4XLkECDMUhTOP2euyVlD3cxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
	b=dfJ2WCr+Y40SMM+hvLXM9s5csYNAnTGFCZN5R8CNyYYFwBic8B9O0bkoqkXrsNVMAKfR
	 FZmE2Yq9qht8elfRRfU9jImPPXEaCte5Stg6sDTi6CDmiLrlzGJ8GtGy3ERYhRq7BIShZ
	 3sfTe1BW6j2sWBCHRzLLN5Oj7RKDK8DGUl+zwLM6GlZaETFW/wIR0A+LH+VrWJliaHhHC
	 QtftMmE4tWfMqH5Kc4WEfgja6c3chHcFOlne2OaVzlemG3wKMj6BdJI4Wh93igtvp4L0h
	 DC0Bc95q1xrEWlagw1gJ6Y0Fhh4tcpyLjKUmwJk9X+ybkMDJ4KlD69+uWfm25gMwqzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BY5TDIdo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9A9606A69B
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C9A9606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BY5TDIdo
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93a40a9a01aso125150985a.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:16:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621364; cv=none;
        d=google.com; s=arc-20260327;
        b=RMliMGLJ+aFvpzzPbSgrGwLsJ4D61N0hlfX3oeyfm0yCdwxFFJdVRE67keS9ceQMnh
         g9PquyiS9JYWrZgLp12kL2vmrBL+1LKktJ25UzIeQZPBHrysLoq7vD78AVvx1OhtXHOw
         SyjeaFvckbzolkzyW8/Y283VY581W3ZszZcRVuI7e6hzKVXjOE4zOJCGFT7LtI38uJAx
         CHFBjf8aWdo8uglDC8L8QgoEzwV+ZkxMDmUCVcUYrpF5HuoYTq2xOyWnk2Ua3fFt5j6j
         mdRdWADekhcEyg7oAHSPSQifZHV50JS5Rew5eL4OPNAtenjbc16FUYJfp6Y9CjgtfoZZ
         xpyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
        fh=+Mj1ZaT05s1rvceAf2VXlLwhbL9yGs2vZUlAWzu2sIU=;
        b=FS48uPfbbixruExcDjzUQ9VZ8I3zwmt/c1DIyGHJ7kGvG6L1HqKDrc13ygIal5ZQPQ
         gpt+rSxSllQl6/VqQMSr3FghlMAbKsWwUsvbCKAm4zdgLxwicBpyWSNgrtLyB44lPVMM
         2IjBh90GWWVarS/9P4qjjHbeTNzmWhFwWcSFtU0NVbMMDk57k6ZfGH6RxE0wNuz6Cur6
         YKzqbm8BNBTrZRcXINfov0826GlvoPxGBBRkYjg1aNX8VgeNluIhIQTf40spU2ji+b4j
         NFB1MksnJhdaQ4/saCy793GiRFQU2ocM5nOOffGnsWOoPcH0gr9jpUfHh3hQjwVT6c0Z
         Sqow==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621364; x=1798226164; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
        b=BY5TDIdosBWcE8oHR51RwtejTxTBr5BtKPDOBHasmDQcgFY1vqkiDPytbXYEPJ3OPD
         L1MIv1AaJ0oLfcnQWgIH8ivhzkwh2JCuKEcSfju/S55Bohfc39HuukZLTPnqVhAw+ljt
         4fNUFMSWU8QPNz66tL+rMn/ymGVlVsn7rnYEVj+d2qvUlKAtCDOs7QgZkSiM7YeeK7fe
         ZEt4B9Cl/L0hBSu1vhvWBa5yFIxGsfjAQiHvzgO7P3hIp3tqHaHJ0nv7W66UBw4Lu21w
         5BMXYcIxRHqe0m2XBbYAbwTuepDC5CUwIGgQOalglPltYh1ypeHcqDWSDUV0MFLHY1sX
         OUlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621364; x=1798226164;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DCyF+fJM0KKu+bBLUS6JlN2waMZheMRW2zvpJz6ZPfI=;
        b=YmkZ4iGRqgRmpA+6XwRjvPLZnPZ5V9M+ex6USCtXElOK9qCGZVamxCrwfBBtGc0HQW
         rXvkF0U3YGi1VmynTLwQ+UOKfmZ//ebavzp/A58fQA4ojylV5BUKCRMVLIpjU3BUkWGu
         6PK82KCD9sZgFf5uNnJI7gX1CRQwCh9XiMUc01fXqw6d3RpZHsJmTZnRNkT8so3m7+Ry
         OhZzzd7X1Gmm3eP54r46QdFcr9Bwy4g7eyj/mIid2BVUt3jPtEV5+VeK3Au7YYRKQgFx
         pIM+CgYa0JiscCZng3paxC89kyeaxLVj1PeElwe96nKWRO1f8KYp1tRr+USfbaA9yWu3
         Ukew==
X-Forwarded-Encrypted: i=1; AL+hErGRX9fjJuWjCO7HM5Hw47NAU03pdvyAxG1iGvlDK2t28HTM3bOfFeEVtT7frEiBj972YRUI@lists.linux.dev
X-Gm-Message-State: AB4q+uE/6xMfup8UUxctLyQIERYMoWX5jmmt+FVFNJKrDiIymPRzAqz+
	qPxQqw4Ha+ySV6HDTRYCHxNPfLC0cTzlFahmy2DkK3gHWnN0bXpQxFfH485BeLL67FN1CFBzCF6
	pU6IZ+cZDDe6PAyFJhR2XEb/qxBSyfzGwUXEj+Cu7
X-Gm-Gg: AZFdTZez9VIqORt1U4z6emmaMQVbYmmOdlbh44Gaawbb1tya1dc5kHbCIS3XDfMsbrk
	DZinGu1mx210ISfrHo3Xc81OoFQY9SP1uAj1yWFkOf+QK9J0UbkxSoDZdaj+DMJ7ArwX25vB8q+
	ogfB4twKVgahsKFHQJCLssDN+bGpnwOCY/UTukM+HA0iwt4DY1eOLHlqZOh0r6LnDTOzb63Y3iN
	P9QiJ/vado5nhl9ccopmOlaAKBWVkBFjIO3lvyPlpVEKb4lXrQ8T0o3QumJbBgkdLOOclo7VrqE
	uQrubpuumpY60I5JuThh67AuWshJdjEQP+pbshV4SbHnV5Au/1525GUPvL/L9o0Lrdbtwxzj0fJ
	kycJTkJk4Lio1+ebr5j6pvIVb0bk1y6SSkSVTeTBpP2+c0WSGBBIeoB8kIfA7cSCQmd0E/NguIN
	cvKI9+dkFeaFeaHX9wYgMTY9PBHTiWPtdc
X-Received: by 2002:a05:620a:2106:b0:94c:4b62:e70 with SMTP id
 af79cd13be357-95156b97496mr146437785a.0.1797621363397; Fri, 18 Dec 2026
 11:16:03 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:02 -0800
In-Reply-To: <20261218-vkms-all-config-v8-7-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-7-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:02 -0800
X-Gm-Features: Aa3M54osjmX5uOA1ibfvM29rxypjfMoVkm-acRKaqRwbOdkaZnFEhUveUDIXnd4
Message-ID: <CAC0gqY4rgMJvVAQoj81VMTzp8rVymEn8L+nTrJf5wXrqD4SoVg@mail.gmail.com>
Subject: Re: [PATCH v8 07/42] drm/color-mgmt: Expose drm_get_color_range_name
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

On Fri, Dec 18, 2026 at 19:27:56 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> drm_get_color_range_name can be useful to print debugging information.
> Export it so it could be used from VKMS.

Looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
