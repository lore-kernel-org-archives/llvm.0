Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320921;
	b=psCLUfiKjL9kbGJPF7SWdy0atqNqZKkH6nYjwqS8Uz0wH6CXpZ/ImMLrg4JRFzUHPhrj
	 TLZ2aTRLzIHXxZ2gnYryXYxhbbZVYH/LHdoyeALU1RzFjGFFyv7qPe/9A78ITmbKqDuj3
	 lGKeliuDaz6SMx7LnhQjRRE1cHtAX9L5Y5HKsTiGnWniDIIshlmpqFj22QNIsqKGkEOG0
	 zB1/4xSuYb0XRZ0ofph0aR++1RVOsP7e+8IZQ9JuliYOrjFy/WJ7SUH7Yf6ndGHPRLJif
	 R1Bk8y+nV1LN0e6uLVMCh2dTMcg6daAMNV2LldIB7PqlylU+1tQKVIXn1cHejB3ZgXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jGw3gywtr+nE4CrYwJu4IYHhrW5QJ5ArM3rvvRg6tXA=;
	b=JN83bvvaoVyZdJEM51+WvDvX7O48gea2+axv1rSbU+gfvFJ/MW2fEi68jAtijIzBa82k
	 lFBDEctHj1yRMXIsT6ykmqjTOrp4LjPlEU19vCx/pVY3t0gnasjdW3/kkdo1SOY+hr6tk
	 fPgxVJXWrVtyF53s1Syxn7iPjl1g/ZJslNU2p/HnMGCH+Nsi87iMUJJf2YM1vGJmM3EQd
	 j1JbIjtQGYEQ8FI1jSuA3xRoRelqPsUvwns26G9O8eM5o3VPE1kxEHZ+/5vkbyoaOwcTp
	 90EgKVdj4zDGUxF0pgHb5JZ7V+OqjCrhJgI5VyAcSMF4+FwewagzgyMIGBEmIy7pvog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VBMhYK9B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25867606A32C
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 18:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25867606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VBMhYK9B
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b10d24345dso432677b3.3
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 10:02:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796320920; cv=none;
        d=google.com; s=arc-20260327;
        b=LIZa9arYj2skBnFXFx6uM7ab7phykh3X6pSGWPvtFuKrc3DMOjMPEQ19ZdO52F4aCD
         7F4ya+WRLgYsS+9x9lSJdT4gU+ji7ord9KSzMx2VHJoO0EnaMw90dopGuG9QCeRMgMfA
         0CRzPlHY5o8rEEfvQdGYYPvcYPeNVEgowUOmVBxSlGrJ408NdCxFAfHeOqnZ5bdu38is
         uZajzZhjnZHan2bYBz47YfsJI+eok3/8bjyPReEC51zCS95LIc3nSXHsyHcAlX4kR3Nu
         /GRxqXGf6nsZZ12sjzgiecTzvxxM9TWEtbmVDLaKNkPtuJE74xOd68xXEuwFtEHtnCAD
         1hIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jGw3gywtr+nE4CrYwJu4IYHhrW5QJ5ArM3rvvRg6tXA=;
        fh=y5VoDuMuA4FlAfY6gCzwHK5H0duXQmohPW2GLn+9WK4=;
        b=U/nzEy/N7QHQx1g7NqaJioguqkiouiYQop+mOYOnzDghoybfBhBRXGNkpWLLOpsOUp
         n88DcnqhY06xuMYQY8a1mScf6o2k9fpZs1QtM7eoTPT2fn7hEVEJnHLuSmrI7+oRHQLI
         eGoX8mcUQJq/GfFgdNqPwgSIwAELkf6Ku+HUiJWxF7bvEX0BwagV7jSXGlC6RAfD/K+4
         9RzR0ERKWm64SMwy52DebjZ5UIS+SQPf+manXADBUdsBSZ6BXO+vGUmrq9VqFjUfarIQ
         obSqtsVirHgr/aHXDLCF+MEyGlOaqS8vi0+VeJPnKi/OBbC8jkGtIGnDhcODTWgDCJlB
         y/zA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320920; x=1796925720; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jGw3gywtr+nE4CrYwJu4IYHhrW5QJ5ArM3rvvRg6tXA=;
        b=VBMhYK9B5MbzyFLMouAba8YYegzYXJCXkoEpe1+TqAHX5cCYC2fjYl4j/QgRAaouBT
         Mt4VVerGwQKMAsw0qapYt1Zemq1i38aXyCGYXfs3C78hvoclviAYHoN0ONFl/WjnsKa/
         9BZr0v7aa6ZNUAg/F5wUmgPaQvYJhHjoLnbERhvRi4o5O/UUOpAJBiD3hVopDWIp/3Rp
         /3UfYke6ux+cQD5zxwAEqxU9xCnNp3UPiAs9LOtQ0iUVRmFDqGxp9nvd3MAoAnoZcdZX
         eaxXrNws2DRc41vs/W/ZBfVojR8R839uobihwZ7e0ihu5Ux3Ekr1M7FBOgcn50uk/VkE
         pbgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320920; x=1796925720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jGw3gywtr+nE4CrYwJu4IYHhrW5QJ5ArM3rvvRg6tXA=;
        b=e9jHWZt6y20gLX9uAFs7PIXJT5Awpw1lRZwPX5NMcWwi/MqKlOnn3G0N5KeszONDn2
         OCWZXYeO5VrlsEcASMjk6v+3JF2PsX5UFYxmEDPz8aXh6za/XZovpaxTPkwFJyQLvfTU
         e6j+rMGxj3XnvsmLsmzoQXhTpiLRt37d+Fdi0kXF/f5aOIEjl8LVSbbVh/D3U1OsiW3i
         ZzKHSJytVOSMaqT6P/EbTl3uv4qm7o+RJdLm3/UIghPcwvrW50EII91/5u4qHMfuX14U
         Ab8ZPoLQe35ldbuV5JWn6amre5f70vFsJwu/o20HEpTKq6kLXjAbYz/aalHOes96OHWj
         et2g==
X-Forwarded-Encrypted: i=1; AL+hErFkuS/WzOqM2pVwLn4Zkm2sVZywXqn7K3phQ1qDXLICExMMibKmif2O9jgSWjno521c+2OH@lists.linux.dev
X-Gm-Message-State: APuU4Z/Pl926cL7CPR+JMELkN/xaeHhm/erGwiTmMEEKr+/Wj62eP1dl
	/6dkUa4UXs3XpTcv6CarU4LGEMJpUO5q+LCNA5y3psfagZawESNFmkwOJrh1UsXNzbzoYe+71wD
	Be6sRNK0WPPxot8K6M3szmrrjcFNHADU=
X-Gm-Gg: AZFdTZcirehSDO3Nfk37S5DUPzMxzg/8bySTHhA9MSqTIxsdyDIBpC+lhD3IsnjFTLa
	Vf/P0uMXW9wMTvLATfOlNZxkSSFNqtfVC07MXl1XJsUTh+qlOmoYuCpqdAH1yKrkPbhHsneaW1U
	AoxBmgJsiEFEiE1VVzb90GRqPyaz6ssASRaGrZYoCkiqQ63qlQ+9ZNemTwbZ3H0H3WuKVb8eQBw
	TKU/U1FZf+fSyNuoFd8UNAfPhdsE4GJ+zobWqRE3x/IaG+m2qvUvm9F32W9rgGfiCyMcGpnycFf
	HPhhTsLirgD1tuXohUtX0X0mMTyoYdtd4oxsbV/sHs3RAu1TXX+tqIaMK3uut+ilVev50OYYrMS
	JVJQQBaRoF+i6R0AyNpc7UaGFY5a9o3x/711qDcFSqbc9/6bb0ZcNXniYIvEhesu3b8YHLZ5bo4
	oYJe6LaTZlFm53lSK92LN6zYTa7H7zELksoUofs9mBHaUIBpSZgwXCd2ym
X-Received: by 2002:a05:690c:a410:20b0:8b5:658b:3b4b with SMTP id
 00721157ae682-8b5658b5565mr99970247b3.43.1796320920126; Thu, 03 Dec 2026
 10:02:00 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203105952.3324247-1-sashal@kernel.org> <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
 <20261203175322.4123696-1-sashal@kernel.org>
In-Reply-To: <20261203175322.4123696-1-sashal@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 13:01:48 -0500
X-Gm-Features: Aa3M54pgRh4XRm2-4ZC0_G0FuuX2QosBiADDUOYtR3fsJylcdc0jd2horfOU4i0
Message-ID: <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
To: Sasha Levin <sashal@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>, Ajay KV <ajay.k.v@intel.com>, Kiran K <kiran.k@intel.com>, 
	Rosen Penev <rosenp@gmail.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-bluetooth@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sasha,

On Thu, Dec 3, 2026 at 12:53=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> On Thu, Dec 03, 2026 at 11:16:40AM -0500, Luiz Augusto von Dentz wrote:
> >Can you give some more context so I can try enabling it in our CI to
> >avoid committing new code with this problem. (No need to respin just
> >want a lead to enable this sort of errors in our CI).
>
> It just needs clang 23 or newer. CONFIG_WARN_CONTEXT_ANALYSIS depends on
> that and defaults to y, and drivers/bluetooth and net/bluetooth already
> have CONTEXT_ANALYSIS :=3D y in their Makefiles. They're warnings unless
> CONFIG_WERROR is set.

By clang 23 you mean LLVM=3D1 as well? There is a ton of other errors if
I enable CONFIG_WERROR so I assume this is just checking for new
errors in which case we need some sort of history to compare to.

> --
> Thanks,
> Sasha



--=20
Luiz Augusto von Dentz
