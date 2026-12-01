Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093676;
	b=Jb1orYZyT+7sItxr+Nw1wVbgO8oCFHjFIoblMEYQE3xh+iJ1VEmXx+U3CYUaFldLsPfY
	 ISrnG/X/NcB9qcweN9QhY/01j5nFEHCSxQOmxi4f+lvvY+5zVHKYLlZNJkrXDDDiwbOL+
	 tSv/PKBGgGNp+vRdo3HO6rvuetga+/S7/RJQsF6YkNLJzFnOnnLDKPBywzDN3HgEsPuIR
	 mRIseCs4GWlWqXNyB6Ov/YjMyhAVKTYOr17QSayjWsHSDOdobgP2v5BuQcoEtVtI88G5w
	 HnnV0OXHuQ0BeQjqQqmfbJavfta6VXngESyDBJdLBS7pVPqAYRLqha9P+HzOb+H521w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iEvNd1tPyXup4QIFbqBb069hszfe1Qxj8M7Cd7YAGrw=;
	b=jQYecgiwVl0nhYWyoNdguRw5cyggfrQf3MUVIgriAidixVPxe1tsGsYfdGkmWnTH6xQ4
	 WWjGaK3/meTgIZ1U+d8fQ7Iq5VxuEM9Q2ZJpDcZXzJijdY2yt3ZbajA2mlmrQLPdzVy/B
	 aXD3I5sCwBbQiKpYov2q//z5RuzDnfuAY6V8gSPjxBCxEBEHf3m7xQ1tVFBJJm/2oqEPs
	 ijB85b5f5jhEHqpnjHnM5H+K1ZcVgSX/oS7Jpw+beoXH4s3WWuDTsxFpTNBPp0Bkw8ZTU
	 /+8nj+qqi5JcrJb1EQ/fXNBPV2i3YRXW0ZAA5oOjUKN29/ZaSMxtsLQs2qiAG7ZKZCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h2WWG2YI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A41606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 02:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h2WWG2YI
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55df91cf1e0so375721cf.0
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 18:54:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093675; cv=none;
        d=google.com; s=arc-20260327;
        b=JXGKA+GzE7tQ3Cik+dm+n3EOC6RmVg5iAXhaw3dlgPm9ua+PkUcu96nAJNU6EIvEf8
         cHMsFa7DHoCCjk+O9GzT7QdQkBfQw8+LmBsw29ouBxcKsdyTGINXu4FKn+wYpIQQCXz1
         wpooJA9ShHu5CCb7FHzm4CMd1SJc7bFHCaMD26kVYWkL2yOt6/8cPULu6eGuaBHPg3tl
         R4+X05C6sr6cNRXpQKwvIyeeSx2EXG53nOvjH0JKA2m8UuCVJPu4aIx5+NziwrtSS43g
         gHMXZn1Iww4aaoKYvXzaKSHKB0uQGFS977y6U5HIcpV6q3kt9egDyrdP/+F7audBWiNg
         ZtVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iEvNd1tPyXup4QIFbqBb069hszfe1Qxj8M7Cd7YAGrw=;
        fh=jKxJIFm8qnvJjPZFfficlq3w+mOy3FRYp9T5FAu/L24=;
        b=GfKazatir2hE303qbuvzIj9lQ4WItaRDu1GozjNUUoSslu9yiozfWfL9YGffFiv88D
         XHTL82zPGw6OPR/b6uJdVmFvIO2YlhrDe5TnWjWD2fb3S9Qq6x3TeIC9R8k9iVilcrIM
         msKgFc+enYZMWcqM8/H659cslVlDAMswR34Eq0n5DfhyjG+W7f7maA24+/T/nHN3IDtO
         daYbVZ47rIGSJd4soRTWTT0JpIAppkg1pNOMIZJ8X3khZI91VXcIuLG6VRJqluqqwWAB
         LIXndzpp/RoKA4k+9aGYFGW9JRzdPkr1WI5zvkK7AJkemMvM8/8QmKBR48Zmhg9l/ZB0
         b04A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796093675; x=1796698475; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iEvNd1tPyXup4QIFbqBb069hszfe1Qxj8M7Cd7YAGrw=;
        b=h2WWG2YIE8ZRpVRhz2hVO6b8C0glq5xRICCmmS+KlPkywmsYJLWvBCC8uNzuKZPSAt
         nKJZMk2qxrpX2X86ZlZpR1je4y7ODKmVih8Sv8FZnMna8vR2E1mK1rDKcinW7+ek+qXa
         eKyk6X83EJjgWPhTgoR87Ef0oPgILbEu6PE4weeO2DialPufF39lR1nM06PVFwWuH92V
         xpvp6hz1nJObuQ61jt86Y+4f2sPkpezT9+8Yy3iGzHXprU/PCGVRsWBgU5Nq4iP8DjDd
         CjSF/KUDKCJcsGkrzTCnSKI+X4G4EV6CUlARHXQrDlI9YlOqviJ5xoodUYACx5ysyGqN
         kL2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093675; x=1796698475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEvNd1tPyXup4QIFbqBb069hszfe1Qxj8M7Cd7YAGrw=;
        b=D5Ik/pLJV6aGdbpsRk+lfNnUajFTCaWdE1SvjT26sCqVZtzP4Y5EO3Be8kv5NqJCbT
         INZfMKQx609LXBwIc3NL5/Etphx3pL0tu8vXhJUHpNQUgNBhpmMeig31y04xAmGREUzp
         RlmmJr3eyURpEg8fY4Xuu22OQVLsOeN+PSecsooQ6bgWqWsfoACWOjuGkOAF979Pq2GY
         fFxw/YE3rL1Mm2QFIQ7VD/FLK935KlaAv6Mcv3KUO2nek2ElUwGzyNeJmPnXM4JNq4aV
         9b1/u9l1FdKgF29OFYE3FeMJ8APOjGqAx8eHsNGXuzcdKW+vyD9ifNRP+PFCvKFkMMWQ
         cgyQ==
X-Forwarded-Encrypted: i=1; AL+hErGjCvFYHmRXipFgkw/utWZXaIDV50CmlIRvbSypetxq7SG3BGkVGCphZrVSukGQCRm6fpRd@lists.linux.dev
X-Gm-Message-State: APuU4Z/JvgXPlz2rlouW3QqzcDt7RdJznyu9uHOmdBkoDfH9KQqxWG+u
	7aIcbefPPzZ2mV12+fs84uuiYUB/lcc2f9iXHJHiDFCxalFbEgWYiU/alHzqNG1oO/f0HTSKgiu
	FIifnChT0mPtrMyF/gQo8XpfbCk7px4nbg4rNNj9u
X-Gm-Gg: AZFdTZeu408Zuzumex2xaRmwjxhgU7nNH9xUbPDQOd8ntJnG3cBXYOASCc0mHrI/fDL
	ySe/oy4q5Oz+bj6KylAHA8Oa+pZxZeWBCLs65iP0LiBo3ufcCoTzNhPnFUrIpnQuk6xGcBcw/lV
	CVk5vtwjhhm7ScL4adyV34arm3J7uLQOxDVoePx1iyPKKSlgV6Ry1chfzLVrdmZY7ykFUQpUYMG
	JPej0QiJdJJjDp6rl9cPawf9FkGt8gW4l2ITwQP25HZLEV+WSyZ2wQwCuYGKBjXwMCEBt1gLVtF
	RkJWdpV5dVOhqxPNsbdNkZobAiQn4waGkl49olOt+xIERAarLZazhjmKOqg5bDXA1FAsBlK3oyM
	BZgF8GyBG+LpINJCW4JIEnFV0UJ/cVCE8+M4=
X-Received: by 2002:a05:622a:4d0a:b0:534:b7b2:634f with SMTP id
 d75a77b69052e-55d890114a7mr81502931cf.8.1796093674798; Mon, 30 Nov 2026
 18:54:34 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261103141226.28507-1-sashal@kernel.org>
In-Reply-To: <20261103141226.28507-1-sashal@kernel.org>
From: Andrei Vagin <avagin@google.com>
Date: Mon, 30 Nov 2026 18:54:22 -0800
X-Gm-Features: Aa3M54rf296CiADTp4Usch7sD1gG0-hxjN1qYnWVmpUvs2bTk3hIMIv1XJE8Pk4
Message-ID: <CAEWA0a5W0taFKURfgE74NCP_h1djDqKYccEHOWRgU0ns7Yk2ow@mail.gmail.com>
Subject: Re: [PATCH] selftests/timens: print and parse time_t as long long
To: Sasha Levin <sashal@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>, =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
	Nathan Chancellor <nathan@kernel.org>, linux-kselftest@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 3, 2026 at 6:12=E2=80=AFAM Sasha Levin <sashal@kernel.org> wrot=
e:
>
> Several timens tests pass time_t values to printf-style functions with
> %ld or %lu, exec.c reads one with sscanf("%ld"), and exec.c and
> vfork_exec.c take the absolute value of a time_t difference with
> labs(). On 32-bit architectures where the C library uses a 64-bit
> time_t, such as armhf in Debian 13, time_t is a long long and every
> timens test fails to build with -Werror:
>
>   timens.h:72:48: error: format '%ld' expects argument of type 'long int'=
, but argument 5 has type 'time_t' {aka 'long long int'} [-Werror=3Dformat=
=3D]
>
> Clang also rejects the labs() calls with -Wabsolute-value.
>
> Cast the values to long long and print them with %lld, parse the exec
> argument into a long long, and use llabs() as timer.c and timerfd.c
> already do.
>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Acked-by: Andrei Vagin <avagin@google.com>

Thanks,
Andrei
