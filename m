Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259401;
	b=TfDHP9ZB+De3jWdUaUbmei89LZ493HnwvdMMhtl6JX5gdiAOX1SmA7RAoUd4FXxdxsTB
	 nVlkMC9I3xkmuSMj1w1Nhc95rf3JlMJtZc1JxSjvywA4eYwa2wVXHkB1cKEwNOz8LOSZP
	 jLA+ENCf3ThC6e9wkQO28LpSVLVqex8cnTnuiFlNKvIqqB3yAiVGHHFuA17fxtfIdKcVy
	 aADCTbcG7idtR+nvwWoJoyXw0lqCC3U3ZVwJDl20VCRyKaGF26pX+hgfMLJUVezDYhoO3
	 N8OoG5vJ6B0FEqV97nRLm9L19JPnpbW2WMATZoCdnJ+0VTyx3CtBbk3o2GTvE185xVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=nvo9uM+q+iO8IQnSOV61M2XrJQV1NMNlUgxWF+bmhj4=;
	b=jRGCWDjasgPiovLWNU07f8OruNlDmStLTUCqWjoBeWIbPYrPO2lZWxgZf2LRj48hvGTs
	 6O6AZ/HrBsLlYJIm6jmn9KuhaY+MmgSoJp43Hl8va5xDp+R8mVhQSpKMiI6SMJr6an9WY
	 sjEklL9y5N2K7NNFTq132maAglq6vt9vi3mPNYDqz3YfsX1TJp9Jn5FxwvdTnUuzndyh9
	 gSBsyerOXIAgsD+SErfedQqRy4KztpBjtQfBUKgLYozXv5XLwXSDUGdFB2jmnCur7kAsg
	 DMngQCUNzP1Ag/X+pOosMpb99yHKjMKhjAkeyRKrhCvEqdY4ShFrofCk5oKDy4AJcLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQ25D2mq;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700BF606A329
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 14:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700BF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQ25D2mq
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1657286a91.3
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 06:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259400; x=1797864200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nvo9uM+q+iO8IQnSOV61M2XrJQV1NMNlUgxWF+bmhj4=;
        b=qQ25D2mqPTpXS8JFmydSzrn4ZVQt+eIoEYDhR/zqjkoRaVBTMltsu5kT8wa5GjFbZb
         cP6wabc9WN3N1+Jqj/PytTtlv8M6ZA9eK7gjQbioTzKTd6qFeKsmLwuF1d0/2QTBp9q0
         7RwWBGlxxMTuCoW9Grc1CZaQqL3MdLUoYk6gJ8fM/9T2zZfpEw9Vxdzn8N1uv3LvI0yQ
         Bxzy6tS7gMhTJZUOsM8SHVmOFfoN+RG3yvq9h8HB9Ru/q2U952PgEKPSBKQTY/sKYpBy
         0sBMgV5ekQ+rzreWLil0/ACseXJW9/Fg2Fq6Eo6fTbgdQzcJ240snZEkKZxOPMzLcnK+
         teYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259400; x=1797864200;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvo9uM+q+iO8IQnSOV61M2XrJQV1NMNlUgxWF+bmhj4=;
        b=E3+FbavqnVr2x4D39C2xBrFz7aFaSUiYEzpoHEqULdSniOcA494mW63+nyziP78XHB
         fYJXgaJvrad8kxIc3v/fb+05IpwuoZSAFZ0nIlbrasXVrToziEqngBm8zHawSqyH/AYJ
         JXaUsyVx/fCL6kKE0aJmxMpPAH2DK8z95gRNUDZPNG5rXCbWLlxqG8fuB8uW74JuyIou
         YbY7US0Bz5qGVvwbx7kqTUFYSo6ORecpMOKetlG1jjE6TOegI7HBS9BfIYiJlK5e1H8t
         05KWulmamzJG9r/aBK3jUsP4OS+jtuWFJtkm87bfaw7XDVam8rNCpkCfaV/XOyJAqDqk
         0VVA==
X-Forwarded-Encrypted: i=1; AL+hErHI6b1VHtnyE5zgJsu0b2VFY0/jjKgTa5EYWIQiNb0coV1ID7zpNglpL/AeIZjwGlkUdRMVXWaiJaUm0EvlCw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBYPkP+wqEFnlmvjCDn4txIXnpgmfMu6VX4P3loLeKnqg34rE+
	UfxGCEG7y64ULV9Dxpr9ihvBtwGAyFE2ZFP0eKshgFICT7pBbpODEFHZ
X-Gm-Gg: AZFdTZdeyqjgqMWoWxQgUcY1w3zmSdijFDFpNEgy62oVLp4Ql1ihTvacMUnnUPdpvn0
	Cbr3sJEeo1NRDqbcBnppy4VbTISB1wWNnxy4BqQ/xkwkP82BfZ+1YIjzVD/Lzwo9NsfL5ZBFOQw
	ONwRjQkHnMVcADy86NZsd5abia8PmZyArp3WZR4gHXNKIdAWxaEeejVZOmzpBlfYo2oQUgVVv3W
	GqRLi1BXaxulf21ZO+lt3g/HwWjOUoghJ1BsEFJ59gs2ZFgLRTmse5yHstdqMydLvqpMtXcqcwd
	gO0Yj/+JZspRZrMAXNbGw9obXowzYPlr7JX9XjEXDriejrCFh7XvgQ0fFuoY8JDk99qSJKNOTlt
	aDmf6Aa7kA5Mz7uokxKDd4+djenScLwSUBBAOphCDlMM0nZFUkzAvXtvtBlYkbrcrimPtTS2Rof
	C8FcIRPGQ2C5S+Y3MwpW33G5eCL/OXpmkcnQyovUdxYiqfANW/krmm8v8tBRzx7N40uArMxyC1q
	djWBZWQ/jOEUPc51dMbfF9C14gBXR6FOigpJSOEbqSkTC20hpUJjHdRgZgm7kMakczUd3eOAtxH
	/dj/rv194IMc48q+P34BWfraO8FVvN+u9YABMcZQsbIZr4ny8X3FKht2qpW5SCQRlcp42DVUq1G
	5sCDa+vyxUBmGIcq0bK03LfYaug==
X-Received: by 2002:a17:90b:39c4:b0:3b5:d3fc:20ef with SMTP id 98e67ed59e1d1-3b8e9d2d346mr4725508a91.6.1797259399708;
        Mon, 14 Dec 2026 06:43:19 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5af653sm232799a91.17.2026.12.14.06.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:43:19 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>
Cc: Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/4] rust_binder: return EINVAL for failed ioctl argument copies
Date: Mon, 14 Dec 2026 22:42:29 +0800
Message-ID: <20261212-binder-batch3-2-functional-v1-20261212-v1-2-e9727a54c222@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
References: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

The C Binder ioctl handlers return EINVAL when the BINDER_VERSION copy
to userspace fails, or when the BINDER_SET_MAX_THREADS and
BINDER_SET_CONTEXT_MGR_EXT argument copies fail. Rust Binder propagates
EFAULT from the user access helpers for these cases.

Map copy errors to EINVAL at those three call sites to preserve the
existing ioctl behaviour. Errors from set_as_manager() continue to
propagate directly. set_max_threads() only updates the thread limit and
cannot fail.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/process.rs | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..13bf93c8da57 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1185,7 +1185,9 @@ fn create_mapping(&self, vma: &mm::virt::VmaNew) -> Result {
     }
 
     fn version(&self, data: UserSlice) -> Result {
-        data.writer().write(&BinderVersion::current())
+        data.writer()
+            .write(&BinderVersion::current())
+            .map_err(|_| EINVAL)
     }
 
     pub(crate) fn register_thread(&self) -> bool {
@@ -1671,11 +1673,13 @@ fn ioctl_write_only(
 
         let thread = this.get_current_thread()?;
         match cmd {
-            uapi::BINDER_SET_MAX_THREADS => this.set_max_threads(reader.read()?),
+            uapi::BINDER_SET_MAX_THREADS => {
+                this.set_max_threads(reader.read().map_err(|_| EINVAL)?)
+            }
             uapi::BINDER_THREAD_EXIT => this.remove_thread(thread),
             uapi::BINDER_SET_CONTEXT_MGR => this.set_as_manager(None, &thread)?,
             uapi::BINDER_SET_CONTEXT_MGR_EXT => {
-                this.set_as_manager(Some(reader.read()?), &thread)?
+                this.set_as_manager(Some(reader.read().map_err(|_| EINVAL)?), &thread)?
             }
             uapi::BINDER_ENABLE_ONEWAY_SPAM_DETECTION => {
                 this.set_oneway_spam_detection_enabled(reader.read()?)

-- 
2.43.0

