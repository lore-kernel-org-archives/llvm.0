Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797363656;
	b=GRzelLq3PpVl0UjgFdIVEtYpKmK8ubCpQPC++65Po4U4Xpmha45YeHNtxQukT+uq99oA
	 JStz/MkNkpolII1PE2guJe87whKPsS85SoBawb29cDDKW2TzfHeHwnrnGFXB2VD2bth5w
	 hU0/BCz+aR7HEYBhkPWYPyPkAF5rnuBMEI1WY5sOJENw1hCeWKjqbZT0ogbVXhbS3zIJm
	 b6Zd+8keovpGrtp8thYzXliKwfXF/5TMC0nUOu0141/HZE/Prkr6fHhE+GfG6CGaM5QeX
	 0XyDYfnAiOxZC2UhOOC9PXcH0PPCTlkBrVcUGUF84nwxeMtWrUIc35qyGeucezojljg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pGFWontiWWW5unmHMj3r5/89SIiS3bEZJNnn8QvcjKk=;
	b=KcX7m93HkULmQTQrDp0q4kW7RLaliqDGKex7EW47+8TX+4muyRcFqVHEx1blqx+dEq2b
	 As4RoowcBLbauwYnxqQDbwM6HxqClfT8i/AwHwQ9ylWM65USMRPU8U6IxWVZzuZkoONHp
	 eiMfgf2vPK66walEudg4A+WAP9b1sHr/t4DcxWq6B2Q2nXBZiDCZyMwtc5I82wLPviDfW
	 HMxntyrzetKErvOiUtvaAQ1jy7ntbRxezKmb0dnlzGoY5IDZGRQGp6qX9p9cL7z0bNiWA
	 TkxK1F3SW7jPoeb5yvwqD8clxhIw75N+Z34wkw7e2ZdCCFBgq9GhZsePakqu1fj7z5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZASZv9D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F80606A32F
	for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 19:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F80606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZASZv9D
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c1ad0d0b72so93053e87.0
        for <llvm@lists.linux.dev>; Tue, 15 Dec 2026 11:40:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797363654; cv=none;
        d=google.com; s=arc-20260327;
        b=aHWctrNzKyvRegbj2yWLLbDbHjA9+ayRJFtshLDbmC1lo04x9P2XKYsiboK8z0LBqJ
         XiaWhP3Sth71houSyttDFlI4SFVcndPbYlu4swWrmKDV/E60mdBik7OFA11pt8g1LpeQ
         Nouu2PELb1n8l1wuS6rzhtp7pljAVF26fcTJYnjijgqbGbfqzEUPx/c7PQYWhSdMvJMH
         nArqqgaxQucj40SB+pwo34weHo0U2MpmO/JG9Cm9cYUo9eWbfqpchxuZOXFnVtRovRtS
         0BiULN/H2YLv0HhBpWaq7vwwzLcJX41b5FQhKRM2W8mv5gDEH1dLm9E1Gghxk1tTFRuo
         3oqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pGFWontiWWW5unmHMj3r5/89SIiS3bEZJNnn8QvcjKk=;
        fh=+osfa/ezuuSfuuZMXmgz8ac8SZN09C5wygH0v9KJtT4=;
        b=RUFhVrGRQ5QjY0WWxrJ4ywINxkvJeWcqY7j+VLqCO0gEYOV60w/SRHMnIQ4VbOZijS
         f7T5KOoP+/CD5z42goaP6yDCpQot2sV87CZITQATr7G1n5PJTCxGKwyi7/laPggpAOh3
         /78og/rfBR+4lq9YpwIJ1rSW+dLm2fvwNfm9UU1I9p1BwND3H+0H7wjZ7XqG+TzUHjrK
         dX0sD24VOffMlUQYu57FN97Ox/TG1O961gBhc3Q388EtK4ChOq68WMDf2I197Syla+qc
         e7iku+6OVp6WwQuvKO211b/VJrQPifxbSu+MW2/fsashDLUUYQ6pTjIk9iHWHt8urnGE
         WssA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363654; x=1797968454; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pGFWontiWWW5unmHMj3r5/89SIiS3bEZJNnn8QvcjKk=;
        b=yZASZv9DyPkWRpEf6ICgDcxZZlW9HTxxTA0u/J06M1QrfCJ2QpJHsBCR5oLqS7ImFU
         iS1IrEGMGbQ7em/9RqSYVqqJc2Xfnnf+IpFjPJQoMWuieidWV7D4QKG06TODkyYqagOa
         O9J7XDjzmduEu5nVsiB16bcUAjjvBr6WKWKUwbEPt+RpZw1Hvqbk0Q6aKwfWGCZlbX4r
         n6/J+nxtR7mtfXEBbmgBIM0KAycrtScgDVXtD9mNBW3l8oKKQkFroirK5eSQTrk6d+ii
         QPWqKe69t5onjka3EWQwRO9EaS9iaU1FW+Ub455N4Ih2azOvw1eHHCE1gutggAMH6iI2
         GeJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363654; x=1797968454;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGFWontiWWW5unmHMj3r5/89SIiS3bEZJNnn8QvcjKk=;
        b=hSjj+QV4h9BUeCzjMlZtyBqqikg4rO5I4CwyFmRsa/d39WgZasYZAANDygmT8rrdy0
         KgL6jGTWGR9+fcwPZ3OHWSHWfMTVm58K9sbW2b2ltKcUNp8el8vt3LPCnOrEeT+qubrk
         uzc2J3bNV7kDTPJvPqPQj4c6qhaqqEttY0CSLxk2mPtvfYROXPRQK7lebhc1qUXz6W6v
         6tAZJqEe6OhSSFm4o8+91EyFkazHMy8fJ2yJwpom56+AllZ/DgotUHOa7DNdPIztY2+U
         Akw9dunSLxAlQj4V7wnpm3bMAIyW900N9XXoM7uIGtrDUZp2xyBR/PAa86bceu0oq8MS
         +/YA==
X-Gm-Message-State: AB4q+uE6pkYNepMuhTFR1lWHZUAvQSCKcIaQQ7y9KRYCceHVsY1RJnI7
	BEzXy4XnEwYiQcQ9/lS6EJ0myP1zf9XDHd7fzYKDEAnxdd+efFNFn83LIteaJH7iY2nr2DDX9qi
	1VtbkqSebaSQYQcw/bVy+PNcnPMNQV04=
X-Gm-Gg: AZFdTZdxlN90cOO4Y9es19kRABHxkqlQMu/8PH87ugOqeaic3/yxndTpPNlxo/ecoSa
	9MH5fzhZteRLFwr6Tne+H4UkM1CAZCrf+vxaK4qUsWkuyoR4SIXVSZ6YJmklcT9HMS0vNwYBqan
	Wa9HA6JiawVOwaRq3sKzXe+Mwa5Fzj4V8kXnmCqSgzQCdfdCbeRU/muKcg/VNAAo65eApcfm7EE
	6qxAY5wh6B81lmJPixxP8tjiObKgRmD7mPao93OLhwNYe178WRuTnr1rhIA3ABIhfERe7nvBzIN
	uagtJrK9LXhO1RpE6FCG/ldR19KKv5pfEKPyUN6hqFIk4AFeP413NXg6Bs1DIMsKnTmXWKJ0r69
	pasmy6nVVKihASnLvY3cLELoT9JiyEje/4QiPXagpxntw/AjM46UzCGkTkMsDQJGm0HpB+13L6F
	JHFun+fEyEqI76bugizroI/sKnK7TThsf15ikUvr8jZ7Iw55RAWCGQrOnna4oXdFhtJp5yWopwP
	jKrcOejEpAFeM6Wmm/MSrgohe1dnh+7o54pNO5KNx2Ox6D+TfXtBORw0sT6TackFVQX1eKU
X-Received: by 2002:a05:6512:159d:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c54bfe37ecmr68730e87.4.1797363653938; Tue, 15 Dec 2026
 11:40:53 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201224526.GA2131629@ax162>
In-Reply-To: <20261201224526.GA2131629@ax162>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 20:40:42 +0100
X-Gm-Features: Aa3M54o2g8X_OllAE2vYcL5KNCjM66an-0IWcXD12j0KCP-BpR9_AurpOdDODIw
Message-ID: <CANiq72ktdcWVO52_rUpgiLC+P28hQ0ZRrx5tFSJ3yLJtJpzemw@mail.gmail.com>
Subject: Re: Prebuilt LLVM 23.1.7 uploaded
To: Nathan Chancellor <nathan@kernel.org>
Cc: llvm@lists.linux.dev, linux-kernel@vger.kernel.org, ojeda@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:45=E2=80=AFPM Nathan Chancellor <nathan@kernel.or=
g> wrote:
>
> I have built and uploaded LLVM 23.1.7 to
> https://mirrors.edge.kernel.org/pub/tools/llvm/.
>
> If there are any issues found, please let us know via email or
> https://github.com/ClangBuiltLinux/linux/issues/new, so that we have an
> opportunity to get them fixed in main and backported before the 23.x
> series is no longer supported.

I noticed the .8 release announcement and recalled I didn't send this
.7 one, but I have been testing it since then -- it has been working
well, as usual! :)

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel
