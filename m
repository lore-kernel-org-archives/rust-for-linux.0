Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080809;
	b=tPZFjPfEJ5IvhY88mMTfSTCPNenLwdAdIbb69dE+BAdDlA6UievhSZYscL0pd4cDFCXA
	 PSHCvuIZ+eyrQicVumW7nD3FH1el7iWlR7HNFscEM5vYfBG15WiNpEvX+cPoQeCOH1RJL
	 cNHfkWZA/hjmqo6fKdx/XTIAH3aO5sfVZxTbe7ADND2QvQaVHsSboFQUMiZt26Q2YNW8v
	 wEBp3bQnVAwX6NbhIAzpNe03K0r0rjrgE5yOvF/dLtDa9u0xJGwlU9BsDMQr7spMLGpPh
	 fAu2zZwmNpS4IXdGbOavWt5aGuAkJ9JJRYThPNMhMraiahFprluAuFt4hUimrdb7WgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+v1it3PYueg9r9iz+y8HkIZzX2xkx8ociHUF3jmtl7k=;
	b=tV4aUerg86b5E+pMKl/hnV2WzSkrdSUKI6FLSfyozyDf1iRsu0dOXc3uVuSBHX4YNERc
	 4ko2Tf2P0DiSo9cK6s1OB53HprHGmqfD0B4N06Nw8w1xg/wrVsocWanxZdEQXD2xHtQwz
	 kkIGlINaVQ+UzhOOXdX6sNCfxvgG70/ShwcAwffdqgS13VHnXpePMOlqhbbrKPi5Cnegg
	 ST96AntVQYaLrIiDWaxe+Vub2w/ZY1rLTG/lyYE9zDC/479ieOidfUIbACnFbHA3Xa04F
	 w/TebK/31AjQEQWlnkXa3TRidOhW2X38uqYQwq9CLJRLi8NjQb/1E/K1jjCQRj2HvPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jcqVpYz/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482FA606A325;
	Mon, 30 Nov 2026 23:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcqVpYz/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BC9A1F000C1;
	Mon, 30 Nov 2026 23:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796080809;
	bh=+v1it3PYueg9r9iz+y8HkIZzX2xkx8ociHUF3jmtl7k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jcqVpYz/bPLRoDEA7AFgW/GRPGOrXT5v499ZcTY4IceJBjZ7fNOte8yjtJ+yUGQQo
	 2ewUkFCYoThuCd+HHkq0YCWXT7JxPoAUbScd6YzGxYoylq41Kx7d4lpR0uLZcwmWJ2
	 2/Zqe8AQ2is0Vdfm13AU1LWqhklwF8/2JlcwRNqagHMdPJvwXU9VfBu9sUV3efT9k2
	 gxKhGn739c9BF/OeF9E/+ryyTplmcuF7xnKBgKUTyoQsNiLdiQzXvseymksMBhwG3u
	 6rS+WO6lrXgblxPBHvxVcE7GskEMZDvhGJdNqIpmoECWTJpzpINaUSybKqzHZhfMcL
	 fICnWUxghcdhg==
From: Danilo Krummrich <dakr@kernel.org>
To: dakr@kernel.org,
	aliceryhl@google.com,
	daniel.almeida@collabora.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	lossin@kernel.org,
	gary@garyguo.net,
	ojeda@kernel.org,
	boqun@kernel.org,
	bjorn3_gh@protonmail.com,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev
Cc: dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] drm/tyr: use ScopeGuard for firmware loading cleanup
Date: Tue,  1 Dec 2026 00:19:37 +0100
Message-ID: <20261130231950.955224-4-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130231950.955224-1-dakr@kernel.org>
References: <20261130231950.955224-1-dakr@kernel.org>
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

Use ScopeGuard to call vm.kill() when firmware section loading fails.
Dismiss it on success, replacing the nested closure and explicit error
check.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/gpu/drm/tyr/fw.rs | 59 ++++++++++++++++++---------------------
 1 file changed, 27 insertions(+), 32 deletions(-)

diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
index 698c3e9b6845..5505cfb6a916 100644
--- a/drivers/gpu/drm/tyr/fw.rs
+++ b/drivers/gpu/drm/tyr/fw.rs
@@ -29,7 +29,8 @@
     num::Bounded,
     prelude::*,
     str::CString,
-    time, //
+    time,
+    types::ScopeGuard, //
 };
 
 use crate::{
@@ -228,46 +229,40 @@ pub(crate) fn new<'a, 'res>(
             sections: {
                 let vm = vm.get_ref();
                 vm.activate()?;
+                let guard = ScopeGuard::new(|| vm.kill());
 
-                let result: Result<_> = (|| {
-                    let (fw, parsed_sections) = Self::load(dev, ddev, gpu_info)?;
-                    let mut sections = KVec::new();
-                    for parsed in parsed_sections {
-                        let size =
-                            u64::from(parsed.va.end.checked_sub(parsed.va.start).ok_or(EINVAL)?);
+                let (fw, parsed_sections) = Self::load(dev, ddev, gpu_info)?;
+                let mut sections = KVec::new();
+                for parsed in parsed_sections {
+                    let size =
+                        u64::from(parsed.va.end.checked_sub(parsed.va.start).ok_or(EINVAL)?);
 
-                        let va = u64::from(parsed.va.start);
+                    let va = u64::from(parsed.va.start);
 
-                        let mut mem = KernelBo::new(
-                            ddev,
-                            vm,
-                            size,
-                            KernelBoVaAlloc::Explicit(va),
-                            parsed.vm_map_flags,
-                        )?;
+                    let mut mem = KernelBo::new(
+                        ddev,
+                        vm,
+                        size,
+                        KernelBoVaAlloc::Explicit(va),
+                        parsed.vm_map_flags,
+                    )?;
 
-                        let section_start = parsed.data_range.start as usize;
-                        let section_end = parsed.data_range.end as usize;
-                        let mut data = KVec::new();
+                    let section_start = parsed.data_range.start as usize;
+                    let section_end = parsed.data_range.end as usize;
+                    let mut data = KVec::new();
 
-                        // Ensure that the firmware slice is not out of bounds.
-                        let fw_data = fw.data();
-                        let bytes = fw_data.get(section_start..section_end).ok_or(EINVAL)?;
-                        data.extend_from_slice(bytes, GFP_KERNEL)?;
+                    // Ensure that the firmware slice is not out of bounds.
+                    let fw_data = fw.data();
+                    let bytes = fw_data.get(section_start..section_end).ok_or(EINVAL)?;
+                    data.extend_from_slice(bytes, GFP_KERNEL)?;
 
-                        Self::init_section_mem(dev, &mut mem, &data)?;
+                    Self::init_section_mem(dev, &mut mem, &data)?;
 
-                        sections.push(Section { data, mem }, GFP_KERNEL)?;
-                    }
-
-                    Ok(sections)
-                })();
-
-                if result.is_err() {
-                    vm.kill();
+                    sections.push(Section { data, mem }, GFP_KERNEL)?;
                 }
 
-                result?
+                guard.dismiss();
+                sections
             },
         })
     }
-- 
2.56.1

