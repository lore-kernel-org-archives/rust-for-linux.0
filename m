Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493207;
	b=ObcaBuFs/JkyWdgprKFBvCy1yb9A1JC523NAN5Enl/eIVEN9yHvtAlRvbawBXg+Egmhd
	 4O8oXX6MEI47fTtcz/TcFS4bEWb09x2jQqJ27cuFWXFmZ8mcSjRfXIVkM0AFYIHfCCMU4
	 jPCaxOTU337czmwizsPdhWnTPg+bZVpzmF0dRNDfcPkXXgF6ApOunz2eN0p8NTtHh6ado
	 32piFZ3XkdsE0lecQXY1XV4iFNkrfzAYioRUxxY6hRb/54wAgFntAq1zh0ryLWbVU8c2S
	 F818M6YJDF4AcQA++lRf8d20O8S82lTtL391MGO4mABLm18KKjzgR7WcAJs5PN62NAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=MGWLYikB4duWtDTVgMbchhSInEf8trXff4OVedGdZ7g=;
	b=ej44vVsfATV1UijsDJyTnnyXzGpxFnvV12GrSV7frQsp1EheWWmHAxaqrWF2MdLNcBcb
	 UbOWjrPHSZrV3Sb58TNysi8Ir3osTSGsU513qgHpek9tQtLOUV81G8vcrHImT6YhcN0uo
	 3oHGIdvozweJQaLMMnlSmcLytkQnYK/TKx/RbxJgmiSpo2Y6F7R6h8Vd+k9A+V9z+G4O3
	 rMSKFh2Kdq07RH6mfG8hj9dESL60r+hPSA35QBQCMq1f2WWKRIzQ+g3Z50AK48RI9aAOi
	 SlOQGwTaQNa7uSpyXElOaYTk06Vub4wnYCBXfwHXhIrOpnxFkIfIAJirzRalSseyauw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPzd4f0M;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5481B606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 07:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5481B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPzd4f0M
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f402a5e13bso2760925ad.0
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 23:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493207; x=1798098007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MGWLYikB4duWtDTVgMbchhSInEf8trXff4OVedGdZ7g=;
        b=EPzd4f0MeJNR4TeglRUz0yJGFmJ7zN+wg5w1MiuyKrSV/J1+HIY2ONhCvWLKL1jyvI
         vTzW1NSXj6DXLnnRd40UNrs5bg2LiA6KS/8yIfH6EhtFoa6+RmPK7n/nUr/kVEt3Dg6A
         NVd/t58+ArZ/rTJBL+BeNN8iCBx4ODmxgPNIllunw8RXbGbmEFlVwJjiF4glYh+aRiZx
         GetZl6kU494HRJecaN9TvYDYK9yYb3DkdoOorNEAFFHML7qQa3Aag6c3GEM0NZsIQaiU
         7aA8TyQAiBy5U1yLTcxwtiaNstB1uyeJU6sDQG9SAAcidtZiiHT6wE5gSD8xRSh+ijl+
         J0wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493207; x=1798098007;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MGWLYikB4duWtDTVgMbchhSInEf8trXff4OVedGdZ7g=;
        b=t73RRxd8HyOLtwPxayJRvt3U1gP1Avv4xHKWpQqeu0S2TVHq8Yfq+eQabZDbCK380Q
         +tnjox3MNg8HcefDHjXUMk+fVC2xgWfETTmEXzGNDz8QJLez1NBvCPuHvJbP3dfh4fgs
         pF/oTpzk764MilO3op8/AsbczyYqjGzNsXm0ATSiBiTKSXpRHbkM4lI58Puj7Oic0cak
         9/GW1KcaqN+ZN0ltwxaFIl4D73PzoCPhtyDr+TNEbxzH/OmxWQTWDqIU0iKpJaH7cPwS
         89y96IyjBUycjsNJI/sDRcl55xd73kKvejv1yEh/8v6KoVsXuIsBldQD8lVlOah/0/+7
         ddOA==
X-Forwarded-Encrypted: i=1; AL+hErEBVm1SkrI8GN1KF6Zp08qzgIKeLuWe+7RgtD/im1aSjoJcxFzIPBQCoOIUiyJP5tSU0oilV9xZtWrTwJUfCg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFscmr3xngCYl5yCjWIubzPd0OAS9BwioyQv+2dJsmszdjsCvgD
	JTFKAyP0hv0XoMFN7+2VpEvVqmjpazDhmoT9FEXDtQYbMsUGfQQi6+aD
X-Gm-Gg: AZFdTZcqPHStfEKYMab2vMY9EJ8s7p2oNx+6R90cQo1TfPX+388KVhaElfP2v6PnnRv
	+wtzTBseaLXA1OUapJDy1W4mSfHKNCdi3XQYT6NIOW6uJDYs77O7aR01bpYfBNWRTOOMNrmeh+t
	BhgrNPvq7ogkq6wIDvOjFcfLBaU5Xo9DXJFhMPb6rld55fy4xMixuuzMu0bS1KwH4oSAW9fASSx
	Y2+BaRGhi8QLo/lM2EEEmuXZqnYrjhchihgd6r2n1h3sVt+jh5IuPVGfkldHjbnX385SKQRzpCv
	TGWK9SWLXxO10nAzG+NfOJOvZ+hXfhxbeaxr7Wk+tKgwoYxb9viFlMRciykqIC/mBfuDfRMu6f9
	lUzyRkMJ5pPRTWjOLc0IgTpMKoFa1ysj570G14yhgDSDGuLanpwnjEUauwK/Np4U3wvYMc892MQ
	13jca56nKJ1ARPbOHBZyU7F2d3+Crq+L5Fx88vsfZtTfq5VJe3VCYkwIIZrf2InExoG2vCJ2H8r
	5CIJcjZ4m8loA5BS7d9O2zKJ4NiJsuiqEaKgw3j9V1Sii/bkA/4J4Sv8Tp9hqiKq/bQSS33vva5
	y7+68DjIahdOd4y6b7zQ9IfnDIKAG3YqLkwrdNmjpyFjCG6/mL22I2bPZjDe87pu35A09emZd+I
	2CZIBc3FZohklCSyPzilbYHdgCVfJ98UwDuemNpUgQmJ0SVhzCrueuJgtmXlm2EubaIxz
X-Received: by 2002:a17:903:2b0d:b0:2ef:f656:2dc2 with SMTP id d9443c01a7336-2f548ed3c01mr12142105ad.31.1797493206442;
        Wed, 16 Dec 2026 23:40:06 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm73163855ad.31.2026.12.16.23.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:40:05 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Drew Fustini <fustini@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	Fu Wei <wefu@redhat.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Elle Rhumsaa <elle@weathered-steel.dev>
Cc: linux-riscv@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/2] pwm: th1520: fix polarity handling and waveform rounding
Date: Thu, 17 Dec 2026 15:39:43 +0800
Message-ID: <20261217-batch4-work-v1-0-aace55174d80@gmail.com>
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
X-Change-ID: 20261217-batch4-work-8b0ed732ed2d
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Track channels that have started so that subsequent writes preserve
their output polarity, including when disabling them. Select polarity
from rounded cycle counts so that an inverted request cannot produce
an offset above the requested value.

The series applies to v7.4-rc5. Each intermediate commit was
build-tested on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for
rust/kernel.o and drivers/pwm/pwm_th1520.o. Source-derived host tests
passed six-channel start, disable and restart cases and 1,333,208
waveform conversion inputs. The final exported patch emails pass
git am --whitespace=error on a clean base.

---
Shengqiang Zeng (2):
      pwm: th1520: preserve polarity after a channel has started
      pwm: th1520: choose polarity from rounded cycle counts

 drivers/pwm/pwm_th1520.rs | 62 ++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 53 insertions(+), 9 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-8b0ed732ed2d

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

