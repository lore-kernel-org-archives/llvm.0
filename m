Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438029;
	b=q6/1yuaFPds74B+uY1y8Kq+uBeiaZ/qclJ4DxxbzqiYniqaHicYR5175npDFg96aORXa
	 UVJL/wbQmxC+gXQs099Hys6MbpcoGWLzMh6Mhg6Sdg78eAw0Dlq/ahlAYOmqEx8++fTG+
	 1WWASLAq5mJtVZiCatzBFrDgN6AAHTw5zcJuM04dxSIGfeCsbMOoTRrmMC56T6AR+snBj
	 aaa8Bpx5KrnkDHEgZY2SHyqZUk6X1B4uVS2N+vPAdbGthaj24+xUljzm5MAKz+HwXgjXy
	 TQX0moz/z4giTSieTFoN4tUjhkcfNcJNRhekTIhmnt3v7fmEQTvLIJaFv5IAKCWSxHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hnlXG4I9dXgnhGsofDxzru+/zYEHn7W1PfYcZ4yTLe0=;
	b=2+FVgfwCYYDvV7Qq0jACVY5Gdf6Bl5XVillH8C7CEPuNim8X9iBTtq1jvjY6KDN8ZDvs
	 mjxs01Gk9G3o/Q4KkP84PbjYDAOKlhn1/Mh4wxkfqjsNf4n+MyF79+jZWmABzPqWEc3bo
	 D6FfoW25fIE9vcxIhG0fm8ObrI31CZKee0NbTb0D+3B2vBPUWMGPTdkG/i/xHhxpG/5Y6
	 2Ah6FGAXuHRton2EFtSwAwF5lHikzI5fMOHnoJqaHgGDdhxEmmbwXTsBo6KPIS3+4ak/8
	 ZPObKFaMy/14HWZmfz0yt0yWgS3V214XjyL6bariX7cIfwfX/oKOAxl3jwu/1FtaEoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1PhvCqR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B6B606A320
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 16:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B6B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1PhvCqR
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94d593e82e8so88183185a.1
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 08:20:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438028; cv=none;
        d=google.com; s=arc-20260327;
        b=GK+ajP9RQOXIKtJTi9HcrsN/ih+rTY505qZXcJwUZA3vOe7xwYAdP2T8U/oUTsx658
         c5n0ZRLGsuA/z+8FDj3ZcDMzyb4KWADAqMKeTRRmCVgGbPAJY4uNP0DuES/UpH4hLdQl
         /6v1cuGeTkI+lhfjGvDo25FAP1OpCX1RqoaXGAd2XIh5vuVGJMqZDg152hFGShh1k9TU
         onvuETkQgo6GSf0AD8fZf6lyE3yMPGZ9NaV1CVWJPCFy89UJFngeGDV0+phj94sAMXoB
         liHCHCqhlCuETud3dFBEbRLJCmKUTQstr5+wI0A0C7p9x68jHHwgogDa2dD6eBOhHs89
         r9gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hnlXG4I9dXgnhGsofDxzru+/zYEHn7W1PfYcZ4yTLe0=;
        fh=phdsOz/iBmwcQmst323gTSFDrvbdaleXlAYBWJcIG6Q=;
        b=hAGCg91TaKnc3aolUTMHimqpUH/Ch4poL0zM0JqOJ4rtHVzdLH1Sdl4Xw6h1gDAJEM
         I/txX3gTR9+I7Aan9c6EhFuH0mW7NQOKQkBjl/VFLI/P6J71jmN2PFOLX+9oVmae81gw
         2esNKftf9T7NEUHDYYRGEotpbfcXFAX/RM+5X4Q2uQweTcgF41o+DaUkpkEV/PwW4lNn
         z/eKLJJPDOwkrRAMGS7hyPO0nIEtgGX0sTUcnAe6/VQmD4Ijvf56LhPZ2LDxYuk+BiL5
         y1cnMD40blHhn+w2boNQHL25ioWrkFYR6RBLaP5RNDw/XEjhP+cPat9HSjhhWXZQ5iTD
         Cqsg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438028; x=1798042828; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hnlXG4I9dXgnhGsofDxzru+/zYEHn7W1PfYcZ4yTLe0=;
        b=P1PhvCqRaxofFs5sCg6dbGY9kH6G/vMXkMMJe6CrP505Q8fD7VhtHkSSFSuRdwePNb
         kTqDb1+e/Q2xBwI8ImS9E9gK+rDIPk2WYAeZ0vmBRIGlfNHCdbL0j6C7EsiLmWfuAdWG
         9FkxI57j8xmOu5zz9YSmcwd2IM43vA/XGrwei+Cf2yxuAgOdxKURrla08N0l6JY7bNC3
         e3K1NXuQ2hzBMyddXKWpkcSCpbCSxX7euftq4fYZozGmQgzWitz8IIN6bHYhZmJPPEY7
         YshtKtMkB0oubpnnoXJEBb9k39JES23xUUdGrhMFcoEorq6/ubhwe8OO6+z31RyA9NNQ
         xaRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438028; x=1798042828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hnlXG4I9dXgnhGsofDxzru+/zYEHn7W1PfYcZ4yTLe0=;
        b=dBBjd4U50M0rap4cOnHcqbkGzWqkWnNckl8Ay5ntwdo1I8u0ybkx5o4xQDZu7Ne6Q6
         Xqdbv8S+jzsTvT69x2vJs8cgDPNFz1rgrHOuCDgNMtmOWvGkRKVCb7NoZ0gcFGfYH51e
         Ftw4Y/RWVf1J5gDPdIv6CYuOFqf+tIvPwuTUattHmY7ViPuiW9WwcpC7fkAnlJ+m31E0
         koRpLPcuJyubjT17QzPLur5wV3cmy5epfdpxzYiv+so+VuYYnPpIoY7m6hvlJ/75DxMx
         WHbioS/WJb7s+moj8JkgmS0enm5H+FdhOLjOH61qNV8aO8hhrGGTUxrtrM4zuzL/9wve
         Kkew==
X-Forwarded-Encrypted: i=1; AL+hErHVgJ53f8tSxm3r4ecyxt8xe0kg8ab0L8hFrkbU+9vab9pK1tJPoaVy6d8HluXVPLjgbwlj@lists.linux.dev
X-Gm-Message-State: AB4q+uFkE0NTIaXM2ng2h2pnOUBn6Cdx7QjEbID+nPzRELl44SgJfE8f
	Bu8fKzw7hYWPnce645GzejoLJE2ZBQUPaU6mxKBKTakafcYR8oYbTKUWEsDWoyQqZtaEfjaiEac
	D6ykxOzEuknIXQAXy1t+BHT57/ZJIrFE=
X-Gm-Gg: AZFdTZcWxMp+FQRbYzCZq6ZUDhH+tlS3LvIeqNT0roFjE34Nby8orcroQrD/V8ypOz2
	QF2r9lm2IMQBW0Ad98uECDQqWfn2asgeCy36V3u37mPCxwqviptLu+ptGmJrnZWCkQ2yOnqtDMi
	dpm/cwH6TxcV85LkttcbswxKOeSnQodBNm+8/aUeoSaGVmQxAKfwUfDNG3Y396WfkUb3Gxl1sAJ
	CFuGI0niBdEu5ha14gjymMDLXtc3Hhf7XGEmO/3Yau1gIzx5YsL7516JVLrLLv1SOYipAmk6R2l
	ggpdY/1kB7FrAQVBDLP+RsxOftxzN5ruOXuqgJ6rCx4h8G47+1Xz0L2nSA2kaJMyH31MaUXNysC
	g/VPcSePBs4fgSAB3JlCwJvz4852DYq0+SE1hG/vb6x0toY/oxFqKGYV9776sG8oaHpW15w/kZW
	UTQomcMufBIePpR19oVPKIT2AtwA3i115uhucqcFijmxDryhtZZvwZG6c6XwldT/FwFsndelSwr
	Lymhec9Slml6jXxpuazyDw4VDudeAKunyg=
X-Received: by 2002:a05:620a:2801:b0:94c:9b36:73c6 with SMTP id
 af79cd13be357-94d80042f47mr436743585a.36.1797438027551; Wed, 16 Dec 2026
 08:20:27 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216152913.51fb22c6@pumpkin> <CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
In-Reply-To: <CAFULd4Y_Abca0Jh+xy1rn3aNux4c=0wGeHvHaTgY0atm9iMXNA@mail.gmail.com>
From: Uros Bizjak <ubizjak@gmail.com>
Date: Wed, 16 Dec 2026 17:20:15 +0100
X-Gm-Features: Aa3M54qawisPBhlx4MbAJF0k4N5niMa1FK1Y9mvoqjc3Es-3KBtU73ddRj8B0ig
Message-ID: <CAFULd4byTQN-4HP1=6VnLt_ApUnY_qdM=VGQ0NWqeQf=MB0kpw@mail.gmail.com>
Subject: Re: gcc sometimes spills the value of asm "m" constraint arguments to stack
To: David Laight <david.laight.linux@gmail.com>
Cc: linux-kernel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev, x86@kernel.org, 
	Alexander Potapenko <glider@google.com>, Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Nick Desaulniers <ndesaulniers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:07=E2=80=AFPM Uros Bizjak <ubizjak@gmail.com> wro=
te:
>
> On Wed, Dec 16, 2026 at 4:29=E2=80=AFPM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > The kernel contains many functions that access memory from inline asm.
> > A trivial example:
> > long f1(long *p)
> > {
> >         long v;
> >         asm ("mov %[p],%[v]" : [v] "=3D&r" (v) : [p] "m" (*p));
> >         return v;
> > }
> > which generates the expected:
> > f1:
> >         mov (%rdi),%rax
> >         ret
> >
> > However if you stop gcc using the register that contains the pointer
> > rather than move the pointer to a different register it can spill
> > the value to the stack.
> > So:
> > long f2(long *p)
> > {
> >         register long v asm("rdi");
> >         asm ("mov %[p],%[v]" : [v] "=3D&r" (v) : [p] "m" (*p));
> >         return v;
> > }
> > generates the unwanted:
> > f2:
> >         movq    (%rdi), %rax
> >         movq    %rax, -8(%rsp)
> >         mov -8(%rsp),%rdi
> >         movq    %rdi, %rax
> >         ret
>
> This is an LRA (register allocator) bug, and it is wrong-code rather
> than a missed optimization: when an earlyclobber hard-register output
> conflicts with the address of an "m" input, LRA reloads the memory's
> value into a stack slot instead of reloading its address.
>
> The workaround is to use a single-register constraint instead of a
> register asm variable:
>
> long v;
> asm ("mov %[p],%[v]" : [v] "=3D&D" (v) : [p] "m" (*p));
>
> I will submit a GCC PR for the issue.

PR 129599 [1].

[1] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D129599

Uros.
