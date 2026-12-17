Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528676;
	b=zc1vKCRSeGhEIZgjj7Th6jpkMgM7NYmg5C1BsnLOgrOgz1X7Uqx+52sChghzxcr7wvFC
	 An+Tyvr0LPQPg50rrd6cc2uXUKxh8aJWIGYZCJ6mVGIN1p9lyoYhfbPWPxE1AeSRmYOK9
	 V1nKIXNuJcSonqXZ/hOldpM1iBolzXI2eKZ0c6k+gCkS7Doj6WgxJmCJdhF95TMWhYQgp
	 fZVngUTa/9F4ZoKHPpexcm1NIQjJ4Jcag80roxXYSZ+17cdynWuUZzGywmRnzB2RiAheh
	 8S4c/SQ00HgtKHZWKLpPHUK88hRF/ybNH4IyVDcsLESxRx2Fzg3y+eneIr2o5HO5+1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
	b=q9IUBNRgogBtzge5WPzRPcPkPnbAMbhlxMTEANHA42yLtBkbl0Ul1SkIEeNjYsH8bYPW
	 LlULrouS2MgHH9YgUdXZbN9HNbMBrC0nkntHQWxhyHruQ1yBZeCyVkSEdBGP5ldHF2fDF
	 RDPCFcbNbzIqv3YkVts6F5Kaz855H/2nVQklj2HxCiTtCxZ1OO1rKzRDgPKd46eP3HhMu
	 jl1uSCZxC1bqOJstAMBMVJDPdtRhR5avzE61seKIjNmYtG/UmdzTibKJzxDc4ngSZTTYe
	 2G6Awks1uBmFIK6n+XkN0UE8m3f1c1bKyC1lwEg/C4fHuVLrrjtbGmly6/mclh0zYnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kh9C1A1D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566F8606A697
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 17:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 566F8606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kh9C1A1D
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c567aacc198so179289266b.3
        for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 09:31:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528675; cv=none;
        d=google.com; s=arc-20260327;
        b=aO9KsA/G5D/3I1NyYLYhMq1IAAt5p37VFQ+20nfaXjP3rB1B+yL/4972Gydd/RJQjk
         oK6rR2LDEeaLaQESdYDBb0H3VHckTx0rEhYxrDo76LiEDocTj4QD8aBfs4sjahTwQ//7
         e2rwuNdvqmYdVJu5WKGnwbFiOP8FDZvqTnDP9vYkgqAeeODAbaXyYM9GQjKUhUXykMbR
         S7UsWaEfKBGgXVvg7EcHtR1LkAL33IRwI27VmsNoEUR/wsACm48UZZUg3D4MP2o1FWhy
         Qp4GOJqI+cEQ26AXhMCD86mWN6Us3DoJ6Ky0u3uShDl14hYOpOYfbm6hZfJpZ16d+hoz
         H3CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        fh=hrcaBkFszJV/CIi98hesf8YLoeaqd1XeXwdL7vxcfVA=;
        b=IQ8MoDY9zj4bPNWuQE8p7VWMv7UDEOdqdRois5WGUTRSOV5ma4qTWqk3TjjO+PUPXQ
         a6p/jcuwAqtBrgJ4sYvRqtTBGWWGRUbHhid0Q8pdAg1kEBt2MGnsAeMGumxPmLniDQaA
         CqB2+WRrRhDKHobmbUDSEkl197YG/FwxdoSzmYullxL+wXcubFJZWAqLfV/AtM8yNOZ8
         zm4N8rTs3ge8wF3AWFp0SAxqHoXkO4BWza0n5AKLSmW10cw+G6GMOWGiIzRRM5MVJcGT
         XXv1k0R6z4DNRpyrDVLAueq2jWOvds9HsCIaTyu5cEWvaNTXMfIPXAxBpfFKOTdQOds5
         1+Qw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797528675; x=1798133475; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=kh9C1A1DzBzvZKyqty0DjuZ5YDyiQFApskQESL9pPVVH2mhYSs8P6uwgRaBZQeL/Z+
         Ugy1/Kxid2SNHO9e3rLYTJIPkCsCeJj9Dr0YBobT9DPV9VPWpidenKWuOBALsf35nDrA
         z/t2JXZrqia/WBcJuybAA3MZlcmMxzvWtPtPwQdY/gcBj2jZ5qLUiscCuzKhpuxmpAop
         xF3GT1AI4E47/lWuhIE65duroigLBahNYS9ecDkYdAqaWphfdvKtNXh+I/GC1fX61UXh
         Jq95UxFxJ7y+/omhv9vahNYgD6DXjpjRTOPH7kpFOjpfS9ifPBbWgkCtbMy1AbhSiTJK
         N6xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528675; x=1798133475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=LhaRPQR2xixyqUqeuyDUCNrqeMux/sPrjETYhITmARSPFNjlh5oBtHMpd0C+BEAOnq
         K8QZKL7J/tHZkyY1W1+7fSuEqStb4s9PxyJQ1ZU8MupDBsLeW6XysffCxUdo+5oS0Mf4
         S0UfHzrKjJ296hb/4FgovpJSjg7OVoSlSDqctzepWo2nlX6cjsRCY9rD60IP01GlUZvC
         vM9qu+LJ+ziwYZn11jLit7iPKiAFCBx1g63E48PuzeCR/HYai2VzQdXgW+On07ssV2Hh
         xSc61SibbREh8n8NfA2AyfeTj8+M4ld6+uu+rfardYumuqfoACuoHHeGEpL1xSKcOaE+
         biHg==
X-Forwarded-Encrypted: i=1; AL+hErER7WyOhId3V4tPLwkUQrP+yv1TT0+aiFDbGB02iw4qzP/bucxgJ6mex34XgPxCFOwyFeNe@lists.linux.dev
X-Gm-Message-State: AB4q+uHwok/yOoP+Ls4wbvyRUAx9mtkzeYLi+e+APrhdtEY4p2yf0ySE
	9Sx034b9gXfeoDxgwLl/vA9agFVUrhYPvivorbG92ierxSv39tLpqf3yJGbICNP5PopVbQskmx0
	9qY98zaLGWP6fc8LWEjWJvGglcqy0193yCR72oqkN
X-Gm-Gg: AZFdTZd3Um3LDAv9alVa4Rbhx4cI8HIGzfNTK1eoF8hycbDzYGhBz9ben3fqpWGl9RN
	Cg+VDuPrb7nvlDldHSFBv0dVA+nn6QUUuNkY+7CoJJUn0ol96ECWUGAUFjXrpMOQuCAgoJhPxiF
	QL3BaPfqG3F6kX87PZAJkH5+3dwTCJCx90aWfz7f3Ij1JDaDZoJtMVxlJi4pPomflEdnI/1/iJJ
	P7C84fk0LCon09QaE74r+TXkuftNle9hKg0jfHcvbh/RgvMSuhDLge/xUktH/ABGndzfpbnjInO
	KqWh0iMhATSOoRfMb0Q5b93e1JPYhRs+NceBF55UQPH0vM2Cae+iX3Bw0qAHRkm37fPHmGpmRpM
	zByv3swGWDswFK+zDCFZ/dWiGKml4AmJ2moktE96AVnFx9DkjjA0E0bH6G9AtXHratQPKz2MVEn
	dnPPJ6zWniCfaI
X-Received: by 2002:a17:907:3f9b:b0:c55:8918:ef26 with SMTP id
 a640c23a62f3a-c56a375b3c9mr187453466b.36.1797528674005; Thu, 17 Dec 2026
 09:31:14 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
 <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner> <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
In-Reply-To: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Thu, 17 Dec 2026 09:31:02 -0800
X-Gm-Features: Aa3M54o3g6DF4GvVrw2E5FnHAiw6ydfxfp_fhsxOUdOQMZh0hhl9mnYaFdQxXJM
Message-ID: <CAG2KctpD8h8vZjAhQ8SiQ9eMXJvxTjN435d2GhrP-0oMvtt6GQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:27=E2=80=AFAM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel=
.org> wrote:
[...]
> >
> > Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> > I'll take them through the vfs tree. The rest can go via bpf-next once
> > the kernel side is in mainline.
>
> yeah, works for me, thanks!

Hi Christian,

Friendly ping- I split and rebased patches 1-8 onto vfs-7.5.procfs in
v5 here (includes patch 7 since selftests/proc includes
tools/include/uapi/linux/fs.h):

https://lore.kernel.org/all/20261211013215.2443888-10-wusamuel@google.com/

Thanks!
Sam
