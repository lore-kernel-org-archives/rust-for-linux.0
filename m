Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723090;
	b=c/zlmZdlBxOlNSCz6XsgrfxpNEpwDBIzmzH+lutiXuAcPX26sQM5udJ6JTEA/4jbY2WV
	 8GYGispy2WuJIT+O2MjxfJKhilLF/MYWb5d/6liOBwpzXinHZMsK/zq1PE2m5xGisUCGY
	 lEmmORxouOHuugzbzWfFnHFaouqFu6x3JuvTTdsG85SoVMrMcbS8pU6ivNz0G3DiNO3Au
	 zhhjdP91Rf1Zc9cUC6/3TQ/tHu8Hw08oYNeUfGgv+bg5ShX5y2gYqLJkhyxot/+e90GME
	 m268wcGsKarJinSPS/DYhb1UPRiJrcD7B17RtDm6X2P+cO5i9UruQcub6mOrdFZ5zAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723090;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=c361/oLMwHOwpanxvd5n/2YdXMM1RwzY+dEs/dExQ6w=;
	b=FH/fd+7lIA83yu2x8oIWF4cdwl+tlUA5puBtfSWYWbrfoPrAS+6pKpMD+2FAIGZQqRUy
	 7mlth02f6sdB5Ior/1uVq/XZELR8le2iwJMrJBS9652xal+bJ5PHZ/nNCrtCj03itRt8U
	 jLPV1/uMc8AxztNw2RCpYAKij2meSM9jzyw8rWWHnVdNzloGpx3RqF6S8tYKtOeylfyZm
	 qcsjOPBovEX81sj+Sooz7bY0arBcPJULLM43sQ1CCcLKBg8sMW420rrdfj/JoHAvFGFJC
	 4ELghNwdSDWecggsSAQ9XsoxtCYl3n3SNdmHC7Jzo+NBa7Ujuza9BgkhqKJ0AZ+YvhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=iBUjs4g+;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10201606A32D;
	Tue,  8 Dec 2026 09:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10201606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=iBUjs4g+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796723181;
	bh=c361/oLMwHOwpanxvd5n/2YdXMM1RwzY+dEs/dExQ6w=;
	h=From:To:Cc:Subject:Date:From;
	b=iBUjs4g+uRoAnmNqC5znAUDhm9xkVzMbNbxpe1EiRSKHidWaIzdOaOgZyBvaano2+
	 8tlWrJ9lXkKsA4lH9ZEImaE85ymXTRU5triJCVtJxlvrGOMHdMWWr6CYnpuBSdF8+P
	 0UoCWBfY8zFwJcdAzmstbCRX9ezsiLIDo15Edv/9mQvDyb8vVpk45IQvMqWxEwEnYm
	 rBQOirnKLZEuEsuN+ALREvalTxVkPoHaFIbIU5tw7wMMQy2Vy3/xdoovmztavw1cVQ
	 KrAjNOOUIbRP2bOkhHhSCEZUmzEJz5Hnrpisf2fUevEDWDmcYjdtQmRXXrCqA1fMoF
	 OXWoZ1Ri7JL5w==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com,
	steven.price@arm.com,
	liviu.dudau@arm.com,
	will@kernel.org,
	robin.murphy@arm.com,
	joro@8bytes.org,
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
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com,
	cunyuan.liu@cixtech.com
Subject: [PATCH v4 0/6] Add initial Mali GPU support for CIX Sky1
Date: Tue,  8 Dec 2026 17:44:14 +0800
Message-ID: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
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

The GPU requires an external reset before the driver first accesses
the hardware. Add optional reset support to Panthor to perform this
reset during initialization.

This initial version keeps the PM firmware default clock settings and
disables devfreq via struct panthor_soc_data. It does not read firmware
OPPs or request a performance level. The clocks remain provided by
SCMI. On the tested board, the core clock is 1000 MHz. No devfreq
governor or GPU cooling device is registered in this configuration.

On Sky1, devices on the MMHUB bus (such as the display controller)
cannot access the system-level cache (SLC). Without special handling,
GPU display output is corrupted. Following review feedback on v3, drop
the DT-based SYSC_ALLOC configuration and use Page-Based Hardware
Attributes (PBHA) instead:
  - Extend ARM_64_LPAE_S1 in io-pgtable-arm to support 4-bit PBHA in
    PTE bits [62:59].
  - When imported_bo_no_sysc is set in struct panthor_soc_data,
    configure SYSC_PBHA_OVERRIDE3 before L2 power-on so PBHA=15 uses
    the NEVER_ALLOC policy.
  - On user VMs (excluding the firmware MCU VM), set PBHA=15 only for
    imported dma-bufs (drm_gem_is_imported()), so they bypass the SLC
    while keeping GPU L2 caching. Normal GPU buffers keep PBHA=0 and
    continue to use the SLC as usual.

With the arm,sysc-alloc property removed from DT, the Sky1 binding
patch matches v2 again and Conor Dooley's Acked-by is restored.

The series contains six patches:
[1/6] iommu/io-pgtable-arm: Support PBHA bits for AArch64 stage-1 PTEs
[2/6] drm/panthor: Add optional external reset support
[3/6] drm/panthor: Support disabling system cache for imported BOs
[4/6] dt-bindings: gpu: Add CIX Sky1 Mali support
[5/6] drm/panthor: Add CIX Sky1 compatible
[6/6] arm64: dts: cix: Add GPU support for Sky1 Orion O6

Tested on Radxa Orion O6:
  - Driver probe and offscreen rendering with pixel readback
  - SYSC_PBHA_OVERRIDE3 register readback and PTE PBHA check
  - kmscube and glmark2 at 1080p (using local Komeda display support)
  - Runtime suspend and resume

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

Link to v3:
https://lore.kernel.org/all/20261119123850.2994625-1-cunyuan.liu@cixtech.com/
Link to v2:
https://lore.kernel.org/all/20261109120902.125242-1-cunyuan.liu@cixtech.com/
Link to v1:
https://lore.kernel.org/all/20261106104735.1651267-1-cunyuan.liu@cixtech.com/


Best regards,
Cunyuan

Cunyuan Liu (6):
  iommu/io-pgtable-arm: Support PBHA bits for AArch64 stage-1 PTEs
  drm/panthor: Add optional external reset support
  drm/panthor: Support disabling system cache for imported BOs
  dt-bindings: gpu: Add CIX Sky1 Mali support
  drm/panthor: Add CIX Sky1 compatible
  arm64: dts: cix: Add GPU support for Sky1 Orion O6

 .../bindings/gpu/arm,mali-valhall-csf.yaml    | 51 +++++++++++++++++++
 arch/arm64/boot/dts/cix/sky1-orion-o6.dts     |  4 ++
 arch/arm64/boot/dts/cix/sky1.dtsi             | 16 ++++++
 drivers/gpu/drm/panthor/panthor_device.c      | 13 +++++
 drivers/gpu/drm/panthor/panthor_device.h      | 11 ++++
 drivers/gpu/drm/panthor/panthor_drv.c         |  6 +++
 drivers/gpu/drm/panthor/panthor_gpu.c         | 17 +++++++
 drivers/gpu/drm/panthor/panthor_gpu_regs.h    | 14 +++++
 drivers/gpu/drm/panthor/panthor_hw.h          | 33 ++++++++++++
 drivers/gpu/drm/panthor/panthor_mmu.c         |  7 +++
 drivers/iommu/io-pgtable-arm.c                | 21 +++++++-
 include/linux/io-pgtable.h                    | 13 +++++
 12 files changed, 205 insertions(+), 1 deletion(-)


base-commit: 215a33db83473a5e9826301b7648084d1568092d
-- 
2.53.0

