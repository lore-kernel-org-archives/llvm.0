Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261401;
	b=Kf+4yNPJgKyjMxTHQqJd9a2DLIJhR9L14Fz7yC7uS1TSHWxhBq4YYqgg+YRYfEoOG+Vo
	 GUezxZzU1O5ne8PIc3dGwPAYKvhR1ujtlI6qdp/pdQxaxUpP/BkqHwvfdg0qiqFp+dzPw
	 DolyHblthlPXDwed0hXTnpy5clrfEUGEuz50V+ilQL9XpwFnwnuAyhn44fuYaHynLC+2o
	 XZofjH9O1O2LZ/8rUjRcuXu33ueX8oCNCIh3aoGdvQQST8DRMWe8VHiuK6dvm6Hx70K9O
	 d9GEj6hrK4/3iFULZPcKki5CuEkyfPZt3oPH93hSTPljjBoFYUuk1cg2ESSamb/+DQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=/LLVY8WNMtuLfG9TMOjEUp/VbD0icj/G6F3X9b8rgPw=;
	b=SgbBbjDfTfU/Nt9IAFZG9t2cNmB9e2NjfYM1UGVovMGPYwET7zy3wEiHxhHQTYRgQYoK
	 b3djci5ULvLpdp/42niZ6HNnzh5+rP+xxh6XPeAxu0Dho06+vFinjLwcQF6mLZ76AAAjO
	 NJiVXLsDFK9ThxLdVYC701EmTh7KJ7EvxkFLEoVWPXnhMYgZobtOhVnwyY6XqddvRUKEH
	 T4Z8SeGpKlGC44Qjw6vBHFqSQF9h/cASh+TmTfnXADs7aX7JrOM3M0i/M9w4R9QuUSNip
	 tEM1mhEX55AdgiJl2iNYLYOcBYsevOXeWQMjW4GmhPbjVFs1Z6pAHcPIepO5FhHm70Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hTIggV5D;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDF6606A32C
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 01:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FDF6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hTIggV5D
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db0791748so15691054d50.1
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 17:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796261400; x=1796866200; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/LLVY8WNMtuLfG9TMOjEUp/VbD0icj/G6F3X9b8rgPw=;
        b=hTIggV5DNEHtmnE7qipKa57q4L7hlfvczhtcXFtFuKg0QhW8HDrRUV8A5qRmtOnJH4
         DqC5/qtTv1kDI/oOrZBWLb5GUIX/CTPAPaWzP2ODLSwNQwui+3sdvOZ80/EnmRJJCFWz
         I1LR8JDmdBtW0/7I8QtsI2tOeQAhCzzJ67KPk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261400; x=1796866200;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/LLVY8WNMtuLfG9TMOjEUp/VbD0icj/G6F3X9b8rgPw=;
        b=lxBYyF9eifrkr7xF9EJWa/5zj2gBAywkssJLEY00cRLO2aY2J3sH6rejBvWqasq46t
         s2kRgrUW5ECZm/g0dS6Ovz1gm9sn4CQvG+CJleodu5K4JKheNvFT3+hHzKBUolSjep4/
         AXjmZ+wM1M/ikfdDG0uXZXb7fVTx9pmIwsECciO7V9IrjQfM/j2CqqzDsj40RAheMp/J
         wn8UdJtO61FW/gQRNS8cD/2s+xal3oFOhIUvh2yM5kSFRk90+5fvbspTTQSG0sFh5AqJ
         wumUBVUnI3oTm+jvKRblwkuBfy8GBiKeHIT25xCCGJDtIWmDKuOZV/adxxR/hrMj2kkE
         W1Hw==
X-Forwarded-Encrypted: i=1; AL+hErGf1PdDMXmb9amDIDtO7Zj/Wi7oqgOSGdQHS1Qh7RbPwhU7z+yLA0G8mA1FhJalNnhTcxVw@lists.linux.dev
X-Gm-Message-State: APuU4Z/5v/NZQDUgqTp1mkZwxIbI7Rffv3TMipC6H1UPP3LUpDn3dN5t
	1/i75JTDMeWIdIV3DxMDEm+CpqyL5sqcsnfYWaYxNRPPmzhXH4WJfd5h+N2MpZTU2HI=
X-Gm-Gg: AZFdTZemJnlFHFulKm8CqJL27XCsVk6Pb5hYV4uRXeluX6gZMQ4SxphfsESN2PnY6eE
	CX+1/x9VL9Lb3RXlGhVCID0V5us0uONmKwcpj/fJRWI/ix2pMQsCaclZKUIGIh0yBRl/amdFs+0
	Q+r+rTSHoXz+3+sb/E0jO7eXopDqnTSUo55g6zl8apMGU03I4VABYgfvWU6GF0gubks+/hip5Ot
	HMFpE1QxJeF+YmI13dxaGoZb8EQ6tMq73XRpG68pMAJeHWZ/GM+dr6j2yzwrT35NlzBAMZb+8Sk
	sGTkfALYJeKy2MdStsqMgGT0JjrNlBTJGWbyAyqw8KNWJon01H/a3En09MbOQ1gjDL5DgTUjhJe
	UW/UjfwcPKquvfpeyWlxE9LR2IXZ/OCdefxz4muNyQZp9X/30JiY9bMXmmr5Vaax9clWGsFQ99O
	opTk5CB/dSC/ic4N5BzQdQgCvHT3Kx2HFkr/Kftx877BbhLd4/lDJb3gRVANvOzOFir1GS8QqvX
	/M/+bZgT94m0vqBXcAjyvG/igb8ZxyafqERr/RBXE+TYUr/jL53FVs8BKKWpumLGSGcH17JeVRe
	3HW4+UF07Oybuj2XLh1aSWUnmVmViYEh53+tj2orpqdDH45kwy5tSZONaWcNhi/2tCXBohpExcY
	6fEqgahD14dRyOWvnQicgI8dpz7ZiWnn4U1+gZUSpxchEpup465WRZ/PIlIjo9Ujd4h7T3di3d3
	LDfi4RTX0KY6o+AqL4CsxOdAGd2Eex3ykmK2aCMH3oQCm0x3PUjgtBf0ZOCHRU6F8LwTlULMeXK
	cjlgRZnMBcY0y/yEOCBrzM=
X-Received: by 2002:a05:690e:400a:b0:67e:4934:63dd with SMTP id 956f58d0204a3-67e49347cb2mr14049305d50.15.1796261400091;
        Wed, 02 Dec 2026 17:30:00 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df338e8fesm18960155d50.16.2026.12.02.17.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:29:59 -0800 (PST)
Date: Wed, 02 Dec 2026 17:29:56 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Vineet Gupta <vineet.gupta@linux.dev>, dennis@kernel.org, tj@kernel.org,
	cl@gentwo.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
	acme@kernel.org, yonghong.song@linux.dev, eddyz87@gmail.com,
	martin.lau@linux.dev, nathan@kernel.org, ndesaulniers@google.com,
	morbo@google.com, justinstitt@google.com, llvm@lists.linux.dev
Subject: Re: [PATCH v2] percpu: do not put btf_type_tag on per-cpu variable
	declarations
In-Reply-To: <20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
References: <20261117220824.609017-1-vineet.gupta@linux.dev>
	<20261202110336.89af512bf2a336c18e11556c@linux-foundation.org>
Message-ID: <axDGFLDgI4ZktCmB@chrisdown.name>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Andrew,

Andrew Morton writes:
>otoh, Chris had a good look at the previous version so that and a few
>weeks of -next exposure is enough.

Just to confirm for everyone on the thread, as far as I can tell v2 is
identical to v1's first patch, so my trailers are still valid. But if I
missed something please feel free to let me know.

Thanks!

Chris
