Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424378;
	b=wtqhmAaYDIWlKdnTKLZl+cJbtbwmPbtwrNXPvBIaysv0WVP2rCzEPXIadqQtPVPp1vDj
	 duh6VlPxnTvx/eXmjCZuxNkv6fGq+grLX4DMt9roj9724fzUgj4vo3gFFYyvrd8f3LqWq
	 AAv2OVI8fC16tKWJU2YTlzWe5peMJWBY+2s0FKbvm0QOT6CjI5hBt6wLqEOHOeTmF3UzG
	 j6YsGuQKedcHX+4pIarmhiU65RSM5htaaJnrv7WF85to9vvSVgInTu/mlTfxM4DS8vI5u
	 B2Z/NxL6mDfpzr5gV8ZUy3SbKJR7pOarA5nO+EUBeeuLDUzkYamsz/Ta68HFGd6xkeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424378;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=23AyRhRZ5OFqgUswsM7CZ+1cyqeGYqTvMCDMaRp2gCc=;
	b=2hDk6obBfalTW6Kso+gI+WWEVnlY8f0S/mJz2JXxg4+OZkgkKdIqAMprAtwbgyxKrnbP
	 3oOfXUKSVlX6RrvlUupeLT+qKaQ0ApvRyUFtQ7bH7MCbwF1l1SvgI7bUj3R01UyhqRU9P
	 Wt9huWvfp3pEDQczN0PjhXBSD7UGfRmNhjrcO8Z7TiCnjswur3JBbpDG8CIyJ40JNGCne
	 9TKvdvhlTLSLBBrpgMVyjlD+9Fqn4armocLH/dJ+wyPSFWbZ1hMe73MDEBWQqjEzX12eP
	 amI4FoqmuDfmfa3I1niZ+gcEHatkyKbC+EuVOAY2oK1iuiDuTZ0X9f7K1KGtcVJbOrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=FPVBFedk;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB61C606A31D;
	Wed, 16 Dec 2026 12:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB61C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=FPVBFedk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797424476;
	bh=23AyRhRZ5OFqgUswsM7CZ+1cyqeGYqTvMCDMaRp2gCc=;
	h=From:To:Cc:Subject:Date:From;
	b=FPVBFedkZD7dmKsGTV7e/61rPP54R1WSlAOHhsQpYp4vV4ifzwKe/bfvwW4E8D/IO
	 UdURBK51pCWUAdRV8b2mdDQFWWfZOjXPxAcLNkKoh2DV+CXByT1qWXiqRPyc5+ls/q
	 Y5plclnOuf9Y9GQN+yfzOXc24OGEk+JEjM5Lxn4cA4WgjhuUrSLxZmvnzRK3B7cHlZ
	 80ARfS6zwppf4jbOxjx413bjXnmQyALbZJLbY7OdhU7I6fsd8N2o+rPNLhaj74+Ot3
	 4zJzgP2wnSG4F/v5VsNab5Bv41hrGYKxAE8oT9zSmejzBWdaBZehVhxImTLuH3YpNS
	 BiPsh8Idx1V9Q==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com,
	steven.price@arm.com,
	liviu.dudau@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	gary.yang@cixtech.com,
	fugang.duan@cixtech.com,
	daniel.almeida@collabora.com,
	aliceryhl@google.com,
	p.zabel@pengutronix.de,
	daniel@fooishbar.org
Cc: akash.goel@arm.com,
	karunika.choo@arm.com,
	lukas.zapolskas@arm.com,
	chris.diamand@arm.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com,
	cunyuan.liu@cixtech.com
Subject: [PATCH v5 0/5] Add initial Mali GPU support for CIX Sky1
Date: Wed, 16 Dec 2026 20:32:21 +0800
Message-ID: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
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

This series adds initial support for the Mali GPU on CIX Sky1 and
enables it on the Radxa Orion O6 board.

The series is based on drm-misc-next (commit 215a33db8347).

The GPU requires an external reset before the driver accesses the
hardware. Add optional reset support to Panthor to perform this
reset after enabling clocks in panthor_device_resume().

This initial version keeps the PM firmware default clock settings and
disables devfreq via struct panthor_soc_data. It does not read firmware
OPPs or request a performance level. The clocks remain provided by
SCMI. On the tested board, the core clock is 1000 MHz. No devfreq
governor or GPU cooling device is registered in this configuration.

On Sky1, devices on the MMHUB bus (such as the display controller)
cannot access the system-level cache (SLC). Without special handling,
GPU display output is corrupted. Following Will Deacon's feedback on v4,
drop the io-pgtable-arm PBHA patch and instead disable system-level
cache allocation inside Panthor for Sky1:
  - Add sysc_alloc_disabled to struct panthor_soc_data and enable it
    for cix,sky1-mali.
  - Program all SYSC_ALLOC registers to NEVER_ALLOC before L2 power-on
    in panthor_gpu_l2_power_on(), keeping GPU L2 caching enabled while
    avoiding SLC allocation.

With the arm,sysc-alloc property removed from DT, the Sky1 binding
patch matches v2 again and Conor Dooley's Acked-by is restored.

The series contains five patches:
[1/5] drm/panthor: Add optional external reset support
[2/5] drm/panthor: Support disabling system cache allocation
[3/5] dt-bindings: gpu: Add CIX Sky1 Mali support
[4/5] drm/panthor: Add CIX Sky1 compatible
[5/5] arm64: dts: cix: Add GPU support for Sky1 Orion O6

Tested on Radxa Orion O6:
  - Driver probe and offscreen rendering with pixel readback
  - SYSC_ALLOC register readback (0x22222222 across SYSC_ALLOC0..7)
  - kmscube and glmark2 at 1080p (using local Komeda display support)
  - Runtime suspend and resume (including post-resume SYSC_ALLOC check)

Changes in v5:
  - Drop the io-pgtable-arm PBHA patch and PBHA PTE tagging following
    Will Deacon's feedback on v4.
  - Configure all SYSC_ALLOC registers to NEVER_ALLOC before L2
    power-on when sysc_alloc_disabled is set in struct panthor_soc_data
    (enabled for cix,sky1-mali).
  - Apply the optional external reset on every panthor_device_resume()
    instead of only during initial probe, so the GPU recovers cleanly
    across system suspend/resume.

Changes in v4:
  - Rebase onto drm-misc-next and use devfreq_disabled in
    panthor_soc_data instead of the v3 no-OPP fallback patch.
  - Drop the arm,sysc-alloc DT binding and SYSC_ALLOC policy register
    support.
  - Add PBHA support to io-pgtable-arm and bypass the SLC for imported
    dma-bufs on Sky1 via SYSC_PBHA_OVERRIDE3 and PBHA=15.
  - Restore the v2 Sky1 dt-bindings patch and Conor Dooley's Acked-by.

Changes in v3:
  - Split optional reset, no-OPP operation and system-cache support into
    separate patches, as suggested by Liviu Dudau.
  - Move system-cache policies to DT and use separate read/write values,
    as suggested by Liviu Dudau and Daniel Stone.
  - Drop Conor Dooley's Acked-by because the Sky1 binding added
    arm,sysc-alloc.

Changes in v2:
  - Use devm_reset_control_get_optional_exclusive() unconditionally,
    remove the redundant NULL check before reset_control_reset(), and
    drop needs_external_reset, as suggested by Philipp Zabel.
  - Add Conor Dooley's Acked-by to the then-unchanged binding patch.

Link to v4:
https://lore.kernel.org/all/20261208094420.1363742-1-cunyuan.liu@cixtech.com/
Link to v3:
https://lore.kernel.org/all/20261119123850.2994625-1-cunyuan.liu@cixtech.com/
Link to v2:
https://lore.kernel.org/all/20261109120902.125242-1-cunyuan.liu@cixtech.com/
Link to v1:
https://lore.kernel.org/all/20261106104735.1651267-1-cunyuan.liu@cixtech.com/


Best regards,
Cunyuan

Cunyuan Liu (5):
  drm/panthor: Add optional external reset support
  drm/panthor: Support disabling system cache allocation
  dt-bindings: gpu: Add CIX Sky1 Mali support
  drm/panthor: Add CIX Sky1 compatible
  arm64: dts: cix: Add GPU support for Sky1 Orion O6

 .../bindings/gpu/arm,mali-valhall-csf.yaml    | 51 +++++++++++++++++++
 arch/arm64/boot/dts/cix/sky1-orion-o6.dts     |  4 ++
 arch/arm64/boot/dts/cix/sky1.dtsi             | 16 ++++++
 drivers/gpu/drm/panthor/panthor_device.c      | 11 ++++
 drivers/gpu/drm/panthor/panthor_device.h      | 11 ++++
 drivers/gpu/drm/panthor/panthor_drv.c         |  6 +++
 drivers/gpu/drm/panthor/panthor_gpu.c         | 15 ++++++
 drivers/gpu/drm/panthor/panthor_gpu_regs.h    | 12 +++++
 drivers/gpu/drm/panthor/panthor_hw.h          | 31 +++++++++++
 9 files changed, 157 insertions(+)


base-commit: 215a33db83473a5e9826301b7648084d1568092d
-- 
2.53.0

