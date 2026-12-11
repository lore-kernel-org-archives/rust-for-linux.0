Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010533;
	b=Quh8kL243g0CE0klko2NBwvPLTZFxsmr6K+blHAPq4Es1tbRrNwghTKwv7sQDBIkj6Nk
	 m5Pm3R5J8X98svlPZOH9yV5B63XQvz6KLjDhihIcgBwQKFkkmWn18gxBmmUBFtswek2K5
	 Ut6Q9jfxfwF/F4PuA7FmQ25ew+nHbigDmCYM3qTJPdyWrgLdrwX8lOliswi0OuhzVk50L
	 3/+vkOGZdqvKaIwuyhB/3Ki/qHVe9VAG3glzytok3KprkMIGRakjmSZV2bedhsvJCVgne
	 3jFnl086NKBs6Pv78xvGu2OL9MG3qW2hxkNIJRGz/yGfNkqOKj3/ppItExDUca3LEMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010533;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=y78++GjeHzRXO9lbk7XdG8M/lyQft9QHWuVTwkHJTLM=;
	b=0OAsz/G0Kc16HJezGxPNZ9Xu/Y1mInf0Ngrts3gKFLxvtzFD62F3Dc2tThGQF3XJEqRn
	 iBk9PfHh7mF1vN+1p2Ib2O5mBJ9HDrGWaw/eXL0aauBxvWoDIuT4VoXSqbtaa/hebKdrz
	 0sOyslRU6v4E1D8WLSoJyzm8Pz341FeOLe69+2iHk9Vy3ThS2Vcf1GgmbkhAMZnu8xHKp
	 GBKkFkn+7nQgZ4W6iCLM73XIEx85owR5XPQ3a2quMkHgG7RivpLndKy4unVJBkL/ByUcE
	 85gy85JQvhzdUsWzIlhmM2SmZlYFAIK9DZdJsh+ozk36TlI5aLyr1hqi6+3fiWTl1yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vEXxCY1k;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F999606A31A;
	Fri, 11 Dec 2026 17:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F999606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vEXxCY1k
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B972C1476;
	Fri, 11 Dec 2026 09:35:28 -0800 (PST)
Received: from e142607 (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id A50883F7B4;
	Fri, 11 Dec 2026 09:35:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797010531; bh=FenOvujx6K5DViq+BWSOqlU0DsDvXjb68Qk0Lww/gnw=;
	h=From:To:Cc:Subject:Date:From;
	b=vEXxCY1khVOxCjIa95Er/MZLnZlCfw9MUW+kMb7bUVji+t2qHvOWD3CTSAGr3zunM
	 xx871LHoGCHzBWfbeEj64zTFu+MXIHCP4fFs54ihW4ULJT08or8HbeMCwalPipWBkj
	 qiZooJIJPXh/T4FLjxZeRCUND0tg5EQ7KhdR5TOs=
From: Liviu Dudau <liviu.dudau@arm.com>
To: Boris Brezillon <boris.brezillon@collabora.com>
Cc: Steven Price <steven.price@arm.com>,
	Akash Goel <akash.goel@arm.com>,
	Karunika Choo <karunika.choo@arm.com>,
	Lukas Zapolskas <lukas.zapolskas@arm.com>,
	Chris Diamand <chris.diamand@arm.com>,
	Florent Tomasin <florent.tomasin@arm.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Laura Nao <laura.nao@collabora.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/5] drm/panthor: Add support for FW2.0
Date: Fri, 11 Dec 2026 17:35:03 +0000
Message-ID: <20261211173508.259296-1-liviu.dudau@arm.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is a patch series adding support for FW2.0 that will be available
with Mali GPUs from Arch15 onwards.

The series is based on Karunika Choo's v2 virtualization series[1]
and passes igt panthor/panthor_group test on Zena CSS FVPs. As the
changes are quite intrusive, I'm sending this first as an RFC.

[1] https://lore.kernel.org/all/20261110153907.3241978-1-karunika.choo@arm.com/

Best regards,
Liviu


Liviu Dudau (5):
  drm/panthor: Move to a dynamic allocation for groups and streams
  drm/panthor: Allow overwriting of the VM's AS ID
  drm/panthor: Allow internal BOs to skip VA registration
  drm/panthor: Add support for dynamic firmware sections.
  drm/panthor: Add support for FW2.0

 drivers/gpu/drm/panthor/panthor_drv.c      |    8 +-
 drivers/gpu/drm/panthor/panthor_fw.c       | 1538 +++++++++++++++++---
 drivers/gpu/drm/panthor/panthor_fw.h       |  299 +++-
 drivers/gpu/drm/panthor/panthor_gem.c      |   17 +-
 drivers/gpu/drm/panthor/panthor_gem.h      |    6 +-
 drivers/gpu/drm/panthor/panthor_heap.c     |    4 +-
 drivers/gpu/drm/panthor/panthor_mmu.c      |   67 +-
 drivers/gpu/drm/panthor/panthor_mmu.h      |    3 +-
 drivers/gpu/drm/panthor/panthor_mmu_regs.h |    1 +
 drivers/gpu/drm/panthor/panthor_sched.c    |  733 +++++++---
 include/uapi/drm/panthor_drm.h             |   16 +
 11 files changed, 2258 insertions(+), 434 deletions(-)

-- 
2.56.1

