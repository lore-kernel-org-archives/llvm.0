Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491381;
	b=smMJLfb7xWtr6mW8Ywdo8619UBrh2j1sns/pjszPbATamBXCVHGXUORPrtUuPKCWHtWP
	 sh48ZOy29tnH31mBMZguJflL5RDzx1wiUfuSTBL+2rdqQMoZpfGAlUhUSwovH3IJxGrPr
	 oYNvUM3dYgtUWgrCkXT6l2uFbDxeP6lb5ACQI7su0oEQ+p4QpdxYSwj7/r6XW9pgloQ9M
	 0wthECVFgn7XxumJMpvDoBNiAHCL4DqH/gXOs9yC+28oP/mSqsHVVmPcYtz0wm0GJ2wvE
	 ea0ql8vmFgc9+0p6x/fEaBtO4O3M6aEHHTcSoSDM/paFBAdwVGGS0XExALkZRX8PzxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491381;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=q9qyEH6xtmyAfRC8u8tqpSC18ERH6yJy9r86OtaAipc=;
	b=l7aKZVza0SpMRBuaD9b+SIHyJsuKXZSdFNh7tSk5xf+x3eqJav3YYQw+2sN7clM2VFgY
	 rH3lz/hSlyFjx3b82WMAm9vozO1irS3xiGwy9Z5RKY1DGn4lcBR+RauTaZsNvpC24nKjQ
	 P5iBxXv3WdLQzWYSIobBYBV0qlNgy+Z3v2ZH7NmoXoBNWzgTwwItzccR0Q1lonBE4H+O+
	 800hDGeyZg5vBT0jOOLAoUsFI2ndFq+DF/Q5XKllL+wi1XPe9i3c2KezD5C+wpuxjRKqS
	 AtgOE45qMaolGz5+T7ngbjjPiztrzTMuGRWWYWFaE7IgO487ro+6ylJ6ywQrGqqa08g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=YpWqy66+;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF43606A31F
	for <llvm@lists.linux.dev>; Mon, 28 Dec 2026 20:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=YpWqy66+
Received: from abreu (ip-095-090-242-213.vkd79.pools.vodafone-ip.de [95.90.242.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 1F8F24C2C90B5E;
	Mon, 28 Dec 2026 21:55:59 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH 1/2] media: mediatek: vcodec: Use separate debugfs directory for VP8 encoder
Date: Mon, 28 Dec 2026 21:55:26 +0100
Message-ID: <20261228205527.445612-2-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798491360; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=q9qyEH6xtmyAfRC8u8tqpSC18ERH6yJy9r86OtaAipc=; 
	b=YpWqy66+hxCVgrku/8pvwQhDUQnC/fIlUYKGV4j1bSsTUCzvrW4hUOxgMmteymIrCNBaV97PDCgP
	KTMOuIlBmriIc0IZ5l383TmpfgKDn1gjO0M0VvfGm9Uipy+h/m/4Zcm+PQ7PiiiMKIOQMnwNmjZM2I
	3bqeRJRVp2Mn+NvU5bhzqhFaSrdaRUv7saxNcD251ZJQSJh0kE1HptaXf+KkSUX1qRKOZDvNZsvhDc
	ymIoThANZRSTnw1/vqF7JAQVlb9I8fOCuqjWbwwUZVCwC6QzamAsqSygNUYSWHMW6vuDZcQOb3jWQh
	MsgyzypXHQlMsxRiNlZCq6BQYSbz/e0Q==

MT8173 has two encoder devices, one for H.264 and one for VP8. Both
create the debugfs directory `vcodec-enc`, so the second one fails. On
the Acer Chromebook R13 (elm) Linux logs:

    debugfs: Directory 'vcodec-enc' with parent '/' already present!
    mtk-vcodec-enc 19002000.vcodec: create venc dir err:1

The encoder itself is not affected, and the two files in the directory
control module-wide variables.

Name the directory of the VP8 encoder `vcodec-enc-vp8`, like in its
compatible string. The path for all other encoders stays the same.

Boot-tested on the Acer Chromebook R13 (elm) as backport on Linux
6.12.123: the messages are gone, and both encoders are registered.

Fixes: 5910584b560b ("media: mediatek: vcodec: Change dbgfs interface to support encode")
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Written with Claude Code, claude-opus-5-6.
    
    Encoding was not tested, and the error path of patch 2/2 was not
    triggered. On this base only compile-tested (arm64 defconfig, clang,
    W=1).
    
 .../platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c     | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
index 8528534e41ef4..8afefe87a06cc 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
@@ -202,8 +202,13 @@ static void mtk_vcodec_dbgfs_vdec_init(struct mtk_vcodec_dec_dev *vcodec_dev)
 static void mtk_vcodec_dbgfs_venc_init(struct mtk_vcodec_enc_dev *vcodec_dev)
 {
 	struct dentry *vcodec_root;
+	const char *name = "vcodec-enc";
 
-	vcodec_dev->dbgfs.vcodec_root = debugfs_create_dir("vcodec-enc", NULL);
+	/* MT8173 has a second encoder device, which only supports VP8 */
+	if (vcodec_dev->venc_pdata->core_id == VENC_LT_SYS)
+		name = "vcodec-enc-vp8";
+
+	vcodec_dev->dbgfs.vcodec_root = debugfs_create_dir(name, NULL);
 	if (IS_ERR(vcodec_dev->dbgfs.vcodec_root))
 		dev_err(&vcodec_dev->plat_dev->dev, "create venc dir err:%d\n",
 			IS_ERR(vcodec_dev->dbgfs.vcodec_root));
-- 
2.56.1

