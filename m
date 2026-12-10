Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867809;
	b=ypWIiSVeC3EdVrqDVLHXtNeGfobviuQ1Jve0zeuTNUF4q05GASxtZ2W16v7fz4j0KTSU
	 SSjtnF8ax3FEgR1/XmjDPQrlyENGRq2facLPYRlQzC8/qx0iQflkTxBEy/P4/GPqnQyco
	 ddQ1sV5RxGJpWhWyXa1YrUid1w8Us/cbdKroWgx9fGA8V0Hi2rlrGJxza67oAKI5TpmeK
	 4h48AhrabWkSboRJsX8peUJsAR50G2xPkXBHrcsPJrz09E+u38/0p0i/yBp/VLZEqFBXY
	 dFrijTgifX7XgYF4kYs+KM7RBF7k93Frk7lZNCK/AU2RiIVRHPTqNUFHng1z1I41Otg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
	b=skt+ev7MJAv5Jq87y3dfW5CPLoYiZLX/mIRGQx5k8yVqLkBjUq2d/1gzpmZq9uq2vsYb
	 IQfbqi5lMU783VlwGiLvVXbpuhkx0XqkgK9J6nY7uruAq2liqRheEtT8D6f7SMwR9Tw2f
	 T1OXw/4CZ2cQUQ0cp3gZZa7qSm8d2w5GS7P8hdKnCNo2k8RUynpDbE2IrAsMJNS30zqlf
	 1QgFwj0meoOd58zJ3aDHztFUlhKdmnw9ZAgUjnmQFxE395u2PdZj4d9k3SxKJ51mre8Io
	 D40jZKiUyG53m9v+Nu9e6yY3wt0gA3okTH12jbzPVvOnv3p7TmqukInx6Rvk6xhrwKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aQsi7w3k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C6B606A323
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 01:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C6B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aQsi7w3k
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c521de65d01so245662866b.1
        for <llvm@lists.linux.dev>; Wed, 09 Dec 2026 17:56:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867807; cv=none;
        d=google.com; s=arc-20260327;
        b=fn+5iEseAWxWxdZ8HxE4HXoXtTvr6R+q0zgE/+E2EuCw+8m0weBEl2cumnNRtcDU2l
         DNSnRGgbAmoES5ADbSSzZrREENpbab+9Q8c+duDwp1r7/zJiUaArHaVwCpsMRUgW9Z4L
         lBvMSl4szo05Jva6BYvucTNrCUoXx7Zgv3W+ThvE2PfvHtrDXn1jofEi9U+rCiDcUjcq
         JHchTjT+u//F48V0+G2cTNQRStFPhz2wWRb9nsPu9WMEeGA6oHPWl4IO7NlfKIfOoQh2
         SCj/Mt9G3m8QTbc8JjEbxerLPnGvqCGTmq67fzNDc4CP16ZkTVu5AhDqIwyLoiu4pkvT
         kt3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        fh=ldJFam7TKFtfPNSp55oFzGq47eCcFrewDgplOVbTRkA=;
        b=f81f/rZJ+MCLh3Cq2ZOW+RvbDuiIS7Gzvflcj/NNTzdizehoM8cMcjgytnJMsARIq9
         uy9hNOzxA4HMFoNyxR1VxHUZAXgAsArj0iWuq/JyAOstbNnWkWpOcJVWx0Dg6kLD/36o
         8PNjaV7OmbEONCu3CCVIjxSlnt2iQP/a+g7Zmub8jrKV/hRHNN5b3Pc09ndtLOAx9iLA
         dxcrhh8Lh612r5uYWdg3sesCEQuv2ETGmIFlTiXLm6USQ6w3gkkpTtidHNCOKs6x+sMy
         yfYEAlSX4Li5fMIBGBp2/AU7WsNKvyXJwsCO/5XLtJFqptYsPCoYPaOKJDkuYU52UW3P
         qTAg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796867807; x=1797472607; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=aQsi7w3kz0HscIwtAfSqkJjkeweFbUhR4Mq0KIaA6FwLtE/M9/6StyUrlpahFBSWgS
         TwP6nsB+PTuYXj4C/Vlslc+ibJEK3xfJR1WhNEQiVK6ykkPsAK0HFQ69a0LSyLFpDXnU
         GCwWm9UB/jTycv+Nm2lbOPqC+ZU9W4n+eQGlJxifeBH5d2DbqcfWzAd7US071TU7jWYI
         jZsFYHlZWWJtfEROPNwAQDihPnYRfhZV3Ksfnl8Nt6kbzILKNdA6cJOokQSbhhZ5toBJ
         l5GbHN3aoavVoHha+sMpwyLHd0uXEwzAC8SnPYV00solR1edIXON8Li9M7CWllvgYeSW
         Z16Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867807; x=1797472607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=x4j0aCh49caQYDQXYW00KkzKmn603n+3Im/1SmZT7NJWj3O5u8gLhCutw/TF3pZon+
         FkQqazzck/xIoLZGoIuT9b1n3xc7P7Kr3H5+b9UyZz4GG7noBhQhhH+u8iO+mo5SZpQA
         GKZolXNa+EtHYJqvmrOSXJyBessDkVL4AsFtpCwyUDdu/l8pX3y9Rc43dsiTRaQdbvtw
         OGTuL+OFkN6N1wo1M9jkCW6TnTCmhgvKhJC3Ro+wzD08QbNVQJnLL6laMjaAeH/yIl5O
         1Agejuf4EmjGbVzZq3e2Fw6wfEE7eKKdjkyjtLW/0s57JnkpxLKzaQQ3VVKikr2QVE4j
         NJ7g==
X-Forwarded-Encrypted: i=1; AL+hErFVizRsjNcxTt1gVJx+B3kNdQ4HD5nuZT6SJF5AP8dOdbi24kgWTVQOMkzAZSE3jNDIk4wl@lists.linux.dev
X-Gm-Message-State: AB4q+uFdS/NOB0H5m+dC2T84x7k57Plw3Ohs2l1W25zapIPN2pCev7al
	fNZYBgv60Hk4hgaYS7Bs1ySBo9OH63g7OlfppQvBkcyFoWI2JMSM3l6WDYzJrCIAIM+aqULHkT7
	vVdwV+/lrTZA92ho4mDyoSdJt9/NtaeXVQ9qIAoFP
X-Gm-Gg: AZFdTZdN0g6I9eSAOFW9FKJcgUUUraKpEdHf6OMId63bp4uN2YFGZNo/huc3oEwQCTc
	0wdSNNMdX8RzYcrcU2jHuIE5vjAtH6Yx7VSqXpCiP46z4uS8EwGd1aiCMvAB22ryQ7yVky7Dqd6
	icv6epe1trslutewmcMttiPNb/ruO9sJq/NplaXkbbxaWIe2EQrFLbIbVaEObLAK5wsyD+HSq5o
	q3II9PRyYOPY22S4yqc3auym4J6guTz8HqOHq1d8nGKtlouxlSWgaFJb8CKLYlvWfduUetQp5A1
	HMkduUgYktREtaTTSSyNX44ABbEpr5NFrMd84sY25fBtK+L0kfwS9bX7PtqkxFXDIYeJzQXv9g6
	k53lbCPsHmwi9w6b6noiDeQ33K6+KYCSj0HJqKD+ayW+YXKveGd+vEWTGVulooCGYozWUPjxoYP
	2Mp8BnS+su8y5Cj2B8
X-Received: by 2002:a17:907:7f88:b0:c55:8f9e:ad15 with SMTP id
 a640c23a62f3a-c5596609b62mr337813266b.43.1796867806625; Wed, 09 Dec 2026
 17:56:46 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com> <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
In-Reply-To: <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Wed, 9 Dec 2026 17:56:35 -0800
X-Gm-Features: Aa3M54o03mR4tWuSfpG35gf3DM_U-cTnHbvEXzLuVekVhkqQiK8C0sYTxmyKBnI
Message-ID: <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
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

On Wed, Dec 9, 2026 at 4:59=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Tue, Dec 1, 2026 at 4:15=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
> > 1. libbpf typeless ksym (8CPU Cuttlefish VM, BPF):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -----------=
-
> >    Resolve 11 typeless ksyms   152.6 ms    4.41 ms          ~35x
> >
> > 2. Perfetto symbolization (8CPU x86-64 VM, 175k-line):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -------
> >    Init                        131.0 ms    0.04 ms          ~3000x
> >    50k symbolizations          28.6 ms     3.5 ms           ~8x
> >    traced_probes VmRSS         15.0 MB     4.5 MB           -70%
> >    traced_probes VmHWM         23.7 MB     4.5 MB           -81%
> >
>
> The series looks good to me and numbers are pretty great, looking
> forward to be able to use this everywhere.
>
> Not sure which tree this ought to go through, though?
>
> Either way, for the series:
>
> Acked-by: Andrii Nakryiko <andrii@kernel.org>

Thanks Andrii!

Since patches 3, 7, 9, and 10 touch bpf, routing them through bpf-next
seems natural.

Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
patch 2, would you be okay with the remaining non-bpf patches (patches
4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
your ack?

--Sam
