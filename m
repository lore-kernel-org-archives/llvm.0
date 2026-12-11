Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018492;
	b=qX2EwaeKwtQyQcp9yetVGrUlD0ED5BK69zLSOkpkbcZ9GET5QJanj1nSYlbTGL4WjJVQ
	 +mWVmghBjo/1vMFS2av7XUM/T+dncTieS0mhEcOxOca3QmJyIGu0KBF6o1X+j2dNMrtuL
	 75TmWWQbMDdJzcWsma66TRpWo7p1rMNkug7tP7R+q7NbLd/Nbc4kOqA8czeEN8OCCCVZl
	 vLjsTeBZecYyeoPWMuLT3kaoZQAedRzGnmlk9O2iQdPfpNnJh0E+bO6SrDPteSA3+NoLK
	 /SQjxbUBbBemP/WsPSSivfzQmORsujc4nLyjxp2SZxgNo+Xx5aJPMbMrnsPACQZ4d1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018492;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rnxvhLawh5B3QeRMSeq5ZH8gQluvAAVZVsX4SrygfF8=;
	b=SanDBwxL5Y8BWkh+fKZT4Gw9BcLFXzD8vn2wc14hkLz47XvVYKORnfon+HRr013VfbUS
	 6wsA7RB9T2nA6gCZcdH2N/so8HNAyqgLL4ojOsvjONo3n4kW+E4l8WCBubNnTcfH7xl5i
	 NXMJRhxdW4wO3aI269Fjfqj/gpC4i2u5zh4h4Ukuir6klQWnlEgJNAsu2TK8ihgvm0s+t
	 aqOxn2+/SzU0UA5fcRpYe1mMslQbhE5oNaXNNA2mCzWnBft48e3kTn5LpE5iT1BjzGNpn
	 AgXlTTNP91pDt/FltU8HKZktI597Hcx/XlAYAsUMypxIkC6oGImlhubOiQXRUUp+MTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GNPmPq1N;
	arc=none smtp.remote-ip=95.215.58.46
Received: from mta1.migadu.com (out-46.mta1.migadu.com [95.215.58.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50CC606A327
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 19:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B50CC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GNPmPq1N
X-Envelope-To: llvm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=eF5Lb4ZZ7AJZmNUaFXea5BN1TyarxKaoTLFguqCdW/c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797018489; v=1; x=1797623289;
 b=GNPmPq1Na51q0qCGMbVfMiDblSze9WUeOhnG6pDYP9DBb021/tEryHsU9ApGd46YLk+ZlxDz
 LfSJnu5GJrpFQc2fw1N2NwXKZjJ8EIJ+1wQuapm2t+4RGXL+VUpPBUnSBuhGtcUQWNJj4TzzNC6
 AS9CDjC+TGs04+X+t6Qr+JB4=
X-Envelope-To: llvm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 91a81971bcc298af;
	Fri, 11 Dec 2026 19:48:08 +0000
X-Mizu-Trace-ID: 91a81971bcc298af
X-Migadu-Flow: FLOW_OUT
Message-ID: <54fd4a21-529e-4713-9f71-bc39a84b6a79@linux.dev>
Date: Fri, 11 Dec 2026 11:48:03 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
To: Nathan Chancellor <nathan@kernel.org>,
 Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
 bpf@vger.kernel.org, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 linux-mm@kvack.org, akpm@linux-foundation.org, chris@chrisdown.name,
 acme@kernel.org, yonghong.song@linux.dev, eddyz87@gmail.com,
 martin.lau@linux.dev, nsc@kernel.org, linux-kbuild@vger.kernel.org,
 ndesaulniers@google.com, morbo@google.com, justinstitt@google.com,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
 <DNF2EAZH47YZ.COJV5I8150K5@gmail.com> <20261208203007.GA3637786@ax162>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <20261208203007.GA3637786@ax162>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:30 PM, Nathan Chancellor wrote:
> On Tue, Dec 08, 2026 at 04:25:56AM +0000, Alexei Starovoitov wrote:
>> On Mon Dec 7, 2026 at 7:26 PM UTC, Vineet Gupta wrote:
>>>   include/linux/compiler_types.h | 8 ++++++++
>>>   include/linux/percpu-defs.h    | 2 +-
>>>   2 files changed, 9 insertions(+), 1 deletion(-)
>> Nathan,
>>
>> this is a prep for GCC build, so kinda in your domain.
>> pls ack so we can take it via bpf-next.
> Sure, this seems reasonable.
>
> Acked-by: Nathan Chancellor <nathan@kernel.org>

Alexei, gentle ping in case this slipped thru the cracks.

Thx,
-Vineet
