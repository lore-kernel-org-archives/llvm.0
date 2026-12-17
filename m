Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797503836;
	b=ugCszX1g0L+pthef7ar1Iu6ytAxPCeDYuOPoWZZM4IUJu3a33l0EMKEsubpPDKAs86Xp
	 Jyrl7pv9+adGV6do6AuZKRMnPWO7hn5GGOFIDIJu+N97lw3gzDyFbHhcjHDUAXSvENolU
	 IYaLddkNjmqXgqSVPPP2fafun4zGo14sAGpfXPCe9FDfr35UR0eJp3ZXEJ1KNCegjI9jB
	 4Z7Ao2GROiZOdjG3LO7UepxH/dNaAygouUHIf4X7y68kUaCq7BJk+1SRgTILW6BykoOBE
	 33hczwCat6ZDI87Up6LCmMZZkd+q2WkKNMMsj6CtZvD+teTcPfmuXvr7NJO9NXCeTWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KgdphhfOHEhDPzD5V/7TWDgF5Hld1OnM1d0ZScACYdU=;
	b=akgxbLaMXqTH5R4WcYprOpuzFVabtjEH1ULzW++NPIdwWATrIVixWDPENF/azRf4C4Y2
	 HaFpWiPNkjWTIIL5FKtxOnqMwfz94sTqXd1zpr+uJiL5Ac+vGACxFyg7FnteHqtAFvAze
	 faJ42eSqVPCGt4p3hssHFszIu3CVcC2jOXr+Fq8kTwBS0Z7rZgce+aOkG93tNTxXNRcsb
	 EynLWSnC9mOCNa1vsK9rUcciQPV9XjCZBBjSFhwTuIIe0NB7vh79D6PKVtgdtN4S9QTsm
	 B0YBAR7W+v73PC5y3W1CUnhV5OkT4/ENf3eMFSDoCabhS4an1PkfEfLrrtTT++mYFDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qR4QY/JX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B80606A32D
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 10:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5B80606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qR4QY/JX
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso306202f8f.0
        for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 02:37:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797503834; cv=none;
        d=google.com; s=arc-20260327;
        b=rfYKpraIiO76tzZQ4wj/LletP5WeopX7aqvu9EA4NdG50125c1glCPKipGl8lBfOVx
         c+p7RUrR5cwWmRWxBeuYXUziIogtUXWdH7j3m4asVuztYcRnIsqlMwV5NN1pXT/ktJq6
         FRkfRSdLJcEfS9BSuq3XBUh43PyLGl/S49kmxqvc9oDsSuR3SkW0nYzYFH3zhUsfXU1t
         FMDzmWfAVtO3wrrbkWIAiNP6Es87buBhkYra5J+PT1uZkhG+C33yHffXolHW3/dO+dNd
         o2WpRpJVdO8ItPr3A156l+2Uk+SOjNPZH62mlHVJV7ExEUFJRIqOUBOw983S1ap7mfbn
         rzKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KgdphhfOHEhDPzD5V/7TWDgF5Hld1OnM1d0ZScACYdU=;
        fh=nAfYy4pRyNU4BGBvp1SzWcRRgLfwFrPvT1ifgPmSodo=;
        b=VKiBGUgNxUg8T9MnPqT0s8QeRWwrmnQ/ZBIoyA10C3KohFu9UU1uBqqIOsSN1h9hJI
         ZwTK86ijm5WIILBN8v9ewghWChU1unQDqtmqDz/dDWpm/gK8Jpzh3LrSUF0UIlPDUcF4
         QpITQOwmEWgMRPV0h/czs7xVBuKeLjlg+D15UGIIJ2fkKBcKv3LoBlCUdiJwf6n1BIhc
         oi1CJp3gWBZjf6c3ar3nxGIYtnz5ZNHt7tuOwexL/4JxkgoglbE4dVhqP9jn7DuOy4jO
         YatJoMqizQnFkg8nYO78vBcIZOiwffvlKZBoXA7HRfrDFXakNz9S1OKYCtU3KxmUysk8
         LL8Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503834; x=1798108634; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KgdphhfOHEhDPzD5V/7TWDgF5Hld1OnM1d0ZScACYdU=;
        b=qR4QY/JXaUn+dWO5k9oiUQkDw5TOGExHP34THbuE5UsXPs3nxTwL7ghnBfJT2OUEA/
         MEBP1qiDtf5x+ee9QyTKTh8rcaFPVi2NGJGFBmOSUJXRstKbDyIpfICaDqbyyTyRbgd/
         GM9QXECCswWZZNthIcNjkCq5UIZcwi1dxUWnY4gZW9taUn7SV1e2NOgF/L3hUzIGXZ1q
         H5EtTMeBOgfwYtGA6Ep++YW27gB1z+WCoZWFoy1wwbYCwfUwLWLNaJRGRCxCrwp72TQj
         PgChclHAPFp2atPXOz/coKYXOWPn+MCEn8Uep7kHnHk/Dy9pmn2cYCR4z/YbMqyN9fHf
         zWAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503834; x=1798108634;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KgdphhfOHEhDPzD5V/7TWDgF5Hld1OnM1d0ZScACYdU=;
        b=AFrVou9C8cdV7Xaosflu3SpgWsdr21HilgJ+88zdycNmSSIAtYP2xSCKXpWg0+mdOm
         PWZfRtFfUmELvB5kFu+oBAGXV3INYyj5/N5PAMwwZeQJV49QnbLrmeX+UYnCHi/aUR7Z
         qqFmAUljTBYPhxB4gXXHdYVnll8n09wKlj8nm+axMwQPZp5zqaph7kaIUa2vcFpbG3mx
         A52kCUTcvuGlEWdp8dqdHcMwdjOf9Aim+9qLg5hckgzfMTpLBkrc4Q8ASm5vDYb3g/xe
         PEEg8uH1CXHSjrhg7Oqwz2oIvtb0MldQhhvkFQfinEf1WBPC7v2p94fc8D1LWi6Tpsu5
         gm0A==
X-Forwarded-Encrypted: i=1; AL+hErH+aTLFwM9xcbCMpOfU78sEWM7iQ/Kdx51b22oEJJuXCHqImKTnD6cFV33bGIcBlfE1koCK@lists.linux.dev
X-Gm-Message-State: AB4q+uGy0HkvTUI677i4VeJPC/+QWVaOdpx+bJOj5sfMNLGFHIR6W5rn
	fi2glC2L86pj/8SXEHd3zlr+9/8daJY/xi9eg4XTseOmaW5hFQvOxYyZB/YcFOdILuD9UQzdLFX
	TXa8xN/Tjhj5/0M72d5Cb3fEK/ZPgmK4=
X-Gm-Gg: AZFdTZe7D9y5CvNTTA+Z8/t9plMnvgF22XGpgoW7SDUJ7lwWJK1EqKmWOI6VopF9k+H
	DBnY0L9yxO2rS4pXeXHdIVWQ1jYKzyx2kBp/gtu0NwNiesx93Zy94ugSNwzH6tGWmg8n4/Oe3w6
	mkwG+dvPFewj54aHYzIb5mojoV59YKSOgnxiCyXkkpWnfVppzqoutEMvzxwfGT6yAqJLYS7MEDJ
	3rgHyceCuTRwyZgsD3A/yepXrRaV/VOnCSqysm+ZpGWX+/ZHEzM6OpHnD1k+f4AkC8dpu7RiNK+
	xtGe/ZrF55H6vFnO9eQHWPNemvnwtNvI67ZYapxKsMBuBeVZBz1KwOoeQajaC7geA2p++WBXUda
	jlGyVJm6TZwiBrBh83E6C8J/B16IfoQv+k46EMt/SncxjaFnm+8OMVI/e+8wSBAwMj69gEF0nYT
	T/ZtG7FRs13Ot9spEDzFO1yobrSASIkBqSRPCnIA==
X-Received: by 2002:a5d:5e8b:0:b0:4e4:c9e4:a45d with SMTP id
 ffacd0b85a97d-4ec1d0dcc05mr2644662f8f.30.1797503833766; Thu, 17 Dec 2026
 02:37:13 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-batch4-work-v2-1-be7e35af9fe2@gmail.com> <179750270610.3443699.15453206292673068815.b4-review@b4>
In-Reply-To: <179750270610.3443699.15453206292673068815.b4-review@b4>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Thu, 17 Dec 2026 18:36:58 +0800
X-Gm-Features: Aa3M54pnKb2REGScb0lPDAlhjPid8GyXIN9SmYj5lvGgJxNffwfoKQ2N36uRUqQ
Message-ID: <CAGdLfDeUmBziKR=Xjxw7AV6RxGZRr0ZWJEMKYUTKw10F2+hrPA@mail.gmail.com>
Subject: Re: [PATCH v2] rust: block: allow configuring DMA alignment in GenDiskBuilder
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Vitaly Wool <vitaly.wool@konsulko.se>, linux-block@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 11:18:26AM +0100, Andreas Hindborg wrote:
> Please rate limit your re-submissions. Two versions in a few hours create
> unnecessary noise on the list. Please allow people to have a look before you
> resubmit.

Sorry for the quick turnaround and the extra noise. I'll allow more
time for review before sending future revisions.

> Please also carry over the contract from the comment on
> `queue_limits.dma_alignment` in include/linux/blkdev.h: drivers that
> set a mask below 511 must be prepared to handle individual bvecs that
> are not a multiple of SECTOR_SIZE.

Thanks for pointing this out. I'll document this requirement and the
fact that the block layer may raise the mask, remove the comment in
rnull, and address the other documentation and PAGE_SIZE comments
in v3.

Thanks for the review!

Shengqiang Zeng
