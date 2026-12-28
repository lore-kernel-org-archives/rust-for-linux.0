Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487719;
	b=0hLod6BzO4Py2U3XXCfk4RfRcaM3kUyPyZ4nDzkIk2Krj2Tk7fP63EC80LgChnyLIo8K
	 MCnSWApXNO3ufipOaY6jWXPOnfY4WRS9vxrPih/dD/KIeCIs0Uw03y0Me+uhw7JiVSo8j
	 9d0z2Zy5mU5YfYgl1IldCHgI1ur8LjrdKHqf68FfcSKfEUY+fni/TYNd9naybwsWqiCYm
	 9L6H035XC/UHOB3t4CgMbpe4qrEgTEbcKTuVz8mXfODPw6980qpObHTTbm4YpUQoaSjUE
	 L0k1aBrLww21PeRRNjmRuepoBzJZ3GGtwYmxtbMmuxgzw+gaFg1qZVPKcwORNq892BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CVe4VzSHRgw1JXkIY4f89rmyZCY4X4QBiTNZ3V39Kuw=;
	b=UOWSIkziGXi99Ywb0M0fS1hXp+D4sRZ4J6YLSTpYyUU8mT/TvxcrpXASNVZz+l4lp+7v
	 cE4/xliFnv5U/G6VHyyx0M9o+PkNZGWvsQHQx8L39Il5/cvggpDu6dABwLLBpvRg/JzAf
	 8QiIKcpTBfGfpGpwlDFWymIJF08ZnSoJBxZ/ux7BepcXycjT5AyeUXtVg8o21lGiZYppY
	 JFCBIe+PtLwIeC7itubYtDRXMjagEWDr4vUg2uEYjPEnqz8qlxUsFI9ZpEaPKEUP9g9co
	 rsUrcr7LGTTp8pdlKT6yyHbDsFS+1rgXtZflXdu+Poq3qtAIchZPX4pUCryB9OBKotA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXOCfABl;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02921606A31F
	for <rust-for-linux@vger.kernel.org>; Mon, 28 Dec 2026 19:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02921606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXOCfABl
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f151f8c807so2878787f8f.3
        for <rust-for-linux@vger.kernel.org>; Mon, 28 Dec 2026 11:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798487717; x=1799092517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CVe4VzSHRgw1JXkIY4f89rmyZCY4X4QBiTNZ3V39Kuw=;
        b=jXOCfABlaVlx9K2E7FfnsaaF2ta+InHOfQ9Q6aDS7Ka70cbdveo6Fmf2GBw2b9IqRq
         pYDGz1Iz2Pu7aYFc6kPYDYtFNdelJYEp62pXdqA13phjE3t8kCF2hW4kXpidZ8C4dTVh
         RG0BxFtJVHYxtzzjDzqqBdsLdUGwxn44RQ1X4hfeMVe63oMaCNpHf0ZtJQufb388GhKs
         OZrml0eN3w5T0QuZNOiMrniiXwxSM4GgAPzJ8Ix6KGssVABgTXJGHLZisTByOP6igfIN
         T+EHorSaYUm6nNKEsgXIkyLLvNGI5snQOxXPkLR/d0WW3gwI2xCTillA38k6W0Trne5/
         iIeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487717; x=1799092517;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CVe4VzSHRgw1JXkIY4f89rmyZCY4X4QBiTNZ3V39Kuw=;
        b=BfBZ4+RP5LcZUzw8thYq45wE1PDoLWqPPTWBJhS4uhL5eWPyS7lVkhZvXplPWUWjCV
         6A1EgtByNlYq/Iw7TICV3gt2Nc5dEgY+1MLoZx6pzT0ItXkVkC3Kru5Ln4B+et9h7RuT
         Hsdy5iBC6m7unbCi9Z4yVkmIMIY4E7aVvuU9nN4+XozXv0N9qQCaW88X3W2Giaaihoc1
         6n2YZMq+6CP8p35PoTiJ0RFUTAqb4LLA0HwV12H4CewquAJjd1/6HuL8OIvDEqz3mWvL
         h5cN4cDjYUqOrFQCTW2B/0T96NWmlHcaSdFu/YGUaFbS8sa7mYs4uojjwL3xfb+jLJRb
         jLaw==
X-Gm-Message-State: AB4q+uH/rE2GHNUOMbMAiDAMx93nGqwMhTNXiJENvQP9TDfGfYMEq/pH
	jG2S5Qqo3G4CzG/EqBRSh3zUCmN2n4Z9g1yBxL12qHsSrlShIslOR17F
X-Gm-Gg: AZFdTZcbE7b4CmpZ7SClk6kieRpAFNz/1E1INbdDOMNl2RTtVl6h/MYszJ+U2bOdx/w
	fF9k4E6tp2nsmdsFYO2B447lquCwihANxFIdYuQAcveMiBRrVUalGfV8lx+CvQcSjJjYT0T7A5m
	5SzF+7D4W4tJ4jRhppW/o8Gp31oKCjSDuk0NyKSomMAii+0UonR2P7YTgE4ThIcX0ns2juPcZW9
	w0L0hfLiPDTzUiiSW6Ms93SlYsiK0WVVvmryrptmH/D/UCTMNMGdEBa/zWLvcOFEsfSTAE/7BnK
	3aTJVf000mMYonpfmjrPfRwBOw/KYSBG+RJEQaf9BHZGp+lJwASQMB724cOXRYEl3Vk60WysC/S
	3KYpWyjkil5aOwH2roIKI4Igl+Fr1DuyhqEIIRxBkw84mD4VmJPKNwZk+vvdnDMvt5Nwm3Cu+y3
	ZoMUJUybYPt/s8xEQmZEUsu0WoG1nRao2vB6VtsGxZpGW6xra8P+vN1RjcK4YgAPyzajJT6IXYz
	p4vvmMtch16vRw8DGxnvqeOWvF4Y9o8BgpJN+kAKTDz+zwwDJvx9szNsUeeKvLyx8y8HNg+zb1l
	Y4YIuzToOfXSCaV5ViLuiuL67KRIuCRzFk6nrlscFn37VxBTKBy5DA==
X-Received: by 2002:a05:6000:2002:b0:4f1:51f8:c476 with SMTP id ffacd0b85a97d-4f151f8c69dmr20838682f8f.29.1798487717232;
        Mon, 28 Dec 2026 11:55:17 -0800 (PST)
Received: from fedora ([101.56.193.137])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm57281915f8f.21.2026.12.28.11.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:55:16 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH] rust: pin-init: internal: fix MSRV version in extract_if FIXME
Date: Mon, 28 Dec 2026 20:55:15 +0100
Message-ID: <20261228195515.75956-1-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Vec::extract_if was stabilized in Rust 1.87.0, not 1.85.0. Update the
FIXME comment accordingly.

Link: https://doc.rust-lang.org/src/alloc/vec/extract_if.rs.html
Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 rust/pin-init/internal/src/util.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/rust/pin-init/internal/src/util.rs b/rust/pin-init/internal/src/util.rs
index 785b07fc8dd6..5b7998767a58 100644
--- a/rust/pin-init/internal/src/util.rs
+++ b/rust/pin-init/internal/src/util.rs
@@ -40,7 +40,7 @@ fn extract_cfg_attrs(&mut self) -> Vec<TokenStream> {
     }
 
     fn extract_single_attr(&mut self, dcx: &DiagCtxt, path: &str) -> Option<Attribute> {
-        // FIXME: Replace with `extract_if` when MSRV >= 1.85.
+        // FIXME: Replace with `extract_if` when MSRV >= 1.87.
         let attr_pos = self.iter().position(|attr| attr.path().is_ident(path))?;
         let attr = self.remove(attr_pos);
         self.retain(|attr| {
-- 
2.98.0

