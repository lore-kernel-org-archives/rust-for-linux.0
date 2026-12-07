Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651292;
	b=wVQQkSmXN9hDv515KA259AS7SFUImzOtPYmm2qoVAQE+0lOu4l6JbgtJEE7dW/h87FL2
	 lHZhwjHmtu6mgRJ1+mEe6J+Bv/1LFoGVwyRYa209G8Gf6+tvvZiRFujTc7CYdNv6WhEut
	 UQL31bTIBfmfDgp9PyeQMt+OrQYUcxxzb1nw+aUVbSfvhJAv91qW/IhOLNB6HbafLdnAk
	 3CXG2J6y5qpQvcNccyQ/GlM5QC7SXphvkg5/CcItghOBNSFZqRrhpI8wFyrmpB6975ISk
	 l6yXCX3e9acQqV6d2WPdEcwyYr7rSSOeyFnRTWry9Wm7dRfN4tcWLjjx1cGTb6opbYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=+X6Z9nlEN2zqSywaarOyOMahCv3yiGg/WV+hIPPoAOM=;
	b=hAGek1oFBG4MIld4+8V69lvumhsAiD3U8TSsgONXVcnvIt1ZJcn6/t7d/NAyNJ5nJQoa
	 q3jdJ542w+Supbwq7imTU4VrNRiVCkb6SDDmOuhLd/ThUPurwuH2HhKwXSEilvA0di0Ks
	 F0lpe9GWzBLnyVg7fFPinKLC9B5wNsw9pWmws1lZL7OOKEvCE6v2zw64C6wac2CwHLlE8
	 ZvxbYRpH1M7bYgi1vinx9TZBrILysCentu2twBYPmYhgXg7oiVwEKo91gr51YTYVk+cNU
	 KvbgPmCvYDPjJyUYswW7p1gKJSZ+hkDFdlfhJwksmcyHII00VVjcTLpunz6v3+1+nFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZH9nYSw;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4AE606A321
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 13:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4AE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZH9nYSw
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso1994503a91.3
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 05:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651291; x=1797256091; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+X6Z9nlEN2zqSywaarOyOMahCv3yiGg/WV+hIPPoAOM=;
        b=KZH9nYSwcyFxcHDeXZcX5CtzW9Cy9AJmlNprr69sboBdr2SCQcsDzUzsMiFJPluCTh
         FF2nIsEAIfJrZt28xhXwa/qbgysyYcxXsy9WI2TQdoE68ZcDKN3KppNBcr0x6MCvDfLV
         rjY0QLfW+kKfCrzY2rzO7pwcsWvvtdS6butl5H6hbujo+TzXF5rJZHgqts0vbdk15TMZ
         T2PJuLGNDQLUeCz5qh/unqLFtVzTsj7CuluY1mKvF60pY3O+cK295zzg3XB9a1TRp486
         nIGfN8EJWQzPYRmVk2629vtBYNMpUSpxtaVj7KI8FCoB3VT9VBPbcPy5FdvQL2+Knf8+
         dpHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651291; x=1797256091;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+X6Z9nlEN2zqSywaarOyOMahCv3yiGg/WV+hIPPoAOM=;
        b=gP3CVtDfr9rJVnSEBxVyMuviK5hegeNcxoTD0QkxP8G3kth8d32UUIX7oXZc2Lvw/z
         Ik2Zh9I3xWD0O1eX7oMHddwppO4y71LoSSSClPrpyayLPWkIU9/0lpGrz9c3p3xZ9HbW
         i4ZCh3kd+mSaYibGISpYo84eIF//f3jN2nZBy94zl28b8lxlXuIdja9GGHTHakxWkfrB
         EBxl+8VITohL2tJcKqujSa9IpXE1xAOpsGFwr6EsS9IJgmHz8KHfkHOPxTXwn7o4i8sE
         iHrcanRfW8/WUDPTyeLUG6h++Msw0BmvbcyQWBSNth5jz+5Y35uGP6VnJin8uPl1rjCW
         IDIQ==
X-Forwarded-Encrypted: i=1; AL+hErF7vQ/Zr9tMcWPSBcGXUTcue/qEKO4LfGyjJPv0yvP1SKH8QTAlU8jsKZBSMHve0PDNuSBsnw40iF2L6+PZmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpCYVA1GZOgj4e1/+JGJ8eS+6K/+2dZixaeBhHBqajSdvO3ZxI
	i/XCE9bUllhL7QJ0eE7WNSFVX8z9RFmKx+01frpdx7AuZQ6vxMWUDUNC
X-Gm-Gg: AZFdTZfz66NALvMLtw4EfkAkkBMeFTsjvoQdr+GeMrvRva54wKVw4EXHma+Wo1ykbj4
	JwZgqnpb8NYZHnOG8jiT5ZXJHqy8O+qhFkSJJQuMLmDWouKZod4KvAp4pDxXjwFmmBXwH2XkYsp
	ei8W2VUqGVNgJtA7AvFzH+z5PYReaFVv6fySSFiqvnSWLyHbqHPLjAnjnNni2vuAEKZynNpkX4N
	WwUGqhm9fUoOXVtxIxJRfApY3cYsQejBVbt5fImOSsQLNbl2jB1bQLzIxGzDd0c3cZo7PmfKVo1
	2LSWDP+zI4qlpLZDQ53sHQlnFuL0laGMQu/bCD7xxm8+FJhXWf/cdpQ73ojP5biws4O/Aan68GV
	Rvn7Ix8vqhaNtsNJLQ5hRVfTP055LOfGNoNFkY92h+ZBsgbRjYHYguPmui3uAj+ThViGa/xKyop
	6qStbnCj1QghmQ4SvNTWsaDlEm0CvfVXLpOJOdmQZR5u3MbwEhHeDlTT878HOWdDUhW+/gYZioE
	D3u/Q0OQ1aft6MHd4PI9b24g3QwLi0v1/B/8WZfIdkVTxLgLCktkvkPV+Qfu11utQ333vzBruVH
	BuTdW9Do90GyaHDazhpjOn4WzSr0BRtp4E8FuWrBW1zJhtdOuG3tW6tTtCG8bRsrH80G4koV0eT
	oH9HzCv+iGeRkU6EoKr/FgYeICpwwLZpbpYjSQsBnSfa5RpU=
X-Received: by 2002:a17:90b:3807:b0:3b5:32db:11b with SMTP id 98e67ed59e1d1-3b5e0658b61mr10356563a91.22.1796651290724;
        Mon, 07 Dec 2026 05:48:10 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8df62c4e1ddsm4017804b3a.25.2026.12.07.05.47.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:48:10 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] drm/tyr: stop polling AS slots after a command timeout
Date: Mon,  7 Dec 2026 21:47:55 +0800
Message-ID: <20261207-emailbox-review-0008-v1-1-2c9eff3e39ca@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261207-emailbox-review-0008-8a3b667d648b
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

An AS command that leaves AS_STATUS active causes every subsequent
command to wait for the full 10 ms polling timeout. Tyr currently has
no reset support to recover the slot.

Remember slots whose readiness poll returned ETIMEDOUT and return EIO
for subsequent waits on those slots. Validate the slot before accessing
the register or shifting the fault mask, and record only polling
timeouts. Other errors retain their original meaning.

The first timeout is returned unchanged and logged once. A faulted slot
stays unavailable for commands until the address space manager is
destroyed. This limits repeated waits during error handling.
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0008

Reviewed the error paths, revised the code and commit messages, and
ran local validation.

Validation used Linux 7.4-rc5, rustfmt, checkpatch and LLVM kbuild with
CLIPPY=1 for rust/kernel.o, tyr.o and rnull.o. Hardware timeout and
module-unload behaviour have not been tested on a running kernel.

---
 drivers/gpu/drm/tyr/mmu/address_space.rs | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..969729818012 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -148,6 +148,9 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
 /// Coordinates all hardware-level address space operations through MMIO register
 /// operations including enabling, disabling, flushing, and updating address spaces.
 pub(crate) struct AddressSpaceManager<'drm> {
+    /// Bitmask of AS slots with a command timeout, retained for this manager's lifetime.
+    as_fault: u32,
+
     /// Parent device used for logging.
     dev: &'drm Device<Bound>,
 
@@ -177,6 +180,7 @@ pub(super) fn new(
             return Err(EINVAL);
         }
         Ok(Self {
+            as_fault: 0,
             dev,
             iomem,
             as_present,
@@ -215,16 +219,28 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
     /// Waits for an AS slot to become ready (not active).
     ///
     /// Returns an error if polling times out after 10ms or if register access fails.
-    fn as_wait_ready(&self, as_nr: usize) -> Result {
+    /// After a timeout, further waits on this slot return [`EIO`].
+    fn as_wait_ready(&mut self, as_nr: usize) -> Result {
+        self.validate_as_slot(as_nr)?;
+        if self.as_fault & (1 << as_nr) != 0 {
+            return Err(EIO);
+        }
+
         let io = &*self.iomem;
         let op = || {
             let status_reg = STATUS::try_at(as_nr).ok_or(EINVAL)?;
             Ok(io.read(status_reg))
         };
         let cond = |status: &STATUS| -> bool { !status.active_ext() };
-        poll::read_poll_timeout(op, cond, Delta::from_micros(50), Delta::from_millis(10))?;
+        let result =
+            poll::read_poll_timeout(op, cond, Delta::from_micros(50), Delta::from_millis(10));
 
-        Ok(())
+        if matches!(result, Err(ETIMEDOUT)) {
+            self.as_fault |= 1 << as_nr;
+            dev_err!(self.dev, "AS {} command timed out", as_nr);
+        }
+
+        result.map(|_| ())
     }
 
     /// Sends a command to an AS slot.

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0008-8a3b667d648b

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

