Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126776;
	b=t956YeCysvtcZBssADZ76ityUVmAr7gijxp1L8G5abxlnCp4j5oyvqbS4ktf+xB+Pk2D
	 5cicifp9jDNMF4J6rApsoL428thhJ+VyvyX8NZ/uoOzopSZGjRN3JrgHiUCRm8GxHKVxh
	 54xJOz4KdrJPnzPMlP6km0wtRJSFpWDJrt5vS22AM3iXrABDww+JgAfBIcnxQpMChHVER
	 73bLLgpZzynuXcKF/BbY0bODZ5how9e8i1aEj7qdNsBz4bi15McMeJpEDWOB3+Oz8ONpr
	 fSXCbAUrwmccqrLAs+MxhKDSV3GT9oPtsdx5YNPw8pq3e1ybvjzFHKkocxtM0zI2uYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126776;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dgdWWhPXvDSYhaZQn8IrMoa9dA2W/Ju4+tWGcINcbxE=;
	b=HPMDZGpmRgRpldClqPDvCBh0FYfpldSFTpHusSKvvS5nIvOGbmgCk22GAUAsuWxVPY+o
	 fr6m7Uo7e90Kv9+iW9pgoQ4okueLmxhiELu08ywev3gsx0sjhoHb7u1q2XdsmhtQfbypB
	 YA9D4nyMN367uiEbvl6mGJH/mZq0o7hCQEMKt8By/Oa/MfqwtCFiGohXi38Li+GKG3VW3
	 O9A6VXZgGSqZDmpBXUt3yi9qusHRZUmMngIFLfjSBZZNhRuEtYdXQTXl0hJ9Q7Dffynlf
	 orp/63FxiTnqO7qj8ucexyBZGiT0EByXIv/0k+fRDvueYhgo58amHaGRRna9h+hy8Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFhjcwzr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34918606A32F;
	Tue,  1 Dec 2026 12:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFhjcwzr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A020C1F00898;
	Tue,  1 Dec 2026 12:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126775;
	bh=dgdWWhPXvDSYhaZQn8IrMoa9dA2W/Ju4+tWGcINcbxE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WFhjcwzrpt5XIxvOAFGlVrWOqvDH50GNFTQZ05EJEOKSGYqvTH/tmRZh71nJBjTe3
	 hcz0bjB0LAX9FT2TReaKdW0funL6uqz1zugpiRFauNJRszbZ7bSP2VBaGIV5TfQlyX
	 TO2ZsfNKZbcDCnm6hAamcEbbp7ty5aqdjHTVpO2yr7sOz/mCGPvmJAzDvryp1OEK2V
	 JhSXBGIZ3LeE74Jk3zPVE/7qp7nWlqJnEwBYQ6qqKrCT5zSUptAJzUWeyheME0zz5V
	 zIwl0wYlHVmHWb4rb3nd4AAL507ETjebGSq5MAoi3FetZBKinQ/HRfkr0gGKnEUxzf
	 PXIgnYCMQOXzQ==
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Ian Rogers <irogers@google.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
 Elkin Cruz <elkin@google.com>
In-Reply-To: <cover.1795106962.git.irogers@google.com>
References: <cover.1795106962.git.irogers@google.com>
Subject: Re: [PATCH 0/2] ASoC: qcom: Two fixes from Clang warning audit
Message-Id: <179605871116.253439.1450608628382646897.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:11:51 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1640; i=broonie@kernel.org;
 h=from:subject:message-id; bh=YrXRGB9ZJ75Y8/ta1To5TZyo2+4iczh5DQwq/mGmqPc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5dhjrK5+dIvZ7p4BftrUx31OpiWr7TtiJM1tvbpdSV
 Cos5mLoKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwET4JBn+ChaUzJ+/+N3pQCHB
 +jMTk6dEij5pSo7addAlKkXps+Pb6Qz/41fffGAvW6G2/6v1/6JAhozV/Mf9D8lc23XkgIi/2Os
 NTAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 19 Nov 2026 09:07:57 -0800, Ian Rogers wrote:
> ASoC: qcom: Two fixes from Clang warning audit
> 
> Two fixes in Qualcomm ASoC drivers found while auditing Clang
> warnings (-Wconditional-uninitialized and -Wassign-enum) on an
> x86_64 allyesconfig build:
> 
> 1. Return early for non-HPH interpolators in rx_macro_hd2_control().
> 2. Return IRQ_NONE instead of -EINVAL on an invalid DAI ID in
>    lpass_dma_interrupt_handler().
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: codecs: lpass-rx-macro: Return early for non-HPH interpolators in HD2 control
      https://git.kernel.org/broonie/sound/c/b1ff4cf03d7e
[2/2] ASoC: qcom: lpass-platform: Return IRQ_NONE on invalid DAI ID in DMA ISR
      https://git.kernel.org/broonie/sound/c/25ea3210cb65

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

