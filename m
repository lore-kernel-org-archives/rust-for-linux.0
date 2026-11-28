Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795888654;
	b=jubS+pE/hVrLlUggO1kCOyLaOR4wIv8LWlQJOFteMgYB8LA4rJVrqqjypWRYUxynadYM
	 xiDIft/53V68HpKXKlywG8wawjzGpXGWrxD80+ykg7Y+U57JTtkD4dL6zD+1Ibd3IDa8h
	 wSUD/qBg1Hh4efwqXZ5cMNWfubkdENSFOKulKm/OmUhxAk8EbkRmASMI+rYMsfFaiwRqe
	 RmwG04oCrJLC8XTTursQBlvmGJ1uxsV0hP22nwDvNg/7sTlZ9iIcqWQcs/Xr6DmNhTiXI
	 nf2sq3XcEPwgk76z2G6PmdqohuWCGgbMhB1xbxBCsTE5UgX3C2b509roPr953S5MZWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OasKDwOc5Log23AioQDKhn3brTsNDOimywsO8roEOZo=;
	b=lbm0ghlQWDWWzHD/KNUFp5p7O4YhcWTPtwiubWNBAo9gvTKSl3s5oV3a5VMbr97GgB+i
	 GAonBynZB+jsd/4JWTceyVOg25I781US4vPYEDCPnE5ClULieWv4V0aztePU6kebPcv0f
	 3eOV4KIm9NQ7k+Celo6WC6nuF13t5z0EEDIj4yPIpS6E43+Skj3I4xRmkbCFBSR8u3Rlq
	 4+r4Z7dFGiD467HXAL4WjTT0+QOQS021guzyzgP18UVEAhYbZ+7tViz74Zarg7Umqnn9j
	 /Tw0RI6oTG+jnZE8wAQxHtYkb34WlmZMUYn/WwVawmG0Cs2MQkEjeMFFVU7e4CKq8eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXPnddfE;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E68E606A31C
	for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 17:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E68E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXPnddfE
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3862cc30b3aso2126160eec.0
        for <rust-for-linux@vger.kernel.org>; Sat, 28 Nov 2026 09:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795888654; x=1796493454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OasKDwOc5Log23AioQDKhn3brTsNDOimywsO8roEOZo=;
        b=HXPnddfEPpLRIW9MJCNxlPZ2QYr5Uz+TFKjS9NJWUNjvoqjYfevZPu/KyVrd0g3IfA
         QYi9s5mqPFuidwrCqsBkWk27ng+5eeOTo5fODgZolldCM7se+DNkE66DiyYc1vpOV7mP
         r8ShyCRpXDhdBjDFKhnhUN5uJfAFs9W95kV1s+T83iEJlSt2Xh6GPLRC5AT2Ek0DSeV4
         jcMsByZnSOu2bjmjiqDtouSjleQ3GNxCHdgbmFijtdJ22jXjYqWQ2c+bp16FAxGGTw/W
         cq3BzzZlJqjdF8ruLUUAWOTjf/sM33rxe5ZxiMpnadCa5D+FGWceKexEgyTdS3zoBN0Y
         s8QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795888654; x=1796493454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OasKDwOc5Log23AioQDKhn3brTsNDOimywsO8roEOZo=;
        b=pD0fuVgMvX9R8IXXSBz6gXpKnAmBMUduzGjMkQRN3UK4Z0Sjn7k1C2kL4DwCwtC8gd
         6J/88q2yToDnNtix4GklCYU6OYsPmbsrsYK13eQ2XHt8qfmc1RHkERNNnU8s9d7I9IU3
         1VVmpBPkKMv7tfWcrnWvtzxPudh8B2R+sIvo274Xs2XaR9U/879g4SDCnixkp2tcnHjO
         vPWJwCZ+HGF8LFGbZos9Ay7MNAOcd0eHGWPGWdXxCn50gyAcmv30dMiGd5W0JVE05XxO
         gkKf4Fqdr/BuOWXdl/WISCOW7zdKhZVLl4AbRosCcUwNHznT+nJ3LEG3fpYAUZNyQx7k
         SRmQ==
X-Forwarded-Encrypted: i=1; AL+hErHJUBfaRW1c3v0wZXwbzJeNTpxvPTkKXTu/Lj/oW1v1ejlwSKnofNJkkB/yFTEuneHwczwvz6iPUnkYCQRIHQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z98XXb/Ds9/hx+S4UYfpNOV9ZArn/Z3PhBhQwreJKKsyg7D48AI
	KLkYz+Rbr4Vj2/KCtiQ8pS//wpq4rh+LneoGfclwUbowKb6H0oWyj3wJ
X-Gm-Gg: AZFdTZcoKSwFxJJtBK+qmnaEQ4o0Rk3FYPMORucESgJgJYEmMX5ML2UmEqL4Yjb7dQe
	kXDUiXPq4LV/JBPGSbvKJ0sI1Tuhy6f5tjmf6yJlm3439ty8GUcYCHgv6U87sN08/t27/bXVhAQ
	zpXRlco3Lkd8/hiKZ+FWelTM06NwBc54jA+Q1sCNUFhR/HjQr7yWazZO9YEqwjfR7vMHBX7ytTp
	7QrDPXyGPhAWwbmZYY2rCATHisYAvaFVHnXijt7AMQxXR20+RIuT/Mex00Vz+pOb/cUspSPiikP
	4gbC8r1gCp/0zsDwfr1STV5M2xOm0CEedgw7qceURZizf7z5xPc75eY4slPOjDlJEucRSzp8Dkc
	u8fJMTTM2BAPq/woWGbN5t5t2Pui+w0uff1eMifNV12xUFtCQBc+ZMEnYBML2HaffOWgdtqiBqW
	aIHXYaKWZ8M9FyRRZN9kwdtVWPmOrSF2BMyqDbPkveLJ29BDR5hHdAITQSfrsqOeswmRHomFuBa
	VrkSw4gL004VzKcl5wJimwL0eNjFd3QR50mGYRJV1i7JhkyQpY4Lqze+CvKIG8Kx1M5wbnVvDsq
	Cwl3gMsoXvnCmv0BSsMhd862ecrail/EmR9gINQ=
X-Received: by 2002:a05:7301:10c4:b0:386:d310:4c1c with SMTP id 5a478bee46e88-386d3104c52mr14019960eec.21.1795888653562;
        Sat, 28 Nov 2026 09:57:33 -0800 (PST)
Received: from WannaCry ([2405:201:a418:c1d0:90a2:f39d:9eab:aa4d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm51007960eec.0.2026.11.28.09.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 09:57:33 -0800 (PST)
From: Adhyansh Verma <adhyanshverma2010@gmail.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Carlos Llamas <cmllamas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust_binder: rollback node refcount state on return command write failure
Date: Sat, 28 Nov 2026 23:27:15 +0530
Message-ID: <20261128175715.28169-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128154512.145762-1-adhyanshverma2010@gmail.com>
References: <20261128154512.145762-1-adhyanshverma2010@gmail.com>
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

On analysis of the concurrency lifecycle and the Sashiko review, attempting
to roll back refcount state in Node::do_work_locked() on userspace write
failure is unsafe:

1. Decrementing active_inc_refs on write error races with concurrent
   BC_INCREFS_DONE / BC_ACQUIRE_DONE, risking underflow.
2. For decrements (BR_RELEASE / BR_DECREFS), guard.remove_node() is
   already committed before the write runs, so setting has_count = true
   leaves an orphaned node that cannot be looked up or retried.
3. In Binder architecture, an -EFAULT on writing return commands to
   userspace indicates userspace memory corruption or process termination,
   matching the upstream C Binder behavior which does not roll back refcounts
   on return code write failures.

Please discard this patch.

Thanks,
Adhyansh Verma
