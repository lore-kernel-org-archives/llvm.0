Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307167;
	b=3pDbQeCPd7OhtPR11p8Rl5FqOsSba4siCTWAULTPo7JwHonRr9/7vv6zwXY0U58KnSkK
	 xS6vhiTm2/3o0JLX9AEXuB1BXC8YCtIKLWrlBcK3Kx5v9y1GmtNwjUPVh7qQ2RNhCyIWa
	 Egc/LIN9oeE+aEq+Mi6rZl2Djlm2fHNkX2MwmYwlm086JkCBCVcwCLLkVnb+132GIIM3N
	 4zjJ666ZVKZ82Q/+xhEBBtIxVPHutL+qTbVBcwKqgemXxI3HtkPlTn9aKIkbGLgxoud2d
	 xmzT7G7aoN1FFSbEKKXAvc90DFQ3wKsuqZxsOcwsQfe+UEMmc73yguICOk8jmHCvnvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307167;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eTOpInW90+6Mmcq7h7+rOHWziHg0EfxeIGky84iL0pk=;
	b=3HzFlCu0WaXOpiAOySDnMho1yUebRLIIXnY0X9i4baUYu/dCoq2YhqOBdjT5HSU7Mno4
	 7pfv6NpJalvpsd9qtDo2vdM2309Gr1FMCzRv/WRdHw7m0OpBzkvmB8nWFTK2sxzp3fzFd
	 766heina8JzDIXwZIZzL51hziyRBIu+ZNLOEolaYJMWmLPAWwXiSE57k6mbzL4TtgISwd
	 IvhCb0hqLB72kRqyhr3aebwP7qStrTQ9n9A5jGYd+VbXyyR2rQHp2NUCsf7s41HoU824s
	 fgsgdcnf8OzWvLdu/IuW0opH9EdT191EoBYR0UEzX+Kkyds1rZbZ9gP6br9Q0PzKWtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UhDg+jZ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66CA606A335
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 14:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhDg+jZ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEB3A1F00893
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 14:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307166;
	bh=eTOpInW90+6Mmcq7h7+rOHWziHg0EfxeIGky84iL0pk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UhDg+jZ/lEuXZIYmmJbqTbfGxy/6k2b4C4NKLccQ/HSlpmE37gvv3+hSIbAMxDlvb
	 sUrx41fxnGZNHnnyw2T1mFhWUGoaMaR4osctT/tVqHrEYZtl+1qKbtUA8ALgoYiA9t
	 e1XFP9RRihzOP5s9OVDG9bZmDbWw4uoTblHyavA7ScHE9n1Q7e038eyNxmtLj1W7Xy
	 hN2tdwI95mm4OD+QFRztlhtT8muHSvR6dQTXjR+Qr1bHGRqBxRTVXjiPoG7Gsb8X8r
	 T5Cl+d6FIOuZbOQe3h4DHmlGqru8kbY0trSBqBzwHpaxOaNg/YpK6sp3eJ7EBxyDLN
	 LqVrnw4ZDpvgQ==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso9690276e87.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 06:12:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH5WDSBGVYiouJdjjYirzvKxPswDct4HZwOAthevqvqUYChVqmDpikEYB7ScJWN8YGXQ6Gw@lists.linux.dev
X-Gm-Message-State: APuU4Z+xAgsCaY5B6zS2DXxsXjJTE1NGmo2ZG9bpZ7egL7WT6vfRttcG
	CtzZTUZBuiOfSLlG9OFTEJO20nJdUhIRJd4q5UFh/gq1/1mcuFe2vuc4bFHe+IsPzVTWRC0TjcV
	xTUJ/C0HYm5UR+guDjJv+OjF/aYKPLv4=
X-Received: by 2002:a05:6512:4006:b0:5c3:24fb:4fa9 with SMTP id
 2adb3069b0e04-5c324fb5137mr8472890e87.29.1796307165722; Thu, 03 Dec 2026
 06:12:45 -0800 (PST)
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125222606.1448637-1-elkin@google.com>
In-Reply-To: <20261125222606.1448637-1-elkin@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:12:32 +0100
X-Gmail-Original-Message-ID: <CAD++jLnjoYVRQdiBeV5QF7yvdqiivODMcp+QCVCsBE0sAVNihQ@mail.gmail.com>
X-Gm-Features: Aa3M54rEYhQ6WGWhQNJQv43XiSKm_spvuRL8jedn2VEfmmwyk1MKLLqs_RFPTyU
Message-ID: <CAD++jLnjoYVRQdiBeV5QF7yvdqiivODMcp+QCVCsBE0sAVNihQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: nomadik: validate DT pin config property read
 and range
To: Elkin Cruz <elkin@google.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Elkin,

On Wed, Nov 25, 2026 at 11:27=E2=80=AFPM Elkin Cruz <elkin@google.com> wrot=
e:

> In nmk_pinctrl_dt_get_config(), of_property_read_u32() is only checked
> for (ret !=3D -EINVAL), passing an uninitialized val to
> nmk_dt_pin_config() on other error returns. In addition, val is signed
> and nmk_dt_pin_config() returns 0 even when val is out of bounds for
> nmk_cfg_params[index].choice.
>
> Check (!ret) after of_property_read_u32(), make val unsigned (u32), and
> return -EINVAL when val >=3D nmk_cfg_params[index].size.
>
> Fixes: e32af8894588 ("pinctrl/nomadik: add device tree support")
> Cc: stable@vger.kernel.org

Nah it's not that urgent.

> Signed-off-by: Elkin Cruz <elkin@google.com>

Patch applied as nonurgent fix.

Yours,
Linus Walleij
