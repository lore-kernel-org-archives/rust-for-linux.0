Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746269;
	b=z3G/Bm9Kqntt/fb6xL7dcllozh5WImhdEXirDz9bN95l4lU2yugyqgDXKnKwwdIEiq6/
	 A+RE5poQX5VyNh7ajVubJ7XRy45seS6KtrX3mY+5h+RwYjol9HG4z3D6EdEbfBahM31Ex
	 FLvKuU30Ufi7laSqVIH/CvK4i5Nb3hZQjzvWUsgL/XTvAcNsIjgDp0NV34lRoThSbdesA
	 ZINZRCHMKyL23jbnniZM6HatJ7k7cKtF+Xo/UtYfgMICK2EGb8cD5nPAUXoGRYSa8ucDt
	 H7JUMCGs30c215X04aU3EC48/MrYVGNofveVsy+SvDseo91hUvhL2h37WB7EWtJg8MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aA42qLR8wN8wwgHhMV/0UgN9EOBEPIqeXxCNEtXHIUI=;
	b=bzAoBOvjdJ5lo27EemJtJihOXLpkdwdLRgs8tZZqOGubXtbF9pSb3zI/8KH117oYMNaG
	 FkeWJWZtpkcKvcFhLwxr0oNQJIhYWppHoxf0Ft5Z10droiJ7+fT2BO2UV0t4Xrlw8fPlk
	 gBJIkPIC+gBUTsMyETDXkWeIdjyNyDlzkdULcLSh+EELU8HA4fRABhMD3Nm93ms15W9ia
	 wVR3jIblVWjIa1fxBenZH0bYrmPA+5HzleVWDcoE2zKyEZfZ8cSueYeShFkjEVs71UZB4
	 rhMt3t/xi+OYfR8jcbWSaEjiDDulbgndvNMrF0UYMcg0928z3YYTuSMxxWBypJJYTWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0nDFw4O;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A6F606A334
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 16:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A6F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0nDFw4O
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so6792164c88.0
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 08:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746268; x=1797351068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aA42qLR8wN8wwgHhMV/0UgN9EOBEPIqeXxCNEtXHIUI=;
        b=f0nDFw4O5KMycOCqj5SXKVmdN2dgqoaRuFosbKc648dn0toSWPfkJhJHBV4U7VK1co
         uNW3Pwb1mPOuDK5ExMGXnts8YQFngP78GfICMqdRfvwNL6VOdVj52Xq+U5BBpk80wrPH
         kKFrmY9ekLyeuS0uOUyc/WFKmH8n4GVS41qNKzfhHkompObmfqu/GSwUS76aTRmhP56S
         kDtZ2qh2NOOsyCGmdUHoadb8dNIVv65nMLY0j+PY7S4VpjHsuQOXD0epiZbyGV0onuSu
         mdGTtCfwpIAwmXYehX8L54CxQfM0uzHvLQAzGuffj+RQPZbt6RbsBf+vuMqIvxK0VXca
         n3RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746268; x=1797351068;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aA42qLR8wN8wwgHhMV/0UgN9EOBEPIqeXxCNEtXHIUI=;
        b=Ijev3aOMR5pldtSN8x5ktTIpgdFrXjwdBkGcDqhfoHxUfUblOLFVBOtZ/1xfCtLLMy
         psnX3DM4uOE2MlJU211fZholSZjJhX6CvK4VGZaSR4R91rDdJMI3kew0eNSs4nrIgXCo
         W7czuaY/J1P6g/cUrfPFbtn0RKYuog/qYRaKDzo1Kumx70CZLi6jASn3bFxfG2Cktuve
         0AjZFT7FRCxQcnHFJ8ml/1y9JHTcjkKa7NKlWLtSl7XXgNGdBmmd0Nzeo2uLrNEyJWqS
         PE6PuMMoH4YcYWc/u9kVAqfsnYvXKp/GlFz07/u9oujdoWwApvilZJg+53kwwA+ki6Nh
         wiMA==
X-Forwarded-Encrypted: i=1; AL+hErHe4h4fj+q8kM+AbPxexjTtn/bQM+aqowrjbzeyZzFeGvC4pxD1HnjFWHF7PpSmndr9mD3Gj8DEjvYn3k/mlQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbqkMCKkMSgX6fxaUVD2YX9woqrRGBGkcc75YNIzZWARkzDGZT
	ziOOUfhL6VDnjSulMgd3BuWRnRTiSKuP93C1oJvo7ZXfFtCZhQA/r6E=
X-Gm-Gg: AZFdTZdbYgOEIBkVMAy25cS8/jnFV334ZrVR2g5m4ce5uSFrsdFFh9OScnf4nK3ckRQ
	HjCB/gTukpiJTfjQ4WsGnhHMzgLkvzdDOhENikNFgd77YZxLraCayapdzBYqTC5v6iJOeHRoWxK
	JoqoJNVIRDYPDAuvy1o/wCcvxeBta1tq/7k0pzDmU7EauoOCqQHytqFtdOkpvK5HM+fmO6cXi2u
	2D2FE1n2NgKjFjcBMx1foWkCTIXW42hXadT6TaTJV/xtzjiVEOcRLIFPMhkJ+SQM0hebUSykBPd
	dQe3HPV2M7jAtpmCpG8SCUtNjRFSMJqp0pHUvzH9bNNZYlm0zJWiHDFTwAKhRpBJRIxuKUFh7Hf
	4HgMkwwAJXB7die0PiVn4qSgG801Z7UK79iHMTKMpQ0/plUTZ3XqtKmMVMOZtNfdgVajkCJMMwo
	B8afw7pX2PJF1+HSAL3yN5ireE5GjO1WUq0RZ7uBqvkCHD7xearY5fmPbAb9rXRSUYAf1npPkfW
	fsptZS1nMdKsQsfSoPvDz9vXrgbJKrzoo0ETEQSpfrFcNzBB0YIFGCx4LehaIKZVyRJeoIw0EIs
	SdJgwVwwWgnaWGBfHfrGPzbCph+xygg/3ynGuYUm4Rj907fhWwLxLr9dvb/drbvKHDopx3u9hTn
	lx382CpcbcrzVDMate65ZGGF1vf9KxodOIh09Qtdr
X-Received: by 2002:a05:7300:c397:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-38752155d89mr13816740eec.13.1796746267615;
        Tue, 08 Dec 2026 08:11:07 -0800 (PST)
Received: from localhost.localdomain ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm56757916eec.4.2026.12.08.08.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:11:07 -0800 (PST)
From: =?UTF-8?q?Nicol=C3=A1s=20Antinori?= <nico.antinori.7@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: =?UTF-8?q?Nicol=C3=A1s=20Antinori?= <nico.antinori.7@gmail.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	k@chaosmail.tech,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [RFC PATCH 2/2] rust: platform: add platform_data method to `Device`
Date: Tue,  8 Dec 2026 13:09:24 -0300
Message-ID: <40600681dfa2504a74a364b75b52b5bb873e8830.1796745115.git.nico.antinori.7@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796745115.git.nico.antinori.7@gmail.com>
References: <cover.1796745115.git.nico.antinori.7@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new `platform_data::<T>` method to `Device` struct to access the
device-specific data.

With this method users would avoid using raw bindings directly making
the access more idiomatic.

Signed-off-by: Nicolás Antinori <nico.antinori.7@gmail.com>
---
 rust/kernel/platform.rs | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/rust/kernel/platform.rs b/rust/kernel/platform.rs
index ffda0a207f50..d0be9bed7cc0 100644
--- a/rust/kernel/platform.rs
+++ b/rust/kernel/platform.rs
@@ -310,6 +310,23 @@ pub fn resource_by_name(&self, name: &CStr) -> Option<&Resource> {
         // returned by `platform_get_resource`.
         Some(unsafe { Resource::from_raw(resource) })
     }
+
+    /// Returns data associated with this platform device.
+    ///
+    /// # Safety
+    ///
+    /// - Callers must ensure that the underlying device data is either null or points to a
+    ///   properly initialized `T`.
+    /// - `T` must correspond to the data the device was created with
+    ///   (for the Rust path, the `D` passed to [`PlatformDeviceInfo::set_data`]).
+    pub unsafe fn platform_data<T>(&self) -> Option<&T> {
+        // SAFETY: `self.as_raw()` returns a valid pointer to a `struct platform_device`.
+        let platform_data = unsafe { (*self.as_raw()).dev.platform_data };
+
+        // SAFETY: Caller ensures that the underlying device data is either null or points to a
+        // properly initialized `T`.
+        unsafe { platform_data.cast::<T>().as_ref() }
+    }
 }

 #[cfg(CONFIG_HAS_IOMEM)]
--
2.47.3

