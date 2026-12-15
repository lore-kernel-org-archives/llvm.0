Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301455;
	b=ioVZIbp0p+oaDao3zjVz3iW4cdUOXyqwDUuhh3Px4E6AxVLThaFj/8v6XEQ/qLQAJmLD
	 JKJmqa30F14lGL2j4gDXt8Q3drqbzf3IL2UEIl4ZclIIx1uehHxAP8+wNPTLxldKl+l2V
	 9TOUxts7TvWypT3J8WYyzYoXGB/KDmUZtLIQt2dqqiez1kavMgYOBPvUhfe4GKOPFconR
	 zJCREIwJvHGo9/Z50Dx3ivvCIRxjl3s3k8RRAUNCxcRJHP/wi3YWv6DpcAVGTr+irirsN
	 fv2njqMIxaiAA3ntcgp9QJ/nR91SrRf/q27+i4o9qd08EwgoCPRyqEYl6f+sXixI7tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=V42L3K4HUcxa9n869X49joZIeJqoe+wCE7LkyviOhE0=;
	b=46h58HYUuK4TfpKO16/Rsaf2XyKZjvrU3imjb+ZLpX4do1hEpVrT+tFLjZIM37lE+XU/
	 5ZfzsLYJ2RD/zoNhpDpsZGL5GmBnNKty6MNNVTosLVa78OHiNdmLHBpVNNeTcvxyVPo6J
	 8s6KFi5/6Orq5CPYAdfIT5fNYFDZB0h7tjnrDeK9Rya6NCyjFN9AooDbDBpHCnCerjSHW
	 GkwXMkrgSjmOaRYUQW38nChEfX+kBTQEaH5u0W46BWibeOmY0C+g8o6jp9giUZuSuqfNp
	 mOkzdnR9Uc0rsi69rKWFOHyRdJCyvtDJ5Xpajx9uCbP1qbAQ9AOtTWmQe4s9vbUPgGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7PkCZMy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E23E606A321
	for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 02:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E23E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R7PkCZMy
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-677bc4704cbso285787d50.0
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 18:24:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797301454; cv=none;
        d=google.com; s=arc-20260327;
        b=oD0q8S5ko0BZuKkIRMsRWJUJfV2jLb/IvoesQ+x3RxGcF6yT9/I2O3yxIrrz8sE9Th
         bQU5DYf1kcvo6hGrrqnmlBvAyV1R2fFyIuIOOMpa7fBcWV+eYgiOAfI0UKKjaB9wr1Tv
         CJ9ita8o/Kuzgd3CjHd4Xfniss9L7zn6UaUG77nJVDAJ6IuI0Ds5PoN0n26y1n3xoVrj
         D/VYTKbl/Vgbepyj4eFd8RljludlbOBULQi/4VKlcYQ1XnuQR2yBSAkjga147ifUG7eu
         ye3RGa+zEJJx4mjVMud5qFmyr1BMUbkRerhmMbidATInCeowS/3QNE74QQYyTcs3D0jJ
         Fofw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=V42L3K4HUcxa9n869X49joZIeJqoe+wCE7LkyviOhE0=;
        fh=UiiAUWyde7ddP07MJCSlShRl9bh/hJ5gX7JLKXfdKcw=;
        b=JXdcgWKi0JZxyQWGEE/2CMV3gYDv3zoM3JO8GR1eAW2oEU/7cZdOATKFaIs9DkakQd
         mpFjkcLmjrbY0Q2g7cApS2yC9Rn8fRioAhpCsF85dJRxHv6gYmrGoloDGWJZHY1NwwEK
         kOZ/kqNWMXuQQDOfhjOeJO3D6uelcjZtjx3Zge6ME3yYoV9Tr7QPL7UzfxK+7kpg2FER
         w6kQ8PVGLuCMm+2GRFHr0fM+BZtcCbxfO8tD14uCi8W7CoruoVYVKFNTHprvkJ7Zs8Z0
         rOf68/3N6gqUeMFLYdUXw00dxxCHjRpbENqmQY7BZTD+jYgCPLgloT/7DL3JqKgG9aAC
         JFQg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797301454; x=1797906254; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V42L3K4HUcxa9n869X49joZIeJqoe+wCE7LkyviOhE0=;
        b=R7PkCZMy4b5dMedQPrmwVzO/yoQyQJo3OYjVdl/ThhK94S+WaBBXfMaszrsBDL2RNq
         eGMpAWOaCB/yLWI4NaByHaBa/t2GAfVzva+QULluPupDdeWokC4e8FaguZfepX3T6CNv
         IZDFolwUGqNn037oSf9flVa2yNhgf6uU64+Kqe03/Z8i9pDad1/H7ABkvXHz2HXu+khK
         ZAGwM8ZjxAxKhsOuI1frVekamj2K5nwTdovSR3J+JMKKPlCPoCDbwBHmaYHchSg3pKYP
         65dOlA/U3Oclk3wVeE9yFWy6gs5bn5GBOvLlSdqTl6ETLOVmnlsv8cxg101w0nm0ARte
         C0bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301454; x=1797906254;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V42L3K4HUcxa9n869X49joZIeJqoe+wCE7LkyviOhE0=;
        b=UIIeRNWZHMa3ulMYopFygAzL7ssccjDfMgOy8hM4ZIpaHyNw5gbYIFn8rJX2wUdyhI
         70v/iBYh/LQi8ka6oesJRaaTo6Bdv/svTdeU/jp1TuBU/DwA/DluIscT+KwRJ24Qa8oH
         dABHc0bHq6ocUXaigRvU/OVl1MPBzmu6Ad7sisVgiBtI+dWWLA/xJLJN0PkriWQF2g7k
         YwWo+NGXgK1B9kaD1D5mzVYHSvnREH6uB5qXCSDvPNq3dtEbR5zE7g1DfC9WJsQfEcj6
         Ewx61cm8w0icfqq8piDuBRpz+3GkqRoZFBZ+uwi4ySUgnFoANBljrroLTS9z0O5cg2Tz
         Dh3Q==
X-Forwarded-Encrypted: i=1; AL+hErHDyCF8b+kvGHA0oMar/rd4aur1ArbPLFYG8TPs/9zt4Or3WfsiRjW04zdb9HHr8vmCCSco@lists.linux.dev
X-Gm-Message-State: AB4q+uEhJgggsjRJW7yxaTndarMi1wBChglvnsm5bjdSmmbrDnpaKhs3
	dd8McjGtAyDRlnmuEylfDw+9qjemSl+rgJNp7PuIRLc3IzulcE26N1/cGgTBYk2ZLGUPaMuxNSQ
	Q/o7tLUk8n5NWgJJl9LHW3CY2scN9eGI=
X-Gm-Gg: AZFdTZcsNYYGAlpzjlKWw7s0cupHzaHXJj5TmewkFq63O8ZF2Cr6xp+AyxLJcCnDBIw
	8iVDQSMU7a4d2mpMvMRcaDKIYOMX34VtC0jflWwCjH/Ae9VaIaQVk+V2PVFDOYyBpP9Gv9cLIP5
	uYLK2rA4hKX+dVEcfqdUsfNKTZNTJaeequCSrPMitTSM+7lgoTAAyntwOLFPuHGPNhHMo+dhSJ/
	bws12oMjhW7oUMS5MRqjlV4l9x3govsZ1FGmOtiDnUIUGBi3YXkMlb+09pLcG5iOtsie5OtSAqe
	sxI2JiX4ynanehBZTwJ8yqfEH1cC70kol8LVYG9ghjORReLpSb48w5NSiCl3mwOvE3e1dOPopkq
	WtDJM+3YJKJuJ4O4MTxvw+veN3dmJB58NA89/jQ==
X-Received: by 2002:a05:690e:1383:b0:67d:b8a9:2575 with SMTP id
 956f58d0204a3-68067dc6783mr2595257d50.30.1797301454290; Mon, 14 Dec 2026
 18:24:14 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126105325.2521938-1-luolongjuna@gmail.com>
In-Reply-To: <20261126105325.2521938-1-luolongjuna@gmail.com>
From: Longjun Luo <luolongjuna@gmail.com>
Date: Tue, 15 Dec 2026 10:24:02 +0800
X-Gm-Features: Aa3M54qVcY5dQI1gK-dAqVDaTOxqC6w3mipipTgLAnAolo8KAI0odqipIE4HlMo
Message-ID: <CAKL4jwVsRsuCM4wQ-wWvAaMu5xzAjmgfitDTaxTQLGNK2=iQFQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] objtool/klp: Fix the offset and length used to read
 SHF_STRINGS data
To: jpoimboe@kernel.org, peterz@infradead.org
Cc: mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org, 
	puranjay@kernel.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, live-patching@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Gentle ping on this series.
