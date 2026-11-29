Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954514;
	b=1nKCNrc74zcNxS+A00P7VMwCCe9GIRduUtwROqR9tOWEWS7rvtVF4NET9SSotGSTtthn
	 opF6MS4Ee1+VB28vvGGNvzeFfZFWP0NQLgSfCXdS7R1lrYUayCZX9X2tEpMr+OxZLoEVj
	 wnmNv3Sn4/nJFcUjpHId0eTPyPuW0g+4l6nKL+7AQY5nRJbdjMgqGzBT82ldXRH0cTBL5
	 wR7+XkyLZGYUXBmF4+Ylj+XLZjyuqTmkFbT0yKUMasOJXEpTXQzkDV+fEUerm15woDGdc
	 R9y0+D0ep4m7+n4buLAzAJenHFUwOrN3r+GbwNjHlg9qO9EdotdZcxPr3kc7xz35kzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mnxJ4aeOBh91pWybIkp8IFTf+oG3ELdkXs3mqnLxDCY=;
	b=vqISOzEEumWrjBK0vSBeUeflllLDalR5Xs9lyufrNIwhrYRTdg8AfOewebpHnK5P5WV+
	 3a4ydVqSwIPo3QHTTehL/oGfmYxFD6jzEbyi1VMw3r4/GfPoNOhVImC9ephmuINNX5bVn
	 yw+12fZ5kjTN+e+/iZ209CzUoHmba7ivIxn205aF/qHote1kRd52rm4WL1Wz05hgq4o1y
	 4zkbwcqmF5GKau9EPUjSV8HWMVOidQErakxr2sBtRmbVTIWtUI2w8EF0vzyXuOfBgEct6
	 0+fPCzbTzYMpsP4F9RnQ/O4ubyctwriDr1xEdyx4pFGfMgFhoQEZy7uQ07a7ayrUxlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0by8/4Ci";
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C98606A33D
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 12:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C98606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0by8/4Ci
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-387006852f6so27692eec.0
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 04:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795954513; x=1796559313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnxJ4aeOBh91pWybIkp8IFTf+oG3ELdkXs3mqnLxDCY=;
        b=0by8/4CiDvSa5oVzq1+vw/g6QkQcrKVNc1vFYJojHgk1+Mm+e1rzzMn8HKsklVbwVz
         +vYXbJsZk7YxULJfffmx9tYQJayX0jAJ4QGGaNgJojggpCIybFVNspQWhd62Ca5stjVN
         oCpcunUqnxAnD0MuMIlFyKiaFGNHHFnSZuGI4gIHyh0vSIAB2kSqa90LTRzPx24awLmw
         kYTQqXGYHPXDhqmAZzL0Sg5EAS5npkh0ma24DC6pgVdC75FEr4eFWM6yX7vrVC8u0yY6
         e/cBTwq+RH6T94gX0UWqD6JyL7nMjkjEDGxJ3ifqoBxugT+SKpBMmsF6fjpLLpZYkYF/
         5FDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795954513; x=1796559313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mnxJ4aeOBh91pWybIkp8IFTf+oG3ELdkXs3mqnLxDCY=;
        b=ptKx3vbPXHw4p+K47LzDFDuiqgTOD/mbhE/6nAlLZOMwUgIrUycEBRDKnCI/aVfrix
         IxVvgnP4pqvAQ6Xd4jrkZDiYfbEvvysOjo8I3lcVSgmei7x+A7MdgRTPc/U9qJhjAWAO
         xB/xnemiHBGkaF/PUWwJZmOOE5U0M0oiuStHndD2B1KM5s+ReeqUjwE5d7F85jzNy5y2
         Sj5XsSdy0H198z/lxoxjjFGWFc9aJmdEllTlaGBH8DkMuDDnOMArEPsaziUDAn8VdbDf
         Cu00DkI7e7QE8qoMQZr4xkF/5kdryNrZnbubgG7Q/pZ/aYgVI5Wr85dcX0ZeWmlMt+LC
         1VEg==
X-Forwarded-Encrypted: i=1; AL+hErGZLCjMjQLZNPfj4JIcyJ5wEQKiJ0L0dnnGLlASHHrkMk+XUVxpkAaI3YP3sP9Yz/+08/r8FgHBeETKSo7oSQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8rueqYVgAhPy0qq4V/d3GRf5uF8kR7pO8V2oyc1hyIeyoF8FFw
	X7PzrnN66GNF1LsG397Lss+NNazvK9GntpMAFNiF/nvP3I8gIjsLEv+E
X-Gm-Gg: AZFdTZeY0eNjR6qFV2uQRshMUq9BO47JsrrFiraBNnR5HLdkyiW5nZoVSw2LpALFtI/
	EKtNf9dxPnelz2Gpds7C7Op9+iZuf9afK6yzzJTcQTKXRMRR7GFwNCsMYIKhThWQnI5+zcU+eH0
	zTEIOajh2AJLEf6ipH/7FPoJm89ddZf5aJd9hobDD1yeIsEntjNiPKRShoGJeTObeqaJ4ZAv/Ve
	hpBNZj/yTGlIZzuHRaxbuHHrORGSsOZRX410xY+z2suBZ6nFr5TSgyEBTFW4jUTG+xiFOKa1bls
	3uu/OQWkyqcz/F15vrK9GQT7CcaXp06KEnhue+KPKyd7rhK1nE+mZb7RkHn80DHdsEUp1+D8Das
	9rF5kRPmOkElUHDBy39NN9VKSvgN9ZafbCRMsvTaaRm8z6UBrvdRGzVRM3LZ8MALHpgyQDlkq8G
	hDbrIgL9JtV/y0qo4YFE5+UuB2/3SGY31S0Ksj0Z2Qw3S6avL5MlO9NuCyyyyXHUpHoMx18D2/W
	qzmS4yEnpRArsBLpLJN7oCr+gpUg457khCEC5w0XQpucRMo+fAv15CR8EB/4W60rvl2hoxkuDm2
	jBWHNxq00kjPvF8B52mD2xd16gZCCX6eYWNNRIw=
X-Received: by 2002:a05:7301:fd07:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38570844f7cmr29297150eec.11.1795954512922;
        Sun, 29 Nov 2026 04:15:12 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm89992448eec.23.2026.11.29.04.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:15:12 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rust_binder: return ENOMEM on shrinker allocation failure
Date: Sun, 29 Nov 2026 17:45:05 +0530
Message-ID: <20261129121505.25526-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128153529.144983-1-adhyanshverma2010@gmail.com>
References: <20261128153529.144983-1-adhyanshverma2010@gmail.com>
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

On Sun, Nov 29, 2026 at 11:16:32AM +0000, Alice Ryhl wrote:
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Thanks for the review, Alice! Much appreciated.

Best regards,
Adhyansh
