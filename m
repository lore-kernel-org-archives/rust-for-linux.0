Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796428452;
	b=wO8RaWvEq+cWLohvGo/2BN7kZCnBUrEfLiZ11GpzItEYySKWthxu4YEc3P0XDq4V+qwc
	 jMxBwdzcd2pbHUHigb+uDEM1jYdiVL4ghAHKS4rhz/6hPyI1xPGKrubTYUPEr4mXVjdnM
	 cgpiEYyOuqlM9+jSLkvqdudegAagHiWBLX0XCIrF2EVKv7ZrO4mZxfpJ4Yah78rvCu9GP
	 eJ8qTfMbGmSiMxyUqPGrrsUnpkktz2JXrfceE6vMwLGKeLAMaRffMQsI9lXCVL5mZHc5b
	 uECr60FOAHrUg02q+p4zLKXHGcjIdX2kjm3jC0L4mRUexw5/A49SnGmUdTz9RHUF47A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428452;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F4yw7o+THyBt2tSCPQRAMHg+kem8iWtjtFTVkoVz6G4=;
	b=HWM+jKw77Qkt62aFD3ryqRfE7BgqGl4deXArMB8U6/WZ/O5cvLnwqxqyZ3oIJvN+OwIW
	 uJUBKwt+g8Crssj3tsGuRrmdelw5Gz/7Xx38qJwnhoWUqWcp4pXn651f69Vf+CORl21Ri
	 J7lYGlAxtYAGvduYMXeFVFqnk4OZ0ObahuAlwHpDHQyoJ3hYhJBD8OEgU9OVS7x8e0kqh
	 1jnvPqn/LIrg9g0T/s5gZVy3tHamEMd/koyVXy1a0HNr42+NxSc6kfAlLqrBPxOxhDXpx
	 a8z39D3/vv8ph1XWZDCQRlcit+StiowdMaTx1BPX9hewagR4CyJkwlsriO8CaE8/gCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="CQUe/jip";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A5F1606A32C;
	Fri,  4 Dec 2026 23:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A5F1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=CQUe/jip
ARC-Seal: i=1; a=rsa-sha256; t=1796428427; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=g+vdVXresYLbzZ06qwi1z144j/5ahQJCDoZz1zjHKFGZiuKldpMEtBVoRxEbtqH1tA+j0f7gcfc1W7JkCNitvllK0HF2zz6kZQEX60zNvFoamWhUtfMWDYWa8mX81v0NhtzwstY+D2D8/GTsdXbqow8XvhbCSUsdz9ez5h2+ouk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796428427; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=F4yw7o+THyBt2tSCPQRAMHg+kem8iWtjtFTVkoVz6G4=; 
	b=IZ2gzFgmmEex08PwFFpUKrZyK5VfTsIdaw/iTxxfJerIfpCgsFc9k6o3nHyGgmfXRX8ZGumgEHobl1gY4GxEdPz0So/r1jwvdiHtsxjD+vZwHO2ItA7w9Eoblrg1bpbmKzD63qhi7Xd+KOYINiD9RG6pt1dBIUiaDv8pOoJQmYs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
	dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256; b=CQUe/jipNiKeOuzknEq9fpxzMQAO3q4mn7yAvA6oQcDPeq8ryPDDhMXabptuDKbQbiX5pM1h5I5FwhzL7BVcLUApI9cTjZtgcpAcHCee4ivQjyRCfdNKzS540P5XOKzfCmS3iOMce1dJtHIXcsgAMiGiSKYhFCn3UdOxx5TICCA=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=F4yw7o+THyBt2tSCPQRAMHg+kem8iWtjtFTVkoVz6G4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796428426326971.1204579098531;
	Fri, 4 Dec 2026 15:53:46 -0800 (PST)
From: Deborah Brouwer <deborah.brouwer@collabora.com>
Date: Fri, 04 Dec 2026 16:53:42 -0700
Subject: [PATCH 1/2] drm/tyr: get preallocated gpuva before mapping starts
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-mark_failed-v1-1-39a5dca6d594@collabora.com>
References: <20261204-b4-mark_failed-v1-0-39a5dca6d594@collabora.com>
In-Reply-To: <20261204-b4-mark_failed-v1-0-39a5dca6d594@collabora.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>, sunke@kylinos.cn, 
 alvin.sun@linux.dev
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1235;
 i=deborah.brouwer@collabora.com; h=from:subject:message-id;
 bh=p6asxC3fmIN7vBHaLvw2TMf3RnpmXg07SPrzFj7p9iw=;
 b=kA0DAAoWeagp5wxefesByyZiAGsTUoiiGB3qpEsJk96aAAdPQYPbnp/0TDx3aYjE/ShNMUwN7
 Yh1BAAWCgAdFiEEzT8yjBd67zItn/+Deagp5wxefesFAmsTUogACgkQeagp5wxefetlggD7BKOu
 FnYxKKI0dBFtuFkMt/fuJ7IqBwbaLKInNwd43RYA/02UI9GgBl0LE6vNKxnj7/CHHZ0WGBzxCA7
 7V3+ACOgE
X-Developer-Key: i=deborah.brouwer@collabora.com; a=openpgp;
 fpr=CD3F328C177AEF322D9FFF8379A829E70C5E7DEB

Currently, it is possible for a page table mapping to succeed, while the
call to obtain a preallocated gpuva could fail, so that an error is
returned before gpuvm is updated with the new mapping.

Avoid this scenario by obtaining the preallocated gpuva before the page
table is modified.

Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
---
 drivers/gpu/drm/tyr/vm.rs | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
index 323ad647ad19..e80f2cdd0fb5 100644
--- a/drivers/gpu/drm/tyr/vm.rs
+++ b/drivers/gpu/drm/tyr/vm.rs
@@ -659,6 +659,9 @@ fn sm_step_map<'op>(
             return Err(EINVAL);
         }
 
+        // Return any error here before modifying the page table.
+        let gpuva = context.preallocated_gpuva()?;
+
         let sgt = op.obj().sg_table(context.dev).inspect_err(|e| {
             dev_err!(context.dev, "Failed to get sg_table: {:?}", e);
         })?;
@@ -729,7 +732,6 @@ fn sm_step_map<'op>(
             return Err(EINVAL);
         }
 
-        let gpuva = context.preallocated_gpuva()?;
         let op = op.insert(gpuva, GpuVaData { prot });
 
         Ok(op)

-- 
2.56.0

