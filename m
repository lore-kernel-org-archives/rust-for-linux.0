Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474092;
	b=HF9xNtMPdUbQKSAjTqCRlIt44LVbkEsQdn+IOyVe51gtkLW831PT0uGKXEgFb0ZghVpq
	 m3sIraVunk4DK0iHjNCHWh1VAsv9xvC+sIQqmDF3nVPsVUjsdnoZaIyAgpgtipzRetAa+
	 bLfaIe1YI72aX+b3cHCfvknqdHOlkaNL1zDc9aK1bn1qjfuStzrWc3mCCB9HDSoqw4lkG
	 Rwge1Ic9S3eqNz+p2pU6vtwi6UzEPbHSpZupWUlHY8/5vuVP3oCnSbH8oAAsKXI0iZToP
	 GXicrqCVyoRgeYmn5NBR29EypRxDRIVXGPgPbnxClwLt8/8dj9vU4Dllpy0PyA4rTZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=wJ/2H4MKJ1VkCgbCKkDX8Cy/jTJzNyI/rsdM3sM+yz8=;
	b=DSZS6j+nqQNQXpfPsAteT1a+GaxL3SsVR+mXb4nLD5y2Pad8hrBYKggFki+d5AzR4fBM
	 SBUFNcBG0VBa10YUGrS5/gTAUpGbIN+35PCcycQY9EkbzsWtgrYil2gCX+7KpggQVylgZ
	 h0+nDUm+zAYA1/8YpSpMhs8iMdhyXJnC/tdoVRftYyzr8NF8p4p7MUh7s8Vy0Wg0QxYu7
	 PgSaHbbt7kv9YgwWDOgXZYXA14QDOvffT4YTln1j/rtAE5udVWP1Ctjmvj8Mh7xFA2POK
	 f1cqsh4rSggrpLy6zp/m4SBPV2HwDlROzYBkjVfCrxAL4IFK1LwM1SQShWEp63rY/og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FC2eoFUC;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DB0606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 02:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88DB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FC2eoFUC
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so192418a12.1
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 18:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474091; x=1798078891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wJ/2H4MKJ1VkCgbCKkDX8Cy/jTJzNyI/rsdM3sM+yz8=;
        b=FC2eoFUCrHWTJx5/p5MaXejkDOga6/HMXLdAWaKnrKJXEIFBOG67TplmkE9HiOORO0
         srmHQFARPVPd51lrVm4+DbHTzs+krlKfH63JT1zE/3NY1nrR4UHGL0WQ7u1yYQQwNiQD
         JdCyzpEMBWeaU7JGsgT9zMg7cc5vlCLchyIS206BYzw95qv4IzCgc8ifekhob7tGBF7z
         OyuJ6obr8DvBgCKAXcEypXoCEmB0PNcFRexrfSbHgkTz3FTrgCLfK8wURaj3nIDnW0I1
         Qct7qwhj9hUy6z3lR6PuN7uVZhf9vwVdUHvLT4eWzD1cV+3BBAPBmA3xHVG0KvHuzHxw
         jzvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474091; x=1798078891;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wJ/2H4MKJ1VkCgbCKkDX8Cy/jTJzNyI/rsdM3sM+yz8=;
        b=eSQ5Vkv0I++bxDVxrbmqYhsLqCqpH6otSk35C90cSBk0wIO1d6FKjG1VjKLkFGKRs3
         Af/lrgI5DxAZWWTvdYn48rVIhFN3DmZWwL+cfxjT+EvcmjN52pTRIR81/PuvSNBVgnZH
         7YvFo0i2plAld2o4c7K068oQwqJIxdJSKruepUfrl1e2JWhlCk+c276+HcVpmKOZk5+r
         0iump4m8aAxHAdRW+W47eUzz7v4zTyoMhGvwE9jVBDw4jTHHGfZhKEzgwjss3Je9d1eA
         cMUdknzNSBCeHWNPmngq6LyGRpNODXEdedzAS9PJgFRfEE8vKlPrwuzZBCuzADB/cPl2
         E05Q==
X-Forwarded-Encrypted: i=1; AL+hErFHARFMF/yNkv0dBlgZ/uU6Ja6EmHTlnRcSGVjDmKrfZC07ls5WKWZF74EI0ZNkQqfSjuYY3Rdy8z5xWewNXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF94B5OKJ2vroBR9j9izsSMQZrp4N9hFurG2B5W60nxis1AE0zo
	6Fnb/QkqbNbjtL6XyIaZUg8g587BY0iHtc9Z1gCfTNgz9oMu701nWIlP
X-Gm-Gg: AZFdTZeQAQqPgU3918mJKqqGG4f4o/9Fo80mUyiJNUWJbXrcquSJpEjJ5fPr9oWJN3V
	bkIkgPfl4eiYQiooeY8NJ08/5xVc2gHO47lxazdx3nZlOx6SvXtcA6rDrOGohCJ4KMKMr9d48lE
	YcDAdt4pOGLS2GZ+k4Kemoj6oTanLInrTgmpphyrjVDwe1fNTlsg2ygwSNd+VtgSrbaYBU4UEkI
	S3KnHI588e92VznKaSUn0r7P5wAJuJqn0pjesg+J3BblF8lneteaDhrndgp06TJGBHRs9AMRHib
	77k/hDxVGfVUPNbk/kvj18K+mtHXTCzg1jmkktv6pUXhrZVxd+u10iR23M64j5DMqGKSsTcx1wZ
	g9/XRXwEz1qCVjQ0l+OqttMUa6gvKmMJ8oLFBOgQMLQbKjB7t+gH0C9YTS73PPkR6+D0fjIO7fo
	spJl13l5ZUPHdyz4JU33xu5oxpLAyKTTfUI4TiiE3aBgHWv5maBCrf+iAZzL71/POmdw8kssKau
	bBbmkPz+vYOIl05VIbB0EjKpYPGBxXeourMN4X74Nkr+mJ+lyZrFlFBbIvvG8re+0+4ScgfUhNz
	+m+pZ2v8+tydwOMDS+dxawVsGdsSeAqE50NbBVxlAOO6mCAQQoKL8LJJWQOb6vq0oClUhpMZCM2
	uf9bL7vVr4yRFiUU0pAkyqBQd9DwE8MwNHpCIXgdr8ndBBnzZ+V1NdUudNrJSHqjTzTDN
X-Received: by 2002:a05:6a20:3ca6:b0:3e9:2bce:4e93 with SMTP id adf61e73a8af0-429e927bbadmr494282637.38.1797474090723;
        Wed, 16 Dec 2026 18:21:30 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.21.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:21:30 -0800 (PST)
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
Subject: [PATCH v2 2/4] rust_binder: return EINVAL for failed ioctl argument copies
Date: Thu, 17 Dec 2026 10:20:14 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-2-3508f53cb975@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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

