Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144261;
	b=gJS6dNXthXocfRXVq2PFe48SHuE/28YpyQ8zykI1e4/SRJ4k4+ICOTAsL4EpGv+53MOe
	 LM6gNHXEDaa1U3XZo8TKG7DD3ZfN0YV1oUF+cZvAF01DE+2nPVkzkXm6IpmsTgdDUeSwB
	 4cz8R4npbN4TgJY1GEnp2M3T82DTKK0ez0u+pQ92TzUSUZdTqc5qHLJa+E9eaiowx23vc
	 KtITq9+2LExQKw1HFY2xBgV9R3xfLr27Q2+r/c1IIVTXYF0GxGPuyO6LZ4bq3r3HaCY3D
	 i9Jr0HuZsJRMueubOoVkdiT7SmaBtRg5+ioZIjy1aN4Iwcd0ZB4TTcT33TZfCLWIksA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G2hcTU3YHssktioimGBk+LoprJCr2xfN+4Y8GhUEagI=;
	b=mLpD4qRrVbS8fNLo3xVpxnv9yAOr+O7BUZmBBZmxtvX2Td0QJfnptEjuxSkYgJGfRkWf
	 7QwpmxTA3z7A5tmQ6NCRtLKEP0WVYGw6Lih+VXi6fA35Nt80WJcX1OulrbQFBo1gmIvyQ
	 4Nr+dxtjyOpmi/ak+32y5fBzlIqzXZaflfLrnURtMrghrwTF6Xy9iWAmdntVW6n6vZ7We
	 RpNSdtoSh34btH/163s967MTWA8yF6JOrQFI/8R3KgxANVx+V51aCrS/P47BWIfpv7/zp
	 ltXfAc2GAoJaXFZ7YjeRer4oTeGwErOWOFfzPmpO7VzaZ60dWzC/o05it0lIh3tEj5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDBX63zp;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B603606A329
	for <llvm@lists.linux.dev>; Sun, 13 Dec 2026 06:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B603606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDBX63zp
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3edaso1305051f8f.1
        for <llvm@lists.linux.dev>; Sat, 12 Dec 2026 22:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797144260; x=1797749060; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G2hcTU3YHssktioimGBk+LoprJCr2xfN+4Y8GhUEagI=;
        b=PDBX63zpSYC1w4Vma/sbLbQtmD+EZQnErybr/DgpQQFbnIhP8gq8nWmFoB3fll0g+p
         dm3o/RMgiIISXBjN1pmfongtK+HcbTnLK3slyXOFnqfBkt8ipWXc2+8YaTqJ38j+uG+o
         bMnjFmPL1VudWT91qCBjo5li/jI5Z6LRrwHYvCheT6AUknat2CuhoWi314Vba/UX3F22
         qgZC2hcdQG1BAxdZXuLeFV76NPpH2rvlxC+1JyvtCVcqO/2kOgKrpicMFwi1i5Ph9jcH
         V5m9eJ9mzg42UOvI0OplYTAI2gMXBpLAtVTDUUmzigV6IDsjsQ1X7u2/wWtDWR4rJCLi
         Fv5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797144260; x=1797749060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G2hcTU3YHssktioimGBk+LoprJCr2xfN+4Y8GhUEagI=;
        b=VqEvxJ+sXDlytKlsYMa9RUyJ4So+4WQMFGvl9kWuiXI1gEGLVTCtY7QNiBGvaVgOKl
         Ui9Qdq1rinDBXGQukh+x+tCx7wPNzf81zw09B1zRzhSpnJPWsZ+7WHPc10W4dJ9XfmZZ
         7j1XnI89bexvmy02nK1G5UAK8vDqZBN6nK2KIEyXb3Z2EqYyzd16PAyMIQIxqLuGsRk7
         dEhSMjCpIzYrSX2nx4zhk8TRRvBP6Gwads2EUdnSHxW1xb/ayF1rMyeLT8ecaTfdamFN
         4/Q5TBEo19dp0nu2Z2WuVjtRLqCLdiQNC6cvLWCSC10ou8q7Tp2htztMyn8U6uhxaXGD
         zQmg==
X-Forwarded-Encrypted: i=1; AL+hErE/ZzmD3eIsi7cogSkGXhWNayjw4Rfej1JLtAhJH1Ti5QLFbJks0nKlgTd/EpO0GYQwhAZz@lists.linux.dev
X-Gm-Message-State: AB4q+uHxFyXvF788/ZosaLw4aS5YhrOzX3N76ZsRYXTM/O1Kmumq3+0L
	cRSAADNpoCpegJckWrBkswCCUxen9sia4upgFd3iQxyi2AiM8gp2V6HB
X-Gm-Gg: AZFdTZe3S/fRC3CStBZwEhS6sOwWn6gUpmUfu2kleMyQTw6Wk+eXkLIaon3v+4vU+1A
	6Hy2zBPFUSqE3i1LyXfPfoOBonBfJRN1V7TUbZl/R+XZ+HZ1vT4T4JlkfahYLDTGQe7PUzU+jwF
	ksriCOJa0mR8Yd5ubZnYYkMXNea94cPst5MZhZFvykwVcG4RsDT3RzXW8EQhkx9QJGTQq+pBs7j
	ulwwQVl2xVFFpgE7WQ7FjXQa5w2aDX69qdGezFUj4ROoLW+jFUT4up7Ry2nfGBsJS58KmOlQJeN
	CreLOWAfcrVLaCPJfVFzdEpnRXLO2iPprPsRz79mmBXsPfJSK7JOK50F+Pok6j4m6BS4hzcKPHp
	Q36lCShtAGDQCN0JpW67dp4S514mMO/VLezIvqU2s5PCjAunfg3OFsNuxjoHwq6XgBiNXioYVEQ
	wVJVS3pXqKhk7TU6jCbtpGmUcV7PiXFQ+82w4pfWRlVaDRUzdLdOX64eZO9NIoSgg1TGqVIQsAu
	xQoFM+OqUHdRn2VBgMJS0Al6N2brpHF1lulBVp53i7KGoxS/+WTfOY6AIhS3hnfVZDd2Ko5HkAo
	kaLf5hTjN1ZF3IS2wO6BlKxklPbXP2l9z5LImG8HnjwVpZYONanQgisiIOcyY9V+4qCCvyJB7lU
	Rk73GOR1+OaggYdsJ5dHo7U2Rcp42zBc=
X-Received: by 2002:a05:6000:2c05:b0:4cd:bb56:3cad with SMTP id ffacd0b85a97d-4e4b5149a63mr6978341f8f.11.1797144259863;
        Sat, 12 Dec 2026 22:44:19 -0800 (PST)
Received: from box (078132001202.public.t-mobile.at. [78.132.1.202])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d913fsm2227237f8f.22.2026.12.12.22.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:44:19 -0800 (PST)
From: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
To: Joe Damato <joe@dama.to>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Andi Kleen <ak@linux.intel.com>,
	Youling Tang <youling.tang@linux.dev>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: Re: [PATCH] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Date: Sun, 13 Dec 2026 07:43:03 +0100
Message-ID: <20261213064410.1508857-1-martin.ankerl@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ax2KmZ9voUl78HoV@MacBook-Air-4.local>
References: <20261103060658.696994-1-martin.ankerl@gmail.com> <20261211225639.GA2970893@ax162> <ax2KmZ9voUl78HoV@MacBook-Air-4.local>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 12, 2026 at 09:55:37AM -0800, Joe Damato wrote:
> On Fri, Dec 11, 2026 at 03:56:39PM -0700, Nathan Chancellor wrote:
> > I think we can just apply this workaround under a
> >
> > CONFIG_CLANG_VERSION < 240000
> >
> > conditional now, which would address Andi's concern of regressing GCC
> > and give us a deadline for cleaning this up at some point.
[...]
> Martin: Are you comfortable making the changes Nathan suggested and sending a
> v2?

Yes, v2 follows right after this mail. Thanks a lot for testing this on
real hardware! -16% cycles per packet is much more than I could show in
a VM, where I had no NIC to measure.

Since CONFIG_CLANG_VERSION is 0 with gcc, the condition is
CONFIG_CC_IS_CLANG && CONFIG_CLANG_VERSION < 240000. gcc and clang 24
get __builtin_prefetch() as today, and v2 still defines
ARCH_HAS_PREFETCH for all of x86-64, so prefetch_range() is not empty
any more. Your table is in the changelog with a link to your mail, and
I kept your Tested-by, since the clang path is still the same inline
assembly.

Nice to see this fixed in LLVM, thanks Nathan!

Martin
