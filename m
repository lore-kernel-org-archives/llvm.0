Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143893;
	b=4eYkoXs5HgjCoL2LWUr18b8QGKvf66AoxJZ//oPH1Bp6i5g00bTAyaD3B2B0qsX1mFqn
	 5kWXQKH8fEJcseCJxbPePi/9u8mEByMwGrudOuN1jDjjv6di0R6T/H+AV4XVp0jQ6PmyZ
	 mPvHDPfaNQ/2Njo2Q6e3iNKv6q1v+HW7PqQZt8xh5M163Ol5s+fW4b1CeMigwxggG8VGW
	 uImWxgt9okKFypQtYP1CcLb6j2FYfTji+l7SKesMvpVkPOPogDh8bJDF+Y8Vp546gK0RR
	 VXgXUvRaThOnw7ghDLzdGAOeOxBTOCas+q/kdPTqo9LwhJ+TQG5joYvaF1c3X0B5jIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143893;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YUGNSpaToxmG7JxneDJqyF+6nSDpUJmVQUgu8KIkLKw=;
	b=QBq/CZ7cGM8pjCQMZhpf6lmORQdk8DV3ChNjDul4Z8sq0IPBEiZSu7SzQAaGTkyo0TYn
	 nr1Ls4gzIy/fSMS35thBHzDGOlXNR1v1GAPP4cvcaIki459n58HyyrcysvPcfrXOdQXlF
	 xiQyJBXf3Jb3crOYG4b6FtXAAixsODlgIYXUNTOURFCN1EvVrq+HcBE6wkddxqlf17SeF
	 xJXvCy+VTQhIRnC654bMM1VELXaRymXkbekavL9ADSAY5LDdYQc9qiUtq1DYplG1kLUUE
	 QBTxmbuG8rH6M9VixlAXpoawKPMCjHQCEWwHnQjFWfpx2kZN3OJnuMZcuDwqM8Oa1kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="b1l/yQyO";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4EF8606A68C
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 16:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4EF8606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=b1l/yQyO
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D26B81575;
	Tue,  1 Dec 2026 08:51:28 -0800 (PST)
Received: from gaia.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D66AB3F86F;
	Tue,  1 Dec 2026 08:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796143891; bh=ikBoQ5Hf9wV9VX1TF4pog+mWUVALgRWs9B2P672hF1Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=b1l/yQyOZ5ZbO3W1mqxz9yFLaVvD0FdVaiGbb/T6vmFa9ymgQuhg6wzweDhb9CYvy
	 j2quqzPRXvBuYRQY7r7qdXZZf08uWoCUDC6JRG9CliGlRjlIqH8fVmg9zLi9mJQwuo
	 TkWjDnpW8wZN3VGyL/GB7mgytbQNseUweqkNh+fk=
From: Catalin Marinas <catalin.marinas@arm.com>
To: linux-arm-kernel@lists.infradead.org,
	Ard Biesheuvel <ardb+git@google.com>
Cc: Will Deacon <will@kernel.org>,
	llvm@lists.linux.dev,
	arnd@arndb.de,
	Ard Biesheuvel <ardb@kernel.org>,
	kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] arm64: Fix transient negative image size observed by the linker
Date: Tue,  1 Dec 2026 16:50:59 +0000
Message-ID: <179614385961.936264.16074101679072687988.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130175121.1358891-2-ardb+git@google.com>
References: <20261130175121.1358891-2-ardb+git@google.com>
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
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 18:51:22 +0100, Ard Biesheuvel wrote:
> LLD occasionally errors out with a mysterious 'assignment to symbol foo
> does not converge', usually with a 16k page size kernel config.
> 
> This turns out to be caused by the evaluation of the SPAN_NR_ENTRIES()
> macro using a preliminary value for _end that is below KIMAGE_VADDR,
> resulting in the difference to become negative. Subsequent passes
> usually recover from this, but not always, hence the config-dependent
> error.
> 
> [...]

Applied to arm64 (for-next/fixes), thanks!

[1/1] arm64: Fix transient negative image size observed by the linker
      https://git.kernel.org/arm64/c/caf9636865a8
