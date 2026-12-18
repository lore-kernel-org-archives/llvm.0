Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621511;
	b=4eQif9GPg69SLvBS4hP++qTTkPdkO9Ep737eKYVS7sH0WNIdP9dReBoL9Gc7lllfkwKZ
	 wHgGZdC9xp18No83H7347zgGTr+nKIWPnjM/HSLN356frb/+O0J0mJDsriPxW1jhxT1BX
	 v0Zqma7qeghgasx86kpXrlv81MaOGk29b/UZrKwdEiUL2gEo29VxKuYooIVjTztMB+LL6
	 lIOlkJLhwkdfpYXH+mWJ+GDetcLygpR1+msqBdhNI6DvagXjRpGihnWIzlSOJn+USIThx
	 0otZF0SYgs5nRdj5B3s/PITTT/aqPI92qK+EwEvTidfZHgb5x6NAFY35X9FJzxKERcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
	b=F/UmPPdY0LARLnM0Oq8HHBSfCQ6yYCGoEGW5aHmH/4dJvGg8tunj17hpb8qeuI0Mr/b4
	 6VzEBXdHbeC4KWhG+6HBASQFQ40CdNiyL8R8AEw7vdpQjF2LmzzlG1xBLXCIFIW+CE3Q+
	 ur2q7YVwapRgpylVg/JJxrhkuZX1fs/W3NwFrtLnoKxhwAGYEbTD5vxNo4loJjyweSWQZ
	 E2XTuMP6sgQPmI5PGkui9Jz0mmV2qXZxf9MpyYEWYrKb11uahCmfASSP4aQPPFaMrP8a8
	 MCU+yge52ni8StDvMeqpSuUJ+KWJf1vYN9QuNWFSokrooO7vhE6PAIKfALgMDWD64Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="l/dDX3N6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054AA606A332
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 054AA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l/dDX3N6
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5430f70c827so23614691cf.2
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:18:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621510; cv=none;
        d=google.com; s=arc-20260327;
        b=V3M7i+/XfhgF4QkCMg3+I+QZ5YokE6V4aBVOIS0YxnrTz7Oa6b5t9tl6W57YJKMKQH
         UDLUNjqBUmHOA7tF1mE7XAtBd7PKr2KRb0o7aMwi2T35DpIXFWVlguQRVSJSldgIp27M
         iY9yIQGoCoCNXGt/aaF+En6TemLOVxTh8tP1ifgjivROz5NVrxeSuC6J5TqGr7tjACEf
         IHkm8X6cFDENsjil+XkfRFRs4pTsGHIKCUS+Kfdd0sl3Pyw3WvPOuB10NBEkhgGaUji1
         Inh1m1cM9tqKOC9hae7KSqygHfFE8jqrJpML1PnAyPk1+r1kJtUedvxAvKe6rRQjjBUX
         15AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
        fh=8enXQuGl9BFPPkU4eMyST5muVDAT2vPwc6sHx7YUdUk=;
        b=YHWW4K1PvBGqE9zIlDbq5XesZRBRSDp4mrZKziIbR+197xQDpzIqXrxTKkSxm2n9iZ
         EBj4cd9BztDcmamlpy5EEFVmE8W1pQsqX29Ul/UwmTJFU+qfmVO5zFD/FkIMf4yYUHGL
         NCz7WAZhkKRdc15u4/pEVLmprTqlZclj8/z4CYYw78b4qoAQJBaGQkPMti9cjRDykLhb
         Cdtgyf1m0jqOCBRr7Va9Zq5gh/KyVUxPcSI1w4Bc7xWg8F9EL8XtdArK53oE7jtRNAIl
         VidiojLBve3By5RQ6JDo7iF5NGi7UtYpAJU9UOsKlhdm+lfwuMSyHn+KjVnRGo9q7G8v
         DjUQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621510; x=1798226310; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
        b=l/dDX3N6ovx1bNIk50eIrmrPJmBbsp1FLurnZU+BBf9a/+zTbbFyy8D7MW/MTMmDG/
         WJUphrkN84jlgLBGL5Ce4o7A/6SrQ62O/wNLTDvNjCSO3gijQQnwv0cdZfFd72oTIu2r
         q6TWeWkGVqsFfwbQHKLcrBLrIgUoQ3zWOAjCOAfc+YRrGpnTqN9iUmVAZ9Y7hfHTcmkg
         7Uuk4096DVoHthHruI9/cJrZGGZkyywlf2HkAzFYdHgQnAC56IyiN1rojZgietqh/aah
         iDT/OZwjTU1HEK7soCoGNKrq/91xUm2tZB6ps/iUv54cYYcrx+awFX2j6PDk1NaNzeFb
         08TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621510; x=1798226310;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h6XlkdwHzcQV7DxnC1OOJ+/oYRPIdphDN9fn7zZg0NI=;
        b=aaoCWCGltTzOrJIlbpBa3gVH3jE0MlRKZmo6Hzf1XHVqOHjR8P8ccTRfC15gCk1iHh
         +yOfkFtMw0/Dx0ePJJc/2leMce4kYFOMOM1fUuVWKm0kMyjdge0aSuit5phv0KmgFENw
         kzhsJ5xq/PdFE5SVqFFsQof23w8+rCOhPxoaAWw9X05dbtwhglUGddYP8JYrGG5IHD3f
         VURkCuusJ24N2UI+j1KcxnhOz0IiPsJde7z9Vf94WbJy8D+IGoWbDyBPOn+LFz/3gjFa
         YxXtAPc2L41PRG/OY4tY5Xy3tcK/sPiqA22TQ35pD707cZ2dvUdsYPO0ddgwbPO2JSnV
         D6tg==
X-Forwarded-Encrypted: i=1; AL+hErGomak/Gs2Yx1Nkl8okqtP4pAKh0Bzi4asUyvqKJ3bdo/ReTdC/riemllr9+B/XgmDVPKO8@lists.linux.dev
X-Gm-Message-State: AB4q+uHw5wO7aAso4DS36Ffgd2Jai7uQMRXMgl417AJaFfFSrMSOA+tg
	Fv1QBGmB1QDDG/AkduOXFCQOJgW2w905sEi0CPUmPYAgrBeSfrgcujBwPyPltGKOaVHjvlaVUtF
	buSLuPslx5Agl6mE+a/jxMhcUXKmZ9sULagGxZK/a
X-Gm-Gg: AZFdTZfKJZ8ro/qaJBwb/TuK71czKHTA6p2u42YiF4xD6CbzWnP4nkmEbQyUUyfV9Bn
	n7l5qUFKTew61V7Lc8+KieA1yaIZLE6ObbAuZdFbV86bxmX9d7VFqZRtK+yOaHl9BES+vdS6BTU
	ctD6/nxmrpGF513jtuYE9umGJNff4uRD0giuv+feee5F0zHfT+WMrPjeiZIdGNTJQtwYRzX/Hiw
	BfDKjdnLGE4OH9F2YNb9BvydqwCgvteLHys4r6DNxofvQpotng0EeNuLXtp+bEwajbiWKfAurMG
	S+oPawEDjUkhe7+8leJRcC9Fetv8L6sSWwEKn28H2qTvjn2MWEudabsTYzGQebg87L6JuODVbi7
	ZOXY+24fo1U/pIlen14v91LAEVeoxzJmPE5rfnFpd5inWZs/wcw8WMYd3onVnhcGEPKhOdAam2E
	Yeh86PQoIKJg==
X-Received: by 2002:a05:622a:1b89:b0:560:2999:ed6b with SMTP id
 d75a77b69052e-56050adf542mr103259101cf.58.1797621509142; Fri, 18 Dec 2026
 11:18:29 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:28 -0800
In-Reply-To: <20261218-vkms-all-config-v8-34-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-34-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:28 -0800
X-Gm-Features: Aa3M54qowUK_Lq64MhKs9QdOdcHY3bM1-uMgNM6NtRvns8t631rJqL6Ztk3Qeqs
Message-ID: <CAC0gqY663LvrXG7gz7Q+eQTDhPeJdYceU4dgG0+06+b1u8Mz=g@mail.gmail.com>
Subject: Re: [PATCH v8 34/42] drm/vkms: Introduce configfs for connector
 supported colorspace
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

On Fri, Dec 18, 2026 at 19:28:23 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Add the attribute supported_colorspaces to configure the supported
> colorspace of a connector. It will allows emulating some HDR features of
> displays. This feature is only supported for HDMI, DP and eDP connectors.

Two doc/message mismatches here:
- The commit message says `supported_colorspaces` is added to configure the
  connector's colorspaces, whereas the attribute is read-only
  (`CONFIGFS_ATTR_RO`), derived from connector `type`.
- `Documentation/gpu/vkms.rst` says `HDR_OUTPUT_METADATA` is only created
  when `supported_colorspaces` is non-zero, whereas patch 33 attaches it
  unconditionally (patch 42 fixes this; best to fix it right here).

Nit: `colorspaces` in `connector_supported_colorspaces_show()` should be
`u32` (not `int`), and indent the line inside `scoped_guard`.

Thanks,
Mark
