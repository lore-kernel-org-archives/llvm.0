Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933115;
	b=kRxzIUTHwy4JHhBMsrNdx6n8hO81ub7Y31SZe35AC46CJ8ihJB5bTVqwRZzYiaPiIVID
	 3xfk04sIHNKafAU2rg1zNAyUOxJ4/xvh81OD6sHfwulBOPMI9QZX4MJS6ysF6CQ9zAyhu
	 HvF7xKSaWnkcM2KD8SFUAOO2auRPU1fu6+KdV28GkBIF1q34xU69NX5F0LyJO7gjeVwS3
	 x8I+nORpQfGgJYJmPqDUl9yD3mj4BNgb1ylXboUizQvnyUYweQ/9MOdVOZB9HboAK2s2n
	 eyYkmguAZPBYIRjEQtulaGGataeT/kAeOfzE/vOVV7nEACP1wzoy4OiscjZkYBq2LnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=VuVlLIWJd0BJeMdoWSvQ6NftkBn+M/qCPPWF0jQO3pU=;
	b=1RdDyZoXDL9faJRoOnI2bszu7LxBLvZUgO0qTD6uCbh2zoooBYFv8yYG39Dkr5YRpDfo
	 eZJLzuRX5sato5Sa28pWRZJ8Ml1CsdcbLnSnDCDL5eSZ7EBk2xI/jUyujrezsK4YACMyw
	 nHUtbvv5jhBwceP3OhlFCRgBhjZMZhCmt1KkxrzZ/N2M03sZDG0XvosuFVPm/oc3vfbhO
	 WiTX/7xWA/G2qvttmmCvJqR18zGr8GMwh/FfwqrvKKLWNimKS5y4OEklGqKwaVrG+BVDZ
	 DIC2Lj4TTEMmN/Fc3c1vy33HmWk9ombLS+Wu76aC6aZKDLOy+vP0F/XqNGq/LKqb8Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T8WgOveA;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963A2606A33C
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 20:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 963A2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=T8WgOveA
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ccca948203aso126971a12.3
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 12:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796933114; x=1797537914; darn=lists.linux.dev;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VuVlLIWJd0BJeMdoWSvQ6NftkBn+M/qCPPWF0jQO3pU=;
        b=T8WgOveAgCxHk1LDd/k/jVwXqIe2C6mlWQGKNxbm3UAr3wPVy0CHNqszNgO72PJbBn
         iQDDRG2izN9DxUqobd+cEmpTENlVaREwGRfnr4XjcqBJEZd80f9pNX/g6LSpXyHJK1zc
         +rl/8EbGPhTnJSHsOPFZ8aj0Gxt7f6dHyFALI7HcnBQd4Vv5cbSsGSW7aK8bajYDxyPF
         9hwDg/b6LNspS61nrxKc+mPLAJBtVrGGItrVET7b+fBqZDzHGKWb6Go58bz/gAxL9YjH
         bMx51Ury/Jt4bYE9FZODaeflT8wrqhy1R19LVPKOZw7Xu0eci0Litd5jKQxWLZtBzyMD
         LmgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933114; x=1797537914;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VuVlLIWJd0BJeMdoWSvQ6NftkBn+M/qCPPWF0jQO3pU=;
        b=JQYvtw5iECrs17hMzZ7gnI5o5LTfyBhOhopIBtxwh1ULqpPwgrHw9KEXhZESKUKHTp
         oEWoEy7A1UENLMB0owRPaKz5Mx8EUH3IjzndtFj0kb0Sdmax5Ro0GocnL6ppn8oGkmQj
         Lpq0qbE7ercbsfk5pzxvKMZ2BdMAbMtKRosQxEtz6FYNF/X2sw5GQtQPCfgGKx58Zq0N
         08x5m037hIbDBOKK4g4VsducLue2SW7ZHNXlnENyqt/1c/ipV8rH6w35o3HZQk1zD6hK
         ykSrKtGP7LYUyol5ID1Ip+19YfPtHLpm2/gvAbOdJ87Z6oy8J8yl3lheNtFu1Pkok5gc
         tVbA==
X-Forwarded-Encrypted: i=1; AL+hErHTqj4Lkrr7M+wtV45M6Nq3Dl9eZKkaYFr8IRouAGRTdnVkCLG1H+WoqwyTV2Xx4c4cro9o@lists.linux.dev
X-Gm-Message-State: AB4q+uH29KfP7Xg/DPyRWJFd9UUr3Glsm+BLizV++Ggh+J5D7r9yScmM
	+l/ZPq82AfWBQi2295QyBk8z26PZ4X4huzb/hN2I2ao9Af0uaeTu4hwhVsYGpRJ0NJs=
X-Gm-Gg: AZFdTZe+7oJzw777Jey4YS3M/z8V1Qxzg02YDIYHOLF07DuT6yF5NsRRLEO8OW1edca
	pa7qWd3NqXfWTIKjNswr8Oo8F6yQEJoJQAiwLwZbdMPb3lEN3SgJunvhmKroW6gqIzITbjHliyA
	G7r+WpjMjKDbpgLiCOyZ8AUK+ybGc56FSkcAOWsgRlohvLwc5CrvOyjGpDiGroN7QpKaHhGvaf1
	m4yJnKiIgOYKxqj6EHgsKmgtWN+eKt6wIzXHNV+CI1xpNicAb9Hzhzji0ryAHkFBuTWdo3hH5ae
	wq7zxZejALmjEWUFFn+bmyOr6OWfi25gGpfou9NQVYzazCS6pSOJ4MqHxxwdGFOZ9SCCoOwoxAG
	Pz3IoAz07WcPpQH2hx1UXH7Jxy8sGYkqw13xFH+xXSUMe/z1bx1XqyHLGIF2GXYZ320/Yv5PDAH
	PdQVREc/qcqOI5TGduglSs/XC7D4f616sjHwKYMxAMVjXds1bYclxZXbeWLSfdVcsziR3KMfSwg
	wpWx5a7GMchRXZ3iIh7ORcsWUbuhNSYIj5P20DOgO6icXOU/A5YdPJ7pbynsyf8DmQpkZnIxFQm
	VhnnGezCWdhEtE+YILxFRHwb8A==
X-Received: by 2002:a17:90b:3147:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b8ba855b90mr118640a91.47.1796933113869;
        Thu, 10 Dec 2026 12:05:13 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b8bc41bbcbsm45245a91.4.2026.12.10.12.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:05:13 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Yao Zi <me@ziyao.cc>
Cc: Han Gao <rabenda.cn@gmail.com>,
	Han Gao <gaohan@iscas.ac.cn>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	kexec@lists.infradead.org
Subject: Re: [PATCH 0/5] riscv: kexec: fix kexec_file with CMA-backed segments
In-Reply-To: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
Date: Thu, 10 Dec 2026 12:05:12 -0800
Message-ID: <7ho6asnbpj.fsf@baylibre.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, 23 Oct 2026 15:33:13 +0800, Han Gao <gaohan@iscas.ac.cn> wrote:
> I ran into these while doing kexec_file reboots in a loop on a Zhihe
> A210 board. Things mostly worked, but every few rounds the next kernel
> would hang or purgatory would spin, depending on where the segments and
> the DTB happened to land. Most of it goes back to segments now being
> allocated from CMA, which exposed a few assumptions that no longer hold.

FWIW, on my boards (no CMA reserved at all) it's not intermittent: with
riscv for-next (v7.4-rc4-15-gb06114f8e746) built with LLVM 22, every
kexec_file reboot hangs right after "Bye...", with nothing from the
second kernel even with earlycon, while 'kexec -c' (kexec_load) works.

> Patch 1 lets the RISC-V relocation code turn the MMU off even when the
> entry list has no indirection page, which is the normal case with CMA.
> Patch 2 fixes the purgatory relocations, which assumed a PC-relative low
> part always sits right after its high part.

Patch 2 is the one that fixes it here: on the K3, patch 2 alone is
enough (patch 1 alone is not).  It's clang-specific: the same for-next
built with GCC 14 kexecs fine without the series.  Since kexec_file is
completely broken with clang without it, maybe patch 2 deserves a
Fixes: tag and Cc: stable?

> With all five applied, the board survives repeated kexec_file reboots,
> including the layouts where every segment comes from CMA.

With patches 1-4 on top of for-next (patch 5 is already in next), built
with LLVM 22 (defconfig + CONFIG_KEXEC_FILE=y + CONFIG_KEXEC=y), 'kexec
-s -l' + 'kexec -e' from a buildroot initramfs into the same kernel
works on:

  - SpacemiT K3 Pico-ITX
  - SpacemiT MusePi Pro
  - StarFive VisionFive 2 v1.2A

A SiFive HiFive Unleashed A00 still hangs the same way with the series
when built with clang, but works with GCC, and also works with the
clang-built kernel when its purgatory.ro is swapped for the GCC-built
one.  So there's something else in the clang-built purgatory that the
FU540 doesn't like; still looking into that one.

For patches 1-4:

Tested-by: Kevin Hilman <khilman@baylibre.com>
