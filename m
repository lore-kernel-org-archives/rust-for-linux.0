Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010534;
	b=tsUWgr770mqP/nVYpwDqOBNcm8pvA+ZqFAwslFRNXh+PzACMW+E4dpL4oGrdlYuKGOM3
	 qRyEfUHPwBaEgFNQg+zPyYuR3yM9+hVd+XsyezGDAJ+dEIqJk43FJepidm+gJffr6+85V
	 Vo916cN7nFUVrXzUmfNA5chnd8Cok2oL+qNKfo2DbYSNHIBEczyLlmJXi9YvrIAH3j18v
	 t3Uh6ZcSyDRQDKlKsbmUeH6Mj7Ln5cFIaBvBXV4NdTApbYgap/2hf7RlQ6gbBlZlcH7jI
	 yZeTRLn4hY/Zy5y37Q3z2hpV9MRbLQTTYHA0TvP633Balg8ZuG9HbL+UyW5lEHPU78w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010534;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bSHu8wjSlvQSlnLcjSgf88QQsEbt2JPEiSMpSC8EyAA=;
	b=J6WO+oOLojCdNnlIX6y2QEnnSyRauRaM7vKb4C+UTqVGlefutBvA6Vdj4XCdmDL+71tB
	 s9Yw02tjuGDmlCHPKDYsklTgkl2ny/c/z/DQjvTktWMIpdoOkRkURNCrx61I1sux29e3K
	 rm7p3NcQsC8ZmoEC3qf+9NE8KmcYu6U8O8Ny4W+IR4K1ciKrGu3upjXJGQF5nC6uiPniI
	 Yyq5thNzEFgiHsWV9UrNhIU1R+h6zVv+53tDzYW2+Xy0G/FdpJzndL33bN7NFsuBjqYaw
	 SzHhvKfvBIjwSEFw0llsK+dD8FnA7wSkcvnNzTrBc+EdVcjQva6g2j3GWdrIk4B+bkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GLf25Dx9;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D0FE606A330;
	Fri, 11 Dec 2026 17:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D0FE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GLf25Dx9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D0EBA15A1;
	Fri, 11 Dec 2026 09:35:30 -0800 (PST)
Received: from e142607 (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id BB5573F7B4;
	Fri, 11 Dec 2026 09:35:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797010533; bh=UejVxWR8J+JpdQhurOCBy1MOY34UT8AO5XP9vMCEq5Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GLf25Dx9UHk09RIK3ksPsUAjnKLKnjHyhgi7HUA2jpsIPjHn46PG+u1zN/G9EgZD8
	 Bqur2G+3mzOOiBtrWL3pO+uXmA9x/zpKUi13lHqxz/Kfz4Fs6X+BtxcUnpzZE8/wIJ
	 nksJz941p/LPS8uDWWl2ZLK1Pqy9+5QhTNrlQKPo=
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
Subject: [RFC PATCH 1/5] drm/panthor: Move to a dynamic allocation for groups and streams
Date: Fri, 11 Dec 2026 17:35:04 +0000
Message-ID: <20261211173508.259296-2-liviu.dudau@arm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211173508.259296-1-liviu.dudau@arm.com>
References: <20261211173508.259296-1-liviu.dudau@arm.com>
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

The upcoming new firmware interface increases the number of groups
available so we need to switch to a dynamic allocation for the
interface structures.

Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
---
 drivers/gpu/drm/panthor/panthor_fw.c | 66 +++++++++++++++++++++++-----
 1 file changed, 56 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_fw.c b/drivers/gpu/drm/panthor/panthor_fw.c
index b4c234f3d3ea4..e12babaf408f8 100644
--- a/drivers/gpu/drm/panthor/panthor_fw.c
+++ b/drivers/gpu/drm/panthor/panthor_fw.c
@@ -216,6 +216,9 @@ struct panthor_fw_section {
 #define CSF_STREAM_CONTROL_OFFSET		0x40
 #define CSF_UNPRESERVED_REG_COUNT		4
 
+#define GROUP_REGISTERED			XA_MARK_1
+#define STREAM_REGISTERED			XA_MARK_1
+
 /**
  * struct panthor_fw_iface - FW interfaces
  */
@@ -224,10 +227,10 @@ struct panthor_fw_iface {
 	struct panthor_fw_global_iface global;
 
 	/** @groups: Group slot interfaces. */
-	struct panthor_fw_csg_iface groups[MAX_CSGS];
+	struct xarray groups;
 
 	/** @streams: Command stream slot interfaces. */
-	struct panthor_fw_cs_iface streams[MAX_CSGS][MAX_CS_PER_CSG];
+	struct xarray streams;
 };
 
 /**
@@ -300,10 +303,16 @@ panthor_fw_get_glb_iface(struct panthor_device *ptdev)
 struct panthor_fw_csg_iface *
 panthor_fw_get_csg_iface(struct panthor_device *ptdev, u32 csg_slot)
 {
+	struct panthor_fw_csg_iface *csg_iface;
+	unsigned long csg_handle = csg_slot;
+
 	if (drm_WARN_ON(&ptdev->base, csg_slot >= MAX_CSGS))
 		return NULL;
 
-	return &ptdev->fw->iface.groups[csg_slot];
+	xa_lock(&ptdev->fw->iface.groups);
+	csg_iface = xa_find(&ptdev->fw->iface.groups, &csg_handle, MAX_CSGS, GROUP_REGISTERED);
+	xa_unlock(&ptdev->fw->iface.groups);
+	return csg_iface;
 }
 
 /**
@@ -317,10 +326,19 @@ panthor_fw_get_csg_iface(struct panthor_device *ptdev, u32 csg_slot)
 struct panthor_fw_cs_iface *
 panthor_fw_get_cs_iface(struct panthor_device *ptdev, u32 csg_slot, u32 cs_slot)
 {
+	struct panthor_fw_cs_iface *cs_iface;
+	unsigned long cs_handle, max_ifaces;
+
 	if (drm_WARN_ON(&ptdev->base, csg_slot >= MAX_CSGS || cs_slot >= MAX_CS_PER_CSG))
 		return NULL;
 
-	return &ptdev->fw->iface.streams[csg_slot][cs_slot];
+	cs_handle = csg_slot * MAX_CS_PER_CSG + cs_slot;
+	max_ifaces = (MAX_CSGS + 1) * MAX_CS_PER_CSG;
+
+	xa_lock(&ptdev->fw->iface.streams);
+	cs_iface = xa_find(&ptdev->fw->iface.streams, &cs_handle, max_ifaces, STREAM_REGISTERED);
+	xa_unlock(&ptdev->fw->iface.streams);
+	return cs_iface;
 }
 
 static bool panthor_fw_has_glb_state(struct panthor_device *ptdev)
@@ -893,19 +911,23 @@ static int panthor_init_cs_iface(struct panthor_device *ptdev,
 {
 	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
 	struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, csg_idx);
-	struct panthor_fw_cs_iface *cs_iface = &ptdev->fw->iface.streams[csg_idx][cs_idx];
+	struct panthor_fw_cs_iface *cs_iface;
 	u64 shared_section_sz = panthor_kernel_bo_size(ptdev->fw->shared_section->mem);
 	u64 iface_offset = CSF_GROUP_CONTROL_OFFSET +
 			   ((u64)csg_idx * glb_iface->control->group_stride) +
 			   CSF_STREAM_CONTROL_OFFSET +
 			   ((u64)cs_idx * csg_iface->control->stream_stride);
-	struct panthor_fw_cs_iface *first_cs_iface =
-		panthor_fw_get_cs_iface(ptdev, 0, 0);
+	u32 idx;
+	int ret;
 
 	if (iface_offset > shared_section_sz ||
 	    sizeof(*cs_iface->control) > shared_section_sz - iface_offset)
 		return -EINVAL;
 
+	cs_iface = drmm_kzalloc(&ptdev->base, sizeof(*cs_iface), GFP_KERNEL);
+	if (!cs_iface)
+		return -ENOMEM;
+
 	spin_lock_init(&cs_iface->lock);
 	cs_iface->control = ptdev->fw->shared_section->mem->kmap + iface_offset;
 	cs_iface->input = iface_fw_to_cpu_addr(ptdev, cs_iface->control->input_va,
@@ -918,7 +940,10 @@ static int panthor_init_cs_iface(struct panthor_device *ptdev,
 		return -EINVAL;
 	}
 
-	if (cs_iface != first_cs_iface) {
+	if (csg_idx >= 0 && cs_idx > 0) {
+		struct panthor_fw_cs_iface *first_cs_iface =
+			panthor_fw_get_cs_iface(ptdev, 0, 0);
+
 		if (cs_iface->control->features != first_cs_iface->control->features) {
 			drm_err(&ptdev->base, "Expecting identical CS slots");
 			return -EINVAL;
@@ -930,6 +955,12 @@ static int panthor_init_cs_iface(struct panthor_device *ptdev,
 		ptdev->csif_info.unpreserved_cs_reg_count = CSF_UNPRESERVED_REG_COUNT;
 	}
 
+	idx = csg_idx * MAX_CS_PER_CSG + cs_idx;
+	ret = xa_err(xa_store(&ptdev->fw->iface.streams, idx, cs_iface, GFP_KERNEL));
+	if (ret)
+		return ret;
+
+	xa_set_mark(&ptdev->fw->iface.streams, idx, STREAM_REGISTERED);
 	return 0;
 }
 
@@ -951,16 +982,21 @@ static int panthor_init_csg_iface(struct panthor_device *ptdev,
 				  unsigned int csg_idx)
 {
 	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
-	struct panthor_fw_csg_iface *csg_iface = &ptdev->fw->iface.groups[csg_idx];
+	struct panthor_fw_csg_iface *csg_iface;
 	u64 shared_section_sz = panthor_kernel_bo_size(ptdev->fw->shared_section->mem);
 	u64 iface_offset = CSF_GROUP_CONTROL_OFFSET +
 			   ((u64)csg_idx * glb_iface->control->group_stride);
 	unsigned int i;
+	int ret;
 
 	if (iface_offset > shared_section_sz ||
 	    sizeof(*csg_iface->control) > shared_section_sz - iface_offset)
 		return -EINVAL;
 
+	csg_iface = drmm_kzalloc(&ptdev->base, sizeof(*csg_iface), GFP_KERNEL);
+	if (!csg_iface)
+		return -ENOMEM;
+
 	spin_lock_init(&csg_iface->lock);
 	csg_iface->control = ptdev->fw->shared_section->mem->kmap + iface_offset;
 	csg_iface->input = iface_fw_to_cpu_addr(ptdev, csg_iface->control->input_va,
@@ -987,6 +1023,11 @@ static int panthor_init_csg_iface(struct panthor_device *ptdev,
 		}
 	}
 
+	ret = xa_err(xa_store(&ptdev->fw->iface.groups, csg_idx, csg_iface, GFP_KERNEL));
+	if (ret)
+		return ret;
+	xa_set_mark(&ptdev->fw->iface.groups, csg_idx, GROUP_REGISTERED);
+
 	for (i = 0; i < csg_iface->control->stream_num; i++) {
 		int ret = panthor_init_cs_iface(ptdev, csg_idx, i);
 
@@ -1506,6 +1547,8 @@ int panthor_fw_init(struct panthor_device *ptdev)
 	init_waitqueue_head(&fw->req_waitqueue);
 	INIT_LIST_HEAD(&fw->sections);
 	INIT_DELAYED_WORK(&fw->watchdog.ping_work, panthor_fw_ping_work);
+	xa_init_flags(&fw->iface.groups, XA_FLAGS_ALLOC);
+	xa_init_flags(&fw->iface.streams, XA_FLAGS_ALLOC);
 
 	irq = platform_get_irq_byname(to_platform_device(ptdev->base.dev), "job");
 	if (irq <= 0)
@@ -1547,11 +1590,14 @@ int panthor_fw_init(struct panthor_device *ptdev)
 
 	ret = panthor_fw_init_ifaces(ptdev);
 	if (ret)
-		goto err_unplug_fw;
+		goto err_destroy_ifaces;
 
 	panthor_fw_init_global_iface(ptdev);
 	return 0;
 
+err_destroy_ifaces:
+	xa_destroy(&ptdev->fw->iface.streams);
+	xa_destroy(&ptdev->fw->iface.groups);
 err_unplug_fw:
 	panthor_fw_unplug(ptdev);
 	return ret;
-- 
2.56.1

