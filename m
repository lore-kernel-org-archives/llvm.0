Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621329;
	b=cx9E6HgJ0qQgPOynmdrdIihyiC+rUQj5PINXSteS/Abh82KFMEyAnqpFe7Xl3RHRObbl
	 o0gpPjSYYBQxbZzEQFcgcpWBJaxlbag6zvhmZ+J5Bu++amrkkyZw0uqnVH5Ebd+hCLZ1J
	 9vlsvcc4AQrWW95ojjiWpd6bi6iEwOlB+GWPo6S6GYrPjweV+HS2nVqh7fEMT4KvZQmgo
	 0KoyAIVoZ+f/t9wOFyWkdyX1Wsx+uj15xPor6Xwy1S4qWTM9xbWGUKTTqxXOkJjfm4YTk
	 STHlKEI5tdReZlYV7iEeZ7BH9Ah76sQgeU8hdqPnBp6TMHiEe9oBJ2g4YG4JtKTlNDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
	b=nvsjiS94RmHyIzG9wn1eMgjnT6OcVKNHzqi2adoFcvwhYPCAt6QUaFEJf97jaQRgqrUV
	 SESYX4xux7HqZA63k0RhumBUA/PE2H2x7yKl3/Dz8ORAlULlWMPBKrM6Zo815CSXyYvxj
	 BIxerR1pdcGFCS1kOGlpnkhSRRC7a2wqJd/tUJjEvw4VX4j0hwde18OYM2EgzGeJa8WRv
	 ecQQr7sCyoVgLA4orhUgPi7nfVjQ/1FomyF43/paZLre2JY7eX3HFXRlqrgqWV1Ee2vic
	 UtAdoNeCjPqhqZW5O5sUZrvXWc2pCI9BNUCe5xxZmosi7KUa9EM7lKz0egmuZZwaC2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QKVm3a5/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01621606A32F
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01621606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QKVm3a5/
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-560203069c7so28356461cf.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:15:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621328; cv=none;
        d=google.com; s=arc-20260327;
        b=S4TBwPIFsvbGZ22snpj+yurDN7rjxP8JYX6nyK/cpAhq1uCIAv3DQzo3MNxSZebYd3
         9WdQdl8rAZeG6VhHWWh9Fspzw/vUziMgCL+QGXJdoM49Wt/6TUMgPsuegF+AuM8Jjk+P
         /MF/LXYO++tRJxVwo49bLg6gW9t3k+x7AJ9X4EY2Ug4mNCVo6USqxT+CoOC4c117B+Iz
         xGQodVS0It7BC9ZRBuIQxe3lFdPNhTQQda/BgSgrI563sSLRyPZi91HAqYfKkhlvcQXo
         Hrk+0gsFJLBrXmS1jSPbRtpSeJAfYhkqlMbOz9RPi36Gof/qkEBdvwq7fqCRTl2nFbBR
         JWHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
        fh=XOrcuEWawYIAcpqdmhGTsrqoQJUKQL85MZ7SE84khwE=;
        b=Pa4Pb7tLYkfX6P76X544zEyrjRrfT/7tnFF3YsCwWEgNhFAd1D/vDqLcbcH2pScm2x
         YqBLB1lQleDN8iqC9ktqf0Htr6kZ/sLYH3inPiToA0d8QSstacdFTfdiro5MKr5GSY3M
         0QQFo36GIIPm+w2cTvn6gFl4Z2va7hIbdAlXJx8FiDsxogz60JKCM/RHNyxEtuiRUzEb
         zp4hUJrN17aDhUc0rYv/Pf66i7X5BPkxOtq6Rskfa/uQqFvI+59Rzj+iNrq2mO0MlLZX
         eQmASanIAB7kIFeXIPT77aI466OonupDzIXjnAQknrjchYekiOQXpbfuwiM9T4nnvegm
         zuaw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621328; x=1798226128; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
        b=QKVm3a5/TPcRg4O9rwbZRE/+Xo3gW1UostrntNsXuzalSw4VZnfP4N9kZHCrvf4nsR
         7lseahmt7cKuzyE1B5myIhMzyo5iT5kVRuls9kgTrju1tug8rGRitmCEl9R4NFB90iox
         Qz0SHVO3POqTSa0emqwLXzhQRLGYDyg+4igQR48WTwYH9Da60n3dEzdYCIvNzYwOS5SL
         MC8TuUM1+Z+wo3UMs6W7x8cNCG9AwXspRnYx48VtP2w9WSkjyzZBFYKSjDZBLp0JablT
         GPtkwHMZUR/IBM94cN7uNtazs8PmiE2vbh94uZPLEgFJOJdodu8wf12Sx0PXgbEb7vrD
         EiEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621328; x=1798226128;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iRpDkm4nwgC0Pa6qRTGSBT/zsmYqA4RgIgl6q7XGCKU=;
        b=pPfAiwkOH9aqcMMIw99rMx7fewoac6PNOZLfCcbbfrA9BFDwSqEKdlfrjBgUBKFmN+
         ODfVdGXGA3gYXZxZ1EV0VZV13MyGK0aPS9IrnwLk5jfvT6HIfo6zQSJgcOVR3bEafEQy
         iZBrGKb3eMn49ilbkcdNEbZcOhHJsdR78re/2xAJ4UWpOCGQbekIWFvs2x+m3U0MV/Br
         dktEX1gLg6kDL3YFVWtsNQFTcFs4p3w7SuoAMV1clDaYN58GssvZnkjqcagH/VRqRMOp
         PKsLgv2sCcT8H796W3snEasK1ifjPU+Hjv5VlZWxVC8sPBViXvtkDUFY9fHymUmyzQL9
         f7pw==
X-Forwarded-Encrypted: i=1; AL+hErFmdnzMSZhUOE3XReSnafju05ITPTEyd708TQrWHcrUe6zzYY+0CrJXOk5eaj4MAqAMkPYu@lists.linux.dev
X-Gm-Message-State: AB4q+uGcfXDFEikkkq/7Mx454KsreT8wzoalAyLEBdTvxkvUKYLKr4iK
	sDy0GK5rqP/ArW/YY1ydyaWMXHfkCy3zdjBnITPjWsgH2boY4rkNOA61oF4mn2tzdpkxZfB1iUT
	WP+c4Yd0TMkemq3njHWZWkA7k8R7ztMTsPI8uTJcc
X-Gm-Gg: AZFdTZewRe3aqt/Ye7jCRRZLIzcXLQ5uKct0Ns3TQZ2voSkjle8jTfuaLqZNf++xyIS
	+wu40tUb3SdmCMPQnZNLCJicG/VsGYrPV5jGFVUyo9dE+uDfCGYCyGaWXBs+6X3c7hGra6apTrj
	zGyD+rwv+gpDnhCijIoQK4JtbqQ8OEjUrMOhgGhXO60BuQuLfJE2sGhpNX1T0vgCv4CzMWy1Ihe
	kAKk4UkyeNNssKEQlsozXzLWGLYNp5YSSCvAdWq1hGP09IhOL64o1t2YJz3dzeI7+/tnOHdHHWE
	TxspdPZYtbhN3nGs0ZaK0Nmax+d0McemLlQ17dzymqaFqGMMZBB5CCQwgUAPEPaD+WqZB5tHqxO
	VyCK68Iy+iPXPPSVckjrryOGEG5E4h68HH8QkdnXYm4QwudIuhR8kinKYMDWTMhz/OsqxfoOGWQ
	MWBHu0X9VtwA==
X-Received: by 2002:a05:622a:558b:b0:55d:3669:e04e with SMTP id
 d75a77b69052e-56050a1204amr115333821cf.22.1797621327162; Fri, 18 Dec 2026
 11:15:27 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:26 -0800
In-Reply-To: <20261218-vkms-all-config-v8-4-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-4-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:26 -0800
X-Gm-Features: Aa3M54qhOmTg8RmFXqFxAJ4MSDYNNBt4kGuAqWJ5WSZ8_Q0pn__t6LKwwvT74AE
Message-ID: <CAC0gqY5_Ah4YU3V9QjsHVQt8Z9Df7bvKpJewPJmQ_Byd_4xNCQ@mail.gmail.com>
Subject: Re: [PATCH v8 04/42] drm/blend: Get a rotation name from its bitfield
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

On Fri, Dec 18, 2026 at 19:27:53 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +#define DRM_ROTATION_FMT "%s%s%s%s%s%s(0x%08x)"
> ...
> +#define DRM_ROTATION_FMT_ARGS(rot) \
> +	((rot) & DRM_MODE_ROTATE_0)   ? "rotate-0 "   : "", \
> +	((rot) & DRM_MODE_ROTATE_90)  ? "rotate-90 "  : "", \
> +	((rot) & DRM_MODE_ROTATE_180) ? "rotate-180 " : "", \
> +	((rot) & DRM_MODE_ROTATE_270) ? "rotate-270 " : "", \
> +	((rot) & DRM_MODE_REFLECT_X)  ? "reflect-x "  : "", \
> +	((rot) & DRM_MODE_REFLECT_Y)  ? "reflect-y "  : "", \
> +	(rot)

Could we cast the final argument to `(unsigned int)(rot)`? Otherwise
callers passing a u64 (like drm_object_property_get_default_value()) or an
unsigned long will trigger a -Wformat warning against `0x%08x`.

Note checkpatch also flags DRM_ROTATION_FMT_ARGS as a complex macro
needing parentheses, though since it expands to printf arguments here that
is a false positive.

Thanks,
Mark
