Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116575;
	b=GTtz2ciATQJOeonLRQGliFRgrVsyBVMECBS/QKgo8Cn7KZ4bkIFePujRZbqnwy/4ZPwo
	 xSgZ85rv7MqjZlZsLy4X00H4U7N8/xibb1Dwmnv74XSNToFN4EvwcPd8IMDfahv0woh3z
	 dAxNu5O8BljtSQl7m3JiCnGOtOWL3CXgUMNAVwasC/z9vn+dSne7Po7K7MkST3yti6Oww
	 +nOjv+xmGOQLIEioHwt/qqICqarsrfw7cZwc7Ym+EJyz1i2X7lsEuc5aLIIEbZksOshJh
	 3sI5bDX7kfbgMpL5tA5roPm2/Fux5RTIc7dxnf2e3nrqaynlsEIWNUdAG6s7TG9OH/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116575;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v2g0olCrijlkTynG8hdmyTFoGOY+Dv/LDpKTc0Matoo=;
	b=r38JOf7Fs7PfbbAR5XPtUXLD5RTkghMlLotE4kNiSTmAUxA0E5Z4Dzml3ce2hpif27Cd
	 jbIhUOqrnkwd5UnOCcY8QdLjNn99WEEfxlM97b+Mkv2U2vbBnHf/k3mLMH+woeGAB33XM
	 ktWk/64U4w0rEgj30WztAZkMEs15Co1ry01aSpwdW0ShYL7eCl+z89ZZWrN3FUoS86LE2
	 WTfF1IT5KjHIiX5b6kRNwOCYUkHY9phUJHVuQgn/gotHhaVnRN/aBzk+UpWXilkhFTXnr
	 uJvpCCi02MuX2qw09Oxjzf7lisoYjq2BITPcKOGY++ILoK8q3pjft+4iAvMhMXb0W8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V38U1DDT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF5E606A333
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 09:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V38U1DDT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D62F1F0089B;
	Tue,  1 Dec 2026 09:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116575;
	bh=v2g0olCrijlkTynG8hdmyTFoGOY+Dv/LDpKTc0Matoo=;
	h=From:To:Cc:Subject:Date;
	b=V38U1DDTg2KirKN033ve8IzuSM9q7w1h3GQaatoDkMBxqLq3tPNNpVIxCVd9rj/Qr
	 eLs72gaUvWTXTSyA5kbWiAPRNybPkydRuUkj57TpWWDTCc5gwFeiCMpsK1ZY7WibPD
	 ejydpoLZlE9QEYJx0WmyiYhXfLbZbfSWvxvDT8oAjJW8DXznjHR1+zS1yE/4wgPzBi
	 FIz15TKPCFt6iFGyC9AJ1DROtIeieTi5yeFIcJC62qTRTayFQ1N/dllsr1ojBcAXr4
	 s2OUdwqpfQ3kG6WZHxpEtT8VEz+kQ2PMErxpCitf0RxMIV7hQkxqYEbRwh1WH+tIcr
	 C8njezEb53BWA==
From: Arnd Bergmann <arnd@kernel.org>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Nathan Chancellor <nathan@kernel.org>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
	Likun Gao <Likun.Gao@amd.com>,
	Frank Min <Frank.Min@amd.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	llvm@lists.linux.dev
Subject: [PATCH] drm/amdgpu: avoid uninitialized pointer use
Date: Tue,  1 Dec 2026 10:15:31 +0100
Message-ID: <20261201091609.898205-1-arnd@kernel.org>
X-Mailer: git-send-email 2.53.0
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

From: Arnd Bergmann <arnd@arndb.de>

clang warns about passing an uninitialized pointer into another
function, even when that function does not access the pointer:

drivers/gpu/drm/amd/amdgpu/imu_v13_0.c:264:30: error: variable 'data' is uninitialized when used here [-Werror,-Wuninitialized]
  264 |                         program_imu_rlc_ram(adev, data, (const u32)size);
      |                                                   ^~~~

Presumably there are plans to add an actual register array later that would
make this similar to other versions of the imu code.  In the meantime,
remove the unused/uninitialized pointer and just pass a hardcoded NULL/0
argument to program_imu_rlc_ram.

Fixes: 9caddf5f7de7 ("drm/amdgpu: Add imu v13 ip block v2")
Signed-off-by: Arnd Bergmann <arnd@arndb.de>
---
 drivers/gpu/drm/amd/amdgpu/imu_v13_0.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c b/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
index aea418be444a..660bd587c7d7 100644
--- a/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/imu_v13_0.c
@@ -252,8 +252,7 @@ static void program_imu_rlc_ram(struct amdgpu_device *adev,
 
 static void imu_v13_0_program_rlc_ram(struct amdgpu_device *adev)
 {
-	u32 reg_data, size = 0;
-	const u32 *data;
+	u32 reg_data;
 	int r = -EINVAL;
 
 	WREG32_SOC15(GC, 0, regGFX_IMU_RLC_RAM_INDEX, 0x2);
@@ -261,7 +260,7 @@ static void imu_v13_0_program_rlc_ram(struct amdgpu_device *adev)
 	switch (amdgpu_ip_version(adev, GC_HWIP, 0)) {
 	case IP_VERSION(13, 0, 1):
 		if (!r)
-			program_imu_rlc_ram(adev, data, (const u32)size);
+			program_imu_rlc_ram(adev, NULL, 0);
 		break;
 	default:
 		BUG();
-- 
2.53.0

